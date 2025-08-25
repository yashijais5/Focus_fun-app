import 'dart:async';
import 'package:flutter/material.dart';
//import 'package:flutter_application_11/siginal.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:uuid/uuid.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Optional plugin; wrap in try/catch to avoid plugin-specific crashes on devices.
import 'package:screen_share_plugin/screen_share_plugin.dart';

import 'signaling.dart';

class ChildScreen extends StatefulWidget {
  const ChildScreen({super.key});
  @override
  State<ChildScreen> createState() => _ChildScreenState();
}

class _ChildScreenState extends State<ChildScreen> {
  final _uuid = const Uuid();
  final _local = RTCVideoRenderer();
  final _sig = SignalingService();

  RTCPeerConnection? _pc;
  MediaStream? _screenStream;
  StreamSubscription? _ansSub;
  StreamSubscription? _ansCandSub;

  String? _roomId;
  bool _sharing = false;
  bool _viewerConnected = false;

  final _config = {
    'iceServers': [
      {'urls': 'stun:stun.l.google.com:19302'}
    ],
  };

  @override
  void initState() {
    super.initState();
    _local.initialize();
    _restoreSharingState(); // restore saved Room ID and sharing state
  }

  @override
  void dispose() {
    _ansSub?.cancel();
    _ansCandSub?.cancel();
    try {
      _local.srcObject = null;
      _local.dispose();
    } catch (_) {}
    try {
      _screenStream?.getTracks().forEach((t) => t.stop());
      _screenStream?.dispose();
    } catch (_) {}
    try {
      _pc?.close();
    } catch (_) {}
    super.dispose();
  }

  Future<void> _restoreSharingState() async {
    final prefs = await SharedPreferences.getInstance();
    final savedRoomId = prefs.getString('roomId');
    final wasSharing = prefs.getBool('isSharing') ?? false;

    if (savedRoomId != null && wasSharing) {
      setState(() {
        _roomId = savedRoomId;
      });
      _startSharing(resume: true); // resume with old roomId
    }
  }

  Future<void> _saveSharingState({required String roomId, required bool isSharing}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('roomId', roomId);
    await prefs.setBool('isSharing', isSharing);
  }

  Future<void> _clearSharingState() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('roomId');
    await prefs.remove('isSharing');
  }

  Future<void> _startSharing({bool resume = false}) async {
    if (_sharing) return;
    final roomId = resume ? _roomId! : _uuid.v4().substring(0, 6);
    setState(() => _roomId = roomId);

    try {
      try {
        await ScreenSharePlugin.startScreenShare();
      } catch (_) {}

      _pc = await createPeerConnection(_config);
      _pc!.onIceCandidate = (c) {
        if (c != null && c.candidate != null) {
          _sig.pushCallerCandidate(roomId, {
            'candidate': c.candidate,
            'sdpMid': c.sdpMid,
            'sdpMLineIndex': c.sdpMLineIndex,
          });
        }
      };

      // Request display media (screen)
      final constraints = {
        'video': {
          'mandatory': {'minWidth': 640, 'minHeight': 480, 'minFrameRate': 15},
          'facingMode': 'environment',
        },
        'audio': false,
      };
      _screenStream = await navigator.mediaDevices.getDisplayMedia(constraints);
      if (_screenStream == null) throw Exception('getDisplayMedia returned null');

      _local.srcObject = _screenStream;
      for (var t in _screenStream!.getTracks()) {
        _pc?.addTrack(t, _screenStream!);
      }

      setState(() => _sharing = true);
      await _saveSharingState(roomId: roomId, isSharing: true);

      final offer = await _pc!.createOffer({'offerToReceiveVideo': 0});
      await _pc!.setLocalDescription(offer);
      await _sig.setOffer(roomId, {'sdp': offer.sdp, 'type': offer.type});

      _listenForAnswer(roomId);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to start: $e')),
        );
        setState(() => _sharing = false);
      }
    }
  }

  void _listenForAnswer(String roomId) {
    _ansSub = _sig.onAnswer(roomId).listen((ev) async {
      final v = ev.snapshot.value;
      if (v is! Map) return;
      final sdp = v['sdp']?.toString();
      final type = v['type']?.toString();
      if (sdp == null || type == null) return;
      await _pc?.setRemoteDescription(RTCSessionDescription(sdp, type));
      if (mounted) setState(() => _viewerConnected = true);
    });

    _ansCandSub = _sig.onAnswerCandidates(roomId).listen((ev) {
      final cand = candidateFromSnapshot(ev.snapshot.value);
      if (cand != null) _pc?.addCandidate(cand);
    });
  }

  Future<void> _stopSharing() async {
    try {
      _screenStream?.getTracks().forEach((t) => t.stop());
      await _screenStream?.dispose();
      await _pc?.close();
      await _clearSharingState();
    } catch (_) {}
    if (mounted) {
      setState(() {
        _sharing = false;
        _viewerConnected = false;
        _roomId = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Child — Share Screen')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Room ID:', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 6),
            SelectableText(
              _roomId ?? '—',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (!_sharing)
              ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start sharing'),
                onPressed: _startSharing,
              ),
            if (_sharing)
              ElevatedButton.icon(
                icon: const Icon(Icons.stop),
                label: const Text('Stop sharing'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: _stopSharing,
              ),
            const SizedBox(height: 12),
            Text(_viewerConnected ? '✅ Parent connected' : '⌛ Waiting for parent...'),
            const SizedBox(height: 12),
            if (_sharing)
              Text(
                "📡 Sharing screen: ${_screenStream?.id ?? '—'}",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
          ],
        ),
      ),
    );
  }
}