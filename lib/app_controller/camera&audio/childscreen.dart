// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:focus_fun_app/app_controller/screen_controller/signaling.dart';
// import 'package:uuid/uuid.dart';
// import 'package:firebase_database/firebase_database.dart';

// class ChildScreen extends StatefulWidget {
//   const ChildScreen({super.key});

//   @override
//   State<ChildScreen> createState() => _ChildScreenState();
// }

// class _ChildScreenState extends State<ChildScreen> {
//   final _localRenderer = RTCVideoRenderer();
//   final _uuid = const Uuid();
//   final SignalingService _signaling = SignalingService();

//   RTCPeerConnection? _pc;
//   MediaStream? _localStream;
//   String? _roomId;
//   bool _isParentConnected = false;

//   StreamSubscription<DatabaseEvent>? _answerSub;
//   StreamSubscription<DatabaseEvent>? _answerCandidatesSub;
//   StreamSubscription<DatabaseEvent>? _callerCandidatesSub;

//   final Map<String, dynamic> _config = {
//     'iceServers': [
//       {'urls': 'stun:stun.l.google.com:19302'},
//     ]
//   };

//   @override
//   void initState() {
//     super.initState();
//     _localRenderer.initialize();
//     _prepareRoom();
//   }

//   @override
//   void dispose() {
//     _answerSub?.cancel();
//     _answerCandidatesSub?.cancel();
//     _callerCandidatesSub?.cancel();
//     _localRenderer.dispose();
//     _localStream?.dispose();
//     _pc?.close();
//     super.dispose();
//   }

//   Future<void> _prepareRoom() async {
//     final roomId = _uuid.v4().substring(0, 6);
//     setState(() => _roomId = roomId);

//     _pc = await createPeerConnection(_config);

//     _pc!.onIceCandidate = (RTCIceCandidate? candidate) {
//       if (candidate != null) {
//         _signaling.pushCallerCandidate(roomId, {
//           'candidate': candidate.candidate,
//           'sdpMid': candidate.sdpMid,
//           'sdpMLineIndex': candidate.sdpMLineIndex,
//         });
//       }
//     };

//     try {
//       final constraints = {
//         'audio': false,
//         'video': {
//           'facingMode': 'user',
//           'width': 640,
//           'height': 480,
//           'frameRate': 30,
//         }
//       };

//       _localStream = await navigator.mediaDevices.getUserMedia(constraints);
//       _localRenderer.srcObject = _localStream;

//       _localStream?.getTracks().forEach((track) {
//         _pc!.addTrack(track, _localStream!);
//       });

//       final offer = await _pc!.createOffer();
//       await _pc!.setLocalDescription(offer);

//       await _signaling.setOffer(roomId, {
//         'sdp': offer.sdp,
//         'type': offer.type,
//       });

//       _answerSub = _signaling.onAnswer(roomId).listen((event) async {
//         if (event.snapshot.value == null) return;
//         final data = Map<String, dynamic>.from(event.snapshot.value as Map);
//         final answer = RTCSessionDescription(data['sdp'], data['type']);
//         await _pc!.setRemoteDescription(answer);
//         setState(() => _isParentConnected = true);
//       });

//       _answerCandidatesSub = _signaling.onAnswerCandidates(roomId).listen((event) {
//         if (event.snapshot.value == null) return;
//         final data = Map<String, dynamic>.from(event.snapshot.value as Map);
//         final candidate = RTCIceCandidate(
//           data['candidate'],
//           data['sdpMid'],
//           data['sdpMLineIndex'],
//         );
//         _pc!.addCandidate(candidate);
//       });
//     } catch (e) {
//       debugPrint("❌ Media stream failed: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Media stream failed: $e')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Child - Camera Share')),
//       body: Column(
//         children: [
//           const SizedBox(height: 12),
//           Text('Room ID:', style: Theme.of(context).textTheme.titleMedium),
//           const SizedBox(height: 6),
//           SelectableText(
//             _roomId ?? 'Generating...',
//             style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 20),
//           if (_isParentConnected)
//             const Text("Parent connected. Streaming camera...")
//           else
//             const Text("Waiting for parent to connect..."),
//           const SizedBox(height: 12),
//           Expanded(
//             child: RTCVideoView(_localRenderer, mirror: true),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'dart:async';
// import 'package:firebase_database/firebase_database.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:uuid/uuid.dart';
// import 'signaling.dart';

// class ChildScreen extends StatefulWidget {
//   const ChildScreen({super.key});

//   @override
//   State<ChildScreen> createState() => _ChildScreenState();
// }

// class _ChildScreenState extends State<ChildScreen> {
//   final _renderer = RTCVideoRenderer();
//   final _uuid = const Uuid();
//   final _signaling = SignalingService();

//   RTCPeerConnection? _pc;
//   MediaStream? _localStream;
//   RTCRtpSender? _videoSender;
//   String? _roomId;
//   bool _isParentConnected = false;

//   StreamSubscription<DatabaseEvent>? _answerSub;
//   StreamSubscription<DatabaseEvent>? _answerCandSub;
//   StreamSubscription<DatabaseEvent>? _cameraCmdSub;
//   StreamSubscription<DatabaseEvent>? _roomDeletionSub;

//   final Map<String, dynamic> _config = {
//     'iceServers': [
//       {'urls': 'stun:stun.l.google.com:19302'},
//     ]
//   };

//   @override
//   void initState() {
//     super.initState();
//     _renderer.initialize();
//     _setup();
//   }

//   @override
//   void dispose() {
//     _answerSub?.cancel();
//     _answerCandSub?.cancel();
//     _cameraCmdSub?.cancel();
//     _roomDeletionSub?.cancel();

//     _renderer.dispose();
//     _localStream?.dispose();
//     _pc?.close();
//     super.dispose();
//   }

//   Future<void> _setup() async {
//     final prefs = await SharedPreferences.getInstance();
//     var id = prefs.getString('room_id');
//     if (id == null || id.isEmpty) {
//       id = _uuid.v4().substring(0, 6);
//       await prefs.setString('room_id', id);
//     }
//     setState(() => _roomId = id);

//     await _createRoom(_roomId!);

//     /// 🔁 Watch for room deletion from parent
//     _roomDeletionSub = _signaling.roomRef(_roomId!).onValue.listen((event) async {
//       if (event.snapshot.value == null) {
//         debugPrint('Room was deleted by parent. Recreating...');
//         await _createRoom(_roomId!);
//         setState(() => _isParentConnected = false);
//       }
//     });

//     _answerSub = _signaling.onAnswer(_roomId!).listen((e) async {
//       if (e.snapshot.value == null) return;
//       final m = Map<String, dynamic>.from(e.snapshot.value as Map);
//       final answer = RTCSessionDescription(m['sdp'], m['type']);
//       await _pc!.setRemoteDescription(answer);
//       setState(() => _isParentConnected = true);
//     });

//     _answerCandSub = _signaling.onAnswerCandidates(_roomId!).listen((e) {
//       if (e.snapshot.value == null) return;
//       final m = Map<String, dynamic>.from(e.snapshot.value as Map);
//       final cand = RTCIceCandidate(m['candidate'], m['sdpMid'], m['sdpMLineIndex']);
//       _pc!.addCandidate(cand);
//     });

//     _cameraCmdSub = _signaling.onCameraSwitch(_roomId!).listen((e) async {
//       final v = e.snapshot.value as String?;
//       if (v == 'front') {
//         await _switchToCamera('user');
//       } else if (v == 'rear') {
//         await _switchToCamera('environment');
//       }
//     });
//   }

//   Future<void> _createRoom(String roomId) async {
//     //await _pc?.close();
//     _pc = await createPeerConnection(_config);
//       await _switchToCamera('environment'); // start rear by default
//     await _switchToCamera('environment');

//     _pc!.onIceCandidate = (c) {
//       if (c.candidate != null) {
//         _signaling.pushCallerCandidate(roomId, {
//           'candidate': c.candidate,
//           'sdpMid': c.sdpMid,
//           'sdpMLineIndex': c.sdpMLineIndex,
//         });
//       }
//     };

//     final offer = await _pc!.createOffer();
//     await _pc!.setLocalDescription(offer);

//     await _signaling.setOffer(roomId, {'sdp': offer.sdp, 'type': offer.type});
//    // await _signaling.clearAnswer(roomId);
//    // await _signaling.clearCandidates(roomId);
//   }

//   Future<void> _switchToCamera(String facingMode) async {
//     try {
//       await _localStream?.dispose();
//     } catch (_) {}

//     final newStream = await navigator.mediaDevices.getUserMedia({
//       'audio': false,
//       'video': {'facingMode': facingMode},
//     });

//     if (_videoSender == null) {
//       final sender = await _pc!.addTrack(newStream.getVideoTracks()[0], newStream);
//       _videoSender = sender;
//     } else {
//       await _videoSender!.replaceTrack(newStream.getVideoTracks()[0]);
//     }

//     setState(() {
//       _localStream = newStream;
//       _renderer.srcObject = newStream;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Child – Remote Camera')),
//       body: Column(
//         children: [
//           const SizedBox(height: 12),
//           Text('Room ID: ${_roomId ?? '...'}',
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 8),
//           Text(_isParentConnected ? '✅ Parent connected' : '⌛ Waiting for parent...'),
//           const SizedBox(height: 12),
//           Expanded(
//             child: RTCVideoView(
//               _renderer,
//               mirror: false,
//               objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 ElevatedButton(
//                   onPressed: () => _switchToCamera('environment'),
//                   child: const Text('Rear (local test)'),
//                 ),
//                 ElevatedButton(
//                   onPressed: () => _switchToCamera('user'),
//                   child: const Text('Front (local test)'),
//                 ),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'controller.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

class ChildScreen extends StatefulWidget {
  const ChildScreen({super.key});

  @override
  State<ChildScreen> createState() => _ChildScreenState();
}

class _ChildScreenState extends State<ChildScreen> {
  final _cameraService = CameraStreamService();

  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    await _cameraService.init();
    setState(() {
      _isInitialized = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Child – Remote Camera')),
      body: Column(
        children: [
          const SizedBox(height: 12),
          Text('Room ID: ${_cameraService.roomId ?? '...'}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('✅ Streaming camera...'),
          const SizedBox(height: 12),
          Expanded(
            child: _isInitialized
                ? RTCVideoView(
                    _cameraService.renderer,
                    mirror: false,
                    objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain,
                  )
                : const Center(child: CircularProgressIndicator()),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _cameraService.switchCamera('environment'),
                  child: const Text('Rear (local test)'),
                ),
                ElevatedButton(
                  onPressed: () => _cameraService.switchCamera('user'),
                  child: const Text('Front (local test)'),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}