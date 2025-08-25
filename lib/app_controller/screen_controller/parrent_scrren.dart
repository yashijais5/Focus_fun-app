import 'dart:async';
import 'package:flutter/material.dart';
//import 'package:flutter_application_11/siginal.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'signaling.dart';

class ParentScreen extends StatefulWidget {
  const ParentScreen({super.key});
  @override
  State<ParentScreen> createState() => _ParentScreenState();
}

class _ParentScreenState extends State<ParentScreen> {
  final _code = TextEditingController();
  final _remote = RTCVideoRenderer();
  final _sig = SignalingService();

  RTCPeerConnection? _pc;
  StreamSubscription? _callerCandSub;
  bool _connected = false;

  final _config = {
    'iceServers': [
      {'urls': 'stun:stun.l.google.com:19302'}
    ],
  };

  @override
  void initState() {
    super.initState();
    _remote.initialize();
    _loadSavedRoomId(); // load previously saved roomId
  }

  @override
  void dispose() {
    _code.dispose();
    _remote.srcObject = null;
    _remote.dispose();
    _callerCandSub?.cancel();
    _pc?.close();
    super.dispose();
  }

  Future<void> _loadSavedRoomId() async {
    final prefs = await SharedPreferences.getInstance();
    final savedRoomId = prefs.getString('roomId');
    if (savedRoomId != null && savedRoomId.isNotEmpty) {
      _code.text = savedRoomId;
      _join(auto: true);
    }
  }

  Future<void> _saveRoomId(String roomId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('roomId', roomId);
  }

  Future<void> _join({bool auto = false}) async {
    final roomId = _code.text.trim();
    if (roomId.isEmpty) {
      if (!auto) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter room ID')),
        );
      }
      return;
    }

    final offer = await _sig.getOffer(roomId);
    if (offer == null) {
      if (!auto) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Offer not found')),
        );
      }
      return;
    }

    _pc = await createPeerConnection(_config);

    _pc!.onTrack = (e) {
      if (e.streams.isNotEmpty) {
        _remote.srcObject = e.streams.first;
        setState(() => _connected = true);
      }
    };

    _pc!.onIceCandidate = (c) {
      if (c != null && c.candidate != null) {
        _sig.pushAnswerCandidate(roomId, {
          'candidate': c.candidate,
          'sdpMid': c.sdpMid,
          'sdpMLineIndex': c.sdpMLineIndex,
        });
      }
    };

    await _pc!.setRemoteDescription(
        RTCSessionDescription(offer['sdp'], offer['type']));
    final answer = await _pc!.createAnswer();
    await _pc!.setLocalDescription(answer);
    await _sig.setAnswer(roomId, {'sdp': answer.sdp, 'type': answer.type});

    _callerCandSub = _sig.onCallerCandidates(roomId).listen((ev) {
      final cand = candidateFromSnapshot(ev.snapshot.value);
      if (cand != null) _pc?.addCandidate(cand);
    });

    // ✅ Save roomId only when manually joining
    if (!auto) {
      _saveRoomId(roomId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parent — View Screen')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _code,
              decoration: const InputDecoration(
                labelText: 'Enter Room ID',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          ElevatedButton(onPressed: () => _join(), child: const Text('Connect')),
          const SizedBox(height: 8),
          Expanded(
            child: Container(
              color: Colors.black,
              child: RTCVideoView(
                _remote,
                objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(_connected ? '✅ Connected' : '⏳ Not connected'),
          ),
        ],
      ),
    );
  }
}