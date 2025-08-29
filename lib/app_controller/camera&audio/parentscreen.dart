import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:focus_fun_app/app_controller/screen_controller/signaling.dart';

class ParentScreen extends StatefulWidget {
  const ParentScreen({super.key});

  @override
  State<ParentScreen> createState() => _ParentScreenState();
}

class _ParentScreenState extends State<ParentScreen> {
  final _codeController = TextEditingController();
  final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
  final SignalingService _signaling = SignalingService();

  RTCPeerConnection? _pc;
  StreamSubscription<DatabaseEvent>? _callerCandidatesSub;
  bool _connected = false;

  final Map<String, dynamic> _config = {
    'iceServers': [
      {'urls': 'stun:stun.l.google.com:19302'},
    ]
  };

  @override
  void initState() {
    super.initState();
    _initializeRenderer();
  }

  Future<void> _initializeRenderer() async {
    try {
      await _remoteRenderer.initialize();
      debugPrint("✅ Remote video renderer initialized.");
    } catch (e) {
      debugPrint("⚠️ Failed to initialize renderer: $e");
    }
  }

  @override
  void dispose() {
    debugPrint("🧹 Cleaning up ParentScreen resources...");
    _codeController.dispose();

    try {
      _remoteRenderer.srcObject = null;
      _remoteRenderer.dispose();
    } catch (_) {}

    try {
      _pc?.close();
    } catch (_) {}

    _callerCandidatesSub?.cancel();
    super.dispose();
  }

  Future<void> _joinRoom() async {
    final roomId = _codeController.text.trim();
    if (roomId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a Room ID')),
      );
      return;
    }

    try {
      debugPrint("🔎 Trying to join room: $roomId");
      final offer = await _signaling.getOffer(roomId);

      if (offer == null || offer['sdp'] == null || offer['type'] == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No such room or offer not found')),
        );
        return;
      }

      _pc = await createPeerConnection(_config);
      debugPrint("✅ PeerConnection created");

      // Attach incoming tracks safely
      _pc!.onTrack = (RTCTrackEvent event) {
        if (event.track.kind != 'video') return;

        if (event.streams.isNotEmpty) {
          _remoteRenderer.srcObject = event.streams.first;
        } else {
          navigator.mediaDevices
              .getUserMedia({'audio': false, 'video': false}).then((ms) {
            ms.addTrack(event.track);
            _remoteRenderer.srcObject = ms;
          }).catchError((e) {
            debugPrint("⚠️ Failed to attach remote track: $e");
          });
        }

        if (mounted) setState(() => _connected = true);
      };

      // Push local ICE candidates
      _pc!.onIceCandidate = (RTCIceCandidate? candidate) {
        if (candidate != null && candidate.candidate != null) {
          _signaling.pushAnswerCandidate(roomId, {
            'candidate': candidate.candidate,
            'sdpMid': candidate.sdpMid,
            'sdpMLineIndex': candidate.sdpMLineIndex,
          });
        }
      };

      // Set remote description from child's offer
      await _pc!.setRemoteDescription(
        RTCSessionDescription(offer['sdp'], offer['type']),
      );
      debugPrint("📥 Remote description set.");

      // Create and set local answer
      final answer = await _pc!.createAnswer();
      await _pc!.setLocalDescription(answer);
      debugPrint("📤 Local answer set.");

      // Push answer to Firebase
      await _signaling.setAnswer(roomId, {
        'sdp': answer.sdp,
        'type': answer.type,
      });

      // Listen for ICE candidates from child
      _callerCandidatesSub =
          _signaling.onCallerCandidates(roomId).listen((event) {
        final snapshotValue = event.snapshot.value;
        if (snapshotValue == null || snapshotValue is! Map) return;

        snapshotValue.forEach((key, value) {
          if (value is Map && value['candidate'] != null) {
            final candidate = RTCIceCandidate(
              value['candidate'] as String?,
              value['sdpMid'] as String?,
              value['sdpMLineIndex'],
            );
            if (candidate.candidate != null) _pc?.addCandidate(candidate);
          }
        });
      });
    } catch (e) {
      debugPrint("❌ Error joining room: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Connection failed: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parent - View Screen')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _codeController,
              decoration: const InputDecoration(
                labelText: 'Enter Room ID',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: _joinRoom,
            child: const Text('Connect'),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Container(
              color: Colors.black12,
              child: RTCVideoView(
                _remoteRenderer,
                objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              _connected
                  ? '✅ Connected and viewing screen'
                  : '⏳ Not connected yet',
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}