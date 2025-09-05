import 'dart:async';

import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'signaling.dart';

class CameraStreamService {
  static final CameraStreamService _instance = CameraStreamService._internal();
  factory CameraStreamService() => _instance;
  CameraStreamService._internal();

  final _uuid = const Uuid();
  final _signaling = SignalingService();
  final _renderer = RTCVideoRenderer();

  RTCPeerConnection? _pc;
  MediaStream? _localStream;
  RTCRtpSender? _videoSender;
  String? _roomId;

  StreamSubscription<DatabaseEvent>? _answerSub;
  StreamSubscription<DatabaseEvent>? _answerCandSub;
  StreamSubscription<DatabaseEvent>? _cameraCmdSub;
  StreamSubscription<DatabaseEvent>? _roomDeletionSub;

  final Map<String, dynamic> _config = {
    'iceServers': [
      {'urls': 'stun:stun.l.google.com:19302'},
    ]
  };

  RTCVideoRenderer get renderer => _renderer;
  String? get roomId => _roomId;

  Future<void> init() async {
    await _renderer.initialize();

    final prefs = await SharedPreferences.getInstance();
    var id = prefs.getString('room_id');
    if (id == null || id.isEmpty) {
      id = _uuid.v4().substring(0, 6);
      await prefs.setString('room_id', id);
    }
    _roomId = id;

    await _createRoom(id);
  }

  Future<void> _createRoom(String roomId) async {
    _pc = await createPeerConnection(_config);
    await _switchToCamera('environment');

    _pc!.onIceCandidate = (c) {
      if (c.candidate != null) {
        _signaling.pushCallerCandidate(roomId, {
          'candidate': c.candidate,
          'sdpMid': c.sdpMid,
          'sdpMLineIndex': c.sdpMLineIndex,
        });
      }
    };

    final offer = await _pc!.createOffer();
    await _pc!.setLocalDescription(offer);
    await _signaling.setOffer(roomId, {'sdp': offer.sdp, 'type': offer.type});

    _listenToFirebase(roomId);
  }

  void _listenToFirebase(String roomId) {
    _roomDeletionSub = _signaling.roomRef(roomId).onValue.listen((event) async {
      if (event.snapshot.value == null) {
        await _createRoom(roomId);
      }
    });

    _answerSub = _signaling.onAnswer(roomId).listen((e) async {
      if (e.snapshot.value == null) return;
      final m = Map<String, dynamic>.from(e.snapshot.value as Map);
      final answer = RTCSessionDescription(m['sdp'], m['type']);
      await _pc!.setRemoteDescription(answer);
    });

    _answerCandSub = _signaling.onAnswerCandidates(roomId).listen((e) {
      if (e.snapshot.value == null) return;
      final m = Map<String, dynamic>.from(e.snapshot.value as Map);
      final cand = RTCIceCandidate(m['candidate'], m['sdpMid'], m['sdpMLineIndex']);
      _pc!.addCandidate(cand);
    });

    _cameraCmdSub = _signaling.onCameraSwitch(roomId).listen((e) async {
      final v = e.snapshot.value as String?;
      if (v == 'front') {
        await _switchToCamera('user');
      } else if (v == 'rear') {
        await _switchToCamera('environment');
      }
    });
  }

  Future<void> _switchToCamera(String facingMode) async {
    try {
      await _localStream?.dispose();
    } catch (_) {}

    final newStream = await navigator.mediaDevices.getUserMedia({
      'audio': false,
      'video': {'facingMode': facingMode},
    });

    if (_videoSender == null) {
      final sender = await _pc!.addTrack(newStream.getVideoTracks()[0], newStream);
      _videoSender = sender;
    } else {
      await _videoSender!.replaceTrack(newStream.getVideoTracks()[0]);
    }

    _localStream = newStream;
    _renderer.srcObject = newStream;
  }

  Future<void> switchCamera(String facingMode) async {
    await _switchToCamera(facingMode);
  }

  Future<void> dispose() async {
    _answerSub?.cancel();
    _answerCandSub?.cancel();
    _cameraCmdSub?.cancel();
    _roomDeletionSub?.cancel();

    await _renderer.dispose();
    await _localStream?.dispose();
    await _pc?.close();
  }
}