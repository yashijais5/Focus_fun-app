import 'dart:math';
import 'package:flutter/material.dart';
import 'screensharing.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:screen_share_plugin/screen_share_plugin.dart';

class Controller extends StatefulWidget {
  final RTCVideoRenderer localRenderer;
  final SignalingService signaling;

  const Controller({
    super.key,
    required this.localRenderer,
    required this.signaling,
  });

  @override
  State<Controller> createState() => _ControllerState();
}

class _ControllerState extends State<Controller> {
  RTCPeerConnection? _pc;
  MediaStream? _screenStream;
  String? _roomId;

  String _generateRoomId() {
    final random = Random();
    return (100000 + random.nextInt(900000)).toString(); // 6-digit code
  }

  Future<void> _startShare() async {
    _roomId = _generateRoomId();

    // 🔹 Start native screen share
    await ScreenSharePlugin.startScreenShare();

    // 🔹 Capture the system screen stream with better constraints
    _screenStream = await navigator.mediaDevices.getDisplayMedia({
      'video': {
        'mandatory': {
          'minWidth': 1280,
          'minHeight': 720,
          'maxWidth': 1920,
          'maxHeight': 1080,
          'minFrameRate': 15,
          'maxFrameRate': 30,
        },
        'optional': [],
      },
      'audio': false,
    });

    // Create PeerConnection
    _pc = await createPeerConnection({
      "iceServers": [
        {"urls": "stun:stun.l.google.com:19302"}
      ]
    });

    // Add screen tracks
    _screenStream?.getTracks().forEach((t) {
      _pc?.addTrack(t, _screenStream!);
    });

    // Show local preview
    widget.localRenderer.srcObject = _screenStream;

    // Create signaling room
    await widget.signaling.createRoom(_pc!, _roomId!);

    setState(() {});
  }

  Future<void> _stopShare() async {
    // 🔹 Stop system capture
    await ScreenSharePlugin.stopScreenShare();

    await _screenStream?.dispose();
    await _pc?.close();
    widget.localRenderer.srcObject = null;

    if (_roomId != null) {
      await widget.signaling.deleteRoom(_roomId!);
    }

    setState(() => _roomId = null);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_roomId != null)
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: SelectableText(
              "Room ID: $_roomId",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(onPressed: _startShare, child: const Text("Start Share")),
            ElevatedButton(onPressed: _stopShare, child: const Text("Stop Share")),
          ],
        ),
      ],
    );
  }
}