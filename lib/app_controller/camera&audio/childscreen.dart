import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:focus_fun_app/app_controller/screen_controller/signaling.dart';
import 'package:uuid/uuid.dart';
import 'package:firebase_database/firebase_database.dart';

class ChildScreen extends StatefulWidget {
  const ChildScreen({super.key});

  @override
  State<ChildScreen> createState() => _ChildScreenState();
}

class _ChildScreenState extends State<ChildScreen> {
  final _localRenderer = RTCVideoRenderer();
  final _uuid = const Uuid();
  final SignalingService _signaling = SignalingService();

  RTCPeerConnection? _pc;
  MediaStream? _localStream;
  String? _roomId;
  bool _isParentConnected = false;

  StreamSubscription<DatabaseEvent>? _answerSub;
  StreamSubscription<DatabaseEvent>? _answerCandidatesSub;
  StreamSubscription<DatabaseEvent>? _callerCandidatesSub;

  final Map<String, dynamic> _config = {
    'iceServers': [
      {'urls': 'stun:stun.l.google.com:19302'},
    ]
  };

  @override
  void initState() {
    super.initState();
    _localRenderer.initialize();
    _prepareRoom();
  }

  @override
  void dispose() {
    _answerSub?.cancel();
    _answerCandidatesSub?.cancel();
    _callerCandidatesSub?.cancel();
    _localRenderer.dispose();
    _localStream?.dispose();
    _pc?.close();
    super.dispose();
  }

  Future<void> _prepareRoom() async {
    final roomId = _uuid.v4().substring(0, 6);
    setState(() => _roomId = roomId);

    _pc = await createPeerConnection(_config);

    _pc!.onIceCandidate = (RTCIceCandidate? candidate) {
      if (candidate != null) {
        _signaling.pushCallerCandidate(roomId, {
          'candidate': candidate.candidate,
          'sdpMid': candidate.sdpMid,
          'sdpMLineIndex': candidate.sdpMLineIndex,
        });
      }
    };

    try {
      final constraints = {
        'audio': false,
        'video': {
          'facingMode': 'user',
          'width': 640,
          'height': 480,
          'frameRate': 30,
        }
      };

      _localStream = await navigator.mediaDevices.getUserMedia(constraints);
      _localRenderer.srcObject = _localStream;

      _localStream?.getTracks().forEach((track) {
        _pc!.addTrack(track, _localStream!);
      });

      final offer = await _pc!.createOffer();
      await _pc!.setLocalDescription(offer);

      await _signaling.setOffer(roomId, {
        'sdp': offer.sdp,
        'type': offer.type,
      });

      _answerSub = _signaling.onAnswer(roomId).listen((event) async {
        if (event.snapshot.value == null) return;
        final data = Map<String, dynamic>.from(event.snapshot.value as Map);
        final answer = RTCSessionDescription(data['sdp'], data['type']);
        await _pc!.setRemoteDescription(answer);
        setState(() => _isParentConnected = true);
      });

      _answerCandidatesSub = _signaling.onAnswerCandidates(roomId).listen((event) {
        if (event.snapshot.value == null) return;
        final data = Map<String, dynamic>.from(event.snapshot.value as Map);
        final candidate = RTCIceCandidate(
          data['candidate'],
          data['sdpMid'],
          data['sdpMLineIndex'],
        );
        _pc!.addCandidate(candidate);
      });
    } catch (e) {
      debugPrint("❌ Media stream failed: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Media stream failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Child - Camera Share')),
      body: Column(
        children: [
          const SizedBox(height: 12),
          Text('Room ID:', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          SelectableText(
            _roomId ?? 'Generating...',
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          if (_isParentConnected)
            const Text("Parent connected. Streaming camera...")
          else
            const Text("Waiting for parent to connect..."),
          const SizedBox(height: 12),
          Expanded(
            child: RTCVideoView(_localRenderer, mirror: true),
          ),
        ],
      ),
    );
  }
}