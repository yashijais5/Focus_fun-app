// import 'dart:async';
// import 'package:flutter/material.dart';
// //import 'package:flutter_application_11/siginal.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import 'signaling.dart';

// class ParentScreen extends StatefulWidget {
//   const ParentScreen({super.key});
//   @override
//   State<ParentScreen> createState() => _ParentScreenState();
// }

// class _ParentScreenState extends State<ParentScreen> {
//   final _code = TextEditingController();
//   final _remote = RTCVideoRenderer();
//   final _sig = SignalingService();

//   RTCPeerConnection? _pc;
//   StreamSubscription? _callerCandSub;
//   bool _connected = false;

//   final _config = {
//     'iceServers': [
//       {'urls': 'stun:stun.l.google.com:19302'}
//     ],
//   };

//   @override
//   void initState() {
//     super.initState();
//     _remote.initialize();
//     _loadSavedRoomId(); // load previously saved roomId
//   }

//   @override
//   void dispose() {
//     _code.dispose();
//     _remote.srcObject = null;
//     _remote.dispose();
//     _callerCandSub?.cancel();
//     _pc?.close();
//     super.dispose();
//   }

//   Future<void> _loadSavedRoomId() async {
//     final prefs = await SharedPreferences.getInstance();
//     final savedRoomId = prefs.getString('roomId');
//     if (savedRoomId != null && savedRoomId.isNotEmpty) {
//       _code.text = savedRoomId;
//       _join(auto: true);
//     }
//   }

//   Future<void> _saveRoomId(String roomId) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('roomId', roomId);
//   }

//   Future<void> _join({bool auto = false}) async {
//     final roomId = _code.text.trim();
//     if (roomId.isEmpty) {
//       if (!auto) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Enter room ID')),
//         );
//       }
//       return;
//     }

//     final offer = await _sig.getOffer(roomId);
//     if (offer == null) {
//       if (!auto) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Offer not found')),
//         );
//       }
//       return;
//     }

//     _pc = await createPeerConnection(_config);

//     _pc!.onTrack = (e) {
//       if (e.streams.isNotEmpty) {
//         _remote.srcObject = e.streams.first;
//         setState(() => _connected = true);
//       }
//     };

//     _pc!.onIceCandidate = (c) {
//       if (c != null && c.candidate != null) {
//         _sig.pushAnswerCandidate(roomId, {
//           'candidate': c.candidate,
//           'sdpMid': c.sdpMid,
//           'sdpMLineIndex': c.sdpMLineIndex,
//         });
//       }
//     };

//     await _pc!.setRemoteDescription(
//         RTCSessionDescription(offer['sdp'], offer['type']));
//     final answer = await _pc!.createAnswer();
//     await _pc!.setLocalDescription(answer);
//     await _sig.setAnswer(roomId, {'sdp': answer.sdp, 'type': answer.type});

//     _callerCandSub = _sig.onCallerCandidates(roomId).listen((ev) {
//       final cand = candidateFromSnapshot(ev.snapshot.value);
//       if (cand != null) _pc?.addCandidate(cand);
//     });

//     // ✅ Save roomId only when manually joining
//     if (!auto) {
//       _saveRoomId(roomId);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Parent — View Screen')),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: TextField(
//               controller: _code,
//               decoration: const InputDecoration(
//                 labelText: 'Enter Room ID',
//                 border: OutlineInputBorder(),
//               ),
//             ),
//           ),
//           ElevatedButton(onPressed: () => _join(), child: const Text('Connect')),
//           const SizedBox(height: 8),
//           Expanded(
//             child: Container(
//               color: Colors.black,
//               child: RTCVideoView(
//                 _remote,
//                 objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain,
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: Text(_connected ? '✅ Connected' : '⏳ Not connected'),
//           ),
//         ],
//       ),
//     );
//   }
// }


// parent_screen.dart
// ParentScreen.dart

// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class ParentScreenViewerPage extends StatefulWidget {
//   const ParentScreenViewerPage({Key? key}) : super(key: key);

//   @override
//   State<ParentScreenViewerPage> createState() => _ParentScreenViewerPageState();
// }

// class _ParentScreenViewerPageState extends State<ParentScreenViewerPage> {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final RTCVideoRenderer _renderer = RTCVideoRenderer();
//   RTCPeerConnection? _peerConnection;
//   final TextEditingController _sessionController = TextEditingController();
//   bool isViewing = false;
//   String? sessionId;

//   @override
//   void initState() {
//     super.initState();
//     _renderer.initialize();
//   }

//   Future<void> startViewing() async {
//     if (_sessionController.text.isEmpty) return;

//     sessionId = _sessionController.text;

//     // Create peer connection
//     _peerConnection = await createPeerConnection({
//       'iceServers': [
//         {'urls': 'stun:stun.l.google.com:19302'},
//       ]
//     });

//     // Render incoming stream (Android/iOS)
//     _peerConnection!.onAddStream = (MediaStream stream) {
//       setState(() {
//         _renderer.srcObject = stream;
//       });
//     };

//     // Render incoming stream (Web)
//     _peerConnection!.onTrack = (RTCTrackEvent event) {
//       if (event.streams.isNotEmpty) {
//         setState(() {
//           _renderer.srcObject = event.streams[0];
//         });
//       }
//     };

//     // ICE candidates from parent
//     _peerConnection!.onIceCandidate = (RTCIceCandidate? candidate) async {
//       if (candidate != null) {
//         await _firestore
//             .collection('sessions')
//             .doc(sessionId)
//             .collection('iceCandidates')
//             .add({
//           'from': 'parent',
//           'candidate': candidate.toMap(),
//         });
//       }
//     };

//     // Get offer from Firestore
//     DocumentSnapshot doc = await _firestore.collection('sessions').doc(sessionId).get();
//     if (!doc.exists) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Session not found!')),
//       );
//       return;
//     }
//     String offer = doc['offer'];

//     await _peerConnection!.setRemoteDescription(RTCSessionDescription(offer, 'offer'));

//     // Create answer
//     RTCSessionDescription answer = await _peerConnection!.createAnswer();
//     await _peerConnection!.setLocalDescription(answer);

//     // Send answer to Firestore
//     await _firestore.collection('sessions').doc(sessionId).update({
//       'answer': answer.sdp,
//     });

//     // Listen for ICE candidates from child
//     _firestore
//         .collection('sessions')
//         .doc(sessionId)
//         .collection('iceCandidates')
//         .snapshots()
//         .listen((snapshot) {
//       for (var docChange in snapshot.docChanges) {
//         var data = docChange.doc.data()!;
//         if (data['from'] == 'child') {
//           RTCIceCandidate candidate = RTCIceCandidate(
//             data['candidate']['candidate'],
//             data['candidate']['sdpMid'],
//             data['candidate']['sdpMLineIndex'],
//           );
//           _peerConnection!.addCandidate(candidate);
//         }
//       }
//     });

//     setState(() {
//       isViewing = true;
//     });
//   }

//   @override
//   void dispose() {
//     _peerConnection?.close();
//     _renderer.dispose();
//     _sessionController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Parent Screen Viewer')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             if (!isViewing) ...[
//               TextField(
//                 controller: _sessionController,
//                 decoration: const InputDecoration(
//                   labelText: 'Enter Child Session ID',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               ElevatedButton(
//                 onPressed: startViewing,
//                 child: const Text('View Child Screen'),
//               ),
//             ],
//             if (isViewing) ...[
//               const Text('Viewing Child Screen'),
//               const SizedBox(height: 10),
//               Expanded(
//                 child: RTCVideoView(
//                   _renderer,
//                   objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain,
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'screensharing.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

class ParentScreen extends StatefulWidget {
  const ParentScreen({super.key});

  @override
  State<ParentScreen> createState() => _ParentScreenState();
}

class _ParentScreenState extends State<ParentScreen> {
  final _remoteRenderer = RTCVideoRenderer();
  RTCPeerConnection? _pc;
  final _signaling = SignalingService();
  final TextEditingController _roomController = TextEditingController();

  bool _connected = false;

  @override
  void initState() {
    super.initState();
    _remoteRenderer.initialize();
  }

  Future<void> _connect() async {
    final roomId = _roomController.text.trim();
    if (roomId.isEmpty) return;

    _pc = await createPeerConnection({
      "iceServers": [
        {"urls": "stun:stun.l.google.com:19302"}
      ]
    });

    _pc?.onTrack = (event) {
      if (event.streams.isNotEmpty) {
        _remoteRenderer.srcObject = event.streams[0];
      }
    };

    await _signaling.joinRoom(_pc!, roomId);

    setState(() => _connected = true);
  }

  @override
  void dispose() {
    _remoteRenderer.dispose();
    _pc?.close();
    _roomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Parent Screen (Viewer)")),
      body: Column(
        children: [
          if (!_connected)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: _roomController,
                    decoration: const InputDecoration(
                      labelText: "Enter Room ID",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _connect,
                    child: const Text("Connect"),
                  ),
                ],
              ),
            ),
          if (_connected)
            Expanded(child: RTCVideoView(_remoteRenderer)),
        ],
      ),
    );
  }
}