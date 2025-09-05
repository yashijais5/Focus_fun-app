// import 'dart:async';
// import 'package:flutter/material.dart';
// //import 'package:flutter_application_11/siginal.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:uuid/uuid.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// // Optional plugin; wrap in try/catch to avoid plugin-specific crashes on devices.
// import 'package:screen_share_plugin/screen_share_plugin.dart';

// import 'signaling.dart';

// class ChildScreen extends StatefulWidget {
//   const ChildScreen({super.key});
//   @override
//   State<ChildScreen> createState() => _ChildScreenState();
// }

// class _ChildScreenState extends State<ChildScreen> {
//   final _uuid = const Uuid();
//   final _local = RTCVideoRenderer();
//   final _sig = SignalingService();

//   RTCPeerConnection? _pc;
//   MediaStream? _screenStream;
//   StreamSubscription? _ansSub;
//   StreamSubscription? _ansCandSub;

//   String? _roomId;
//   bool _sharing = false;
//   bool _viewerConnected = false;

//   final _config = {
//     'iceServers': [
//       {'urls': 'stun:stun.l.google.com:19302'}
//     ],
//   };

//   @override
//   void initState() {
//     super.initState();
//     _local.initialize();
//     _restoreSharingState(); // restore saved Room ID and sharing state
//   }

//   @override
//   void dispose() {
//     _ansSub?.cancel();
//     _ansCandSub?.cancel();
//     try {
//       _local.srcObject = null;
//       _local.dispose();
//     } catch (_) {}
//     try {
//       _screenStream?.getTracks().forEach((t) => t.stop());
//       _screenStream?.dispose();
//     } catch (_) {}
//     try {
//       _pc?.close();
//     } catch (_) {}
//     super.dispose();
//   }

//   Future<void> _restoreSharingState() async {
//     final prefs = await SharedPreferences.getInstance();
//     final savedRoomId = prefs.getString('roomId');
//     final wasSharing = prefs.getBool('isSharing') ?? false;

//     if (savedRoomId != null && wasSharing) {
//       setState(() {
//         _roomId = savedRoomId;
//       });
//       _startSharing(resume: true); // resume with old roomId
//     }
//   }

//   Future<void> _saveSharingState({required String roomId, required bool isSharing}) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('roomId', roomId);
//     await prefs.setBool('isSharing', isSharing);
//   }

//   Future<void> _clearSharingState() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove('roomId');
//     await prefs.remove('isSharing');
//   }

//   Future<void> _startSharing({bool resume = false}) async {
//     if (_sharing) return;
//     final roomId = resume ? _roomId! : _uuid.v4().substring(0, 6);
//     setState(() => _roomId = roomId);

//     try {
//       try {
//         await ScreenSharePlugin.startScreenShare();
//       } catch (_) {}

//       _pc = await createPeerConnection(_config);
//       _pc!.onIceCandidate = (c) {
//         if (c != null && c.candidate != null) {
//           _sig.pushCallerCandidate(roomId, {
//             'candidate': c.candidate,
//             'sdpMid': c.sdpMid,
//             'sdpMLineIndex': c.sdpMLineIndex,
//           });
//         }
//       };

//       // Request display media (screen)
//       final constraints = {
//         'video': {
//           'mandatory': {'minWidth': 640, 'minHeight': 480, 'minFrameRate': 15},
//           'facingMode': 'environment',
//         },
//         'audio': false,
//       };
//       _screenStream = await navigator.mediaDevices.getDisplayMedia(constraints);
//       if (_screenStream == null) throw Exception('getDisplayMedia returned null');

//       _local.srcObject = _screenStream;
//       for (var t in _screenStream!.getTracks()) {
//         _pc?.addTrack(t, _screenStream!);
//       }

//       setState(() => _sharing = true);
//       await _saveSharingState(roomId: roomId, isSharing: true);

//       final offer = await _pc!.createOffer({'offerToReceiveVideo': 0});
//       await _pc!.setLocalDescription(offer);
//       await _sig.setOffer(roomId, {'sdp': offer.sdp, 'type': offer.type});

//       _listenForAnswer(roomId);
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Failed to start: $e')),
//         );
//         setState(() => _sharing = false);
//       }
//     }
//   }

//   void _listenForAnswer(String roomId) {
//     _ansSub = _sig.onAnswer(roomId).listen((ev) async {
//       final v = ev.snapshot.value;
//       if (v is! Map) return;
//       final sdp = v['sdp']?.toString();
//       final type = v['type']?.toString();
//       if (sdp == null || type == null) return;
//       await _pc?.setRemoteDescription(RTCSessionDescription(sdp, type));
//       if (mounted) setState(() => _viewerConnected = true);
//     });

//     _ansCandSub = _sig.onAnswerCandidates(roomId).listen((ev) {
//       final cand = candidateFromSnapshot(ev.snapshot.value);
//       if (cand != null) _pc?.addCandidate(cand);
//     });
//   }

//   Future<void> _stopSharing() async {
//     try {
//       _screenStream?.getTracks().forEach((t) => t.stop());
//       await _screenStream?.dispose();
//       await _pc?.close();
//       await _clearSharingState();
//     } catch (_) {}
//     if (mounted) {
//       setState(() {
//         _sharing = false;
//         _viewerConnected = false;
//         _roomId = null;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Child — Share Screen')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Text('Room ID:', style: Theme.of(context).textTheme.titleMedium),
//             const SizedBox(height: 6),
//             SelectableText(
//               _roomId ?? '—',
//               style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),
//             if (!_sharing)
//               ElevatedButton.icon(
//                 icon: const Icon(Icons.play_arrow),
//                 label: const Text('Start sharing'),
//                 onPressed: _startSharing,
//               ),
//             if (_sharing)
//               ElevatedButton.icon(
//                 icon: const Icon(Icons.stop),
//                 label: const Text('Stop sharing'),
//                 style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//                 onPressed: _stopSharing,
//               ),
//             const SizedBox(height: 12),
//             Text(_viewerConnected ? '✅ Parent connected' : '⌛ Waiting for parent...'),
//             const SizedBox(height: 12),
//             if (_sharing)
//               Text(
//                 "📡 Sharing screen: ${_screenStream?.id ?? '—'}",
//                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// ChildScreen.dart
// import 'dart:async';
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class ChildScreen extends StatefulWidget {
//   const ChildScreen({super.key});
//   @override
//   State<ChildScreen> createState() => _ChildScreenState();
// }

// class _ChildScreenState extends State<ChildScreen> {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final RTCVideoRenderer _localRenderer = RTCVideoRenderer();
//   RTCPeerConnection? _pc;
//   MediaStream? _screenStream;
//   String? _sessionId;
//   bool _isStreaming = false;

//   StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _sessionSub;
//   StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _calleeCandidatesSub;

//   @override
//   void initState() {
//     super.initState();
//     _localRenderer.initialize();
//     _sessionId = (Random().nextInt(900000) + 100000).toString(); // 6-digit id
//     debugPrint('Child: generated sessionId $_sessionId');
//   }

//   @override
//   void dispose() {
//     _stopStreamingAndCleanup();
//     _localRenderer.dispose();
//     super.dispose();
//   }

//   Map<String, dynamic> _iceConfig() {
//     return {
//       'iceServers': [
//         {'urls': 'stun:stun.l.google.com:19302'},
//         // add TURN if needed
//       ]
//     };
//   }

//   Future<void> _startStreaming() async {
//     if (_isStreaming || _sessionId == null) return;
//     final sessionRef = _firestore.collection('streamSessions').doc(_sessionId);

//     try {
//       debugPrint('Child: Creating session doc ${sessionRef.path}');
//       // ensure doc exists (so parent can find it early if needed)
//       await sessionRef.set({'createdAt': FieldValue.serverTimestamp()});
//       debugPrint('Child: session doc created');

//       // 1) create peer connection
//       _pc = await createPeerConnection(_iceConfig());
//       debugPrint('Child: PeerConnection created');

//       // 2) capture screen (this will trigger ONE system prompt)
//       _screenStream = await navigator.mediaDevices
//           .getDisplayMedia({'video': true, 'audio': false});
//       if (_screenStream == null) {
//         debugPrint('Child: getDisplayMedia returned null');
//         return;
//       }
//       _localRenderer.srcObject = _screenStream;
//       debugPrint('Child: screen stream obtained and set to renderer');

//       // 3) add tracks to pc
//       for (final t in _screenStream!.getTracks()) {
//         _pc!.addTrack(t, _screenStream!);
//         debugPrint('Child: added track ${t.kind}');
//       }

//       // 4) send ICE to callerCandidates
//       _pc!.onIceCandidate = (RTCIceCandidate? cand) {
//         if (cand == null) return;
//         debugPrint('Child: onIceCandidate -> ${cand.candidate}');
//         sessionRef.collection('callerCandidates').add({
//           'candidate': cand.candidate,
//           'sdpMid': cand.sdpMid,
//           'sdpMLineIndex': cand.sdpMLineIndex,
//         });
//       };

//       // 5) create offer and store
//       final offer = await _pc!.createOffer();
//       await _pc!.setLocalDescription(offer);
//       debugPrint('Child: offer created & local desc set');

//       await sessionRef.update({
//         'offer': {'sdp': offer.sdp, 'type': offer.type}
//       });
//       debugPrint('Child: offer written to Firestore at ${sessionRef.path}');

//       // 6) listen for answer
//       _sessionSub = sessionRef.snapshots().listen((snap) async {
//         final data = snap.data();
//         if (data == null) {
//           debugPrint('Child: session doc was deleted');
//           return;
//         }
//         if (data['answer'] != null) {
//           final currentRemote = await _pc!.getRemoteDescription();
//           if (currentRemote != null) {
//             debugPrint('Child: remote description already set, skipping');
//             return;
//           }
//           final ans = data['answer'];
//           final desc = RTCSessionDescription(ans['sdp'], ans['type']);
//           await _pc!.setRemoteDescription(desc);
//           debugPrint('Child: set remote description from answer');
//         }
//       });

//       // 7) listen for parent ICE (calleeCandidates)
//       _calleeCandidatesSub =
//           sessionRef.collection('calleeCandidates').snapshots().listen((snap) {
//         for (final dc in snap.docChanges) {
//           if (dc.type == DocumentChangeType.added) {
//             final d = dc.doc.data();
//             if (d == null) continue;
//             debugPrint('Child: adding remote ICE candidate ${d['candidate']}');
//             _pc!.addCandidate(RTCIceCandidate(
//               d['candidate'],
//               d['sdpMid'],
//               d['sdpMLineIndex'],
//             ));
//           }
//         }
//       });

//       setState(() => _isStreaming = true);
//       debugPrint('Child: streaming started');
//     } catch (e, st) {
//       debugPrint('Child: _startStreaming error: $e\n$st');
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text('Start stream failed: $e')));
//     }
//   }

//   Future<void> _stopStreamingAndCleanup() async {
//     debugPrint('Child: stopStreamingAndCleanup called');
//     try {
//       await _sessionSub?.cancel();
//       await _calleeCandidatesSub?.cancel();

//       // stop tracks
//       try {
//         _screenStream?.getTracks().forEach((t) {
//           try {
//             t.stop();
//           } catch (_) {}
//         });
//         await _screenStream?.dispose();
//       } catch (e) {
//         debugPrint('Child: error stopping screen tracks: $e');
//       }

//       // close pc
//       try {
//         await _pc?.close();
//       } catch (e) {
//         debugPrint('Child: error closing pc: $e');
//       }
//       _pc = null;
//       _localRenderer.srcObject = null;

//       // delete firestore doc + subcollections
//       if (_sessionId != null) {
//         final docRef = _firestore.collection('streamSessions').doc(_sessionId);
//         try {
//           final callers = await docRef.collection('callerCandidates').get();
//           for (final d in callers.docs) await d.reference.delete();
//           final callees = await docRef.collection('calleeCandidates').get();
//           for (final d in callees.docs) await d.reference.delete();
//           final docSnap = await docRef.get();
//           if (docSnap.exists) await docRef.delete();
//           debugPrint('Child: deleted session doc and candidates for $_sessionId');
//         } catch (e) {
//           debugPrint('Child: error deleting session doc: $e');
//         }
//       }

//       setState(() {
//         _isStreaming = false;
//         _sessionId = (Random().nextInt(900000) + 100000).toString();
//       });
//     } catch (e) {
//       debugPrint('Child: cleanup error: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final code = _sessionId ?? '...';
//     return Scaffold(
//       appBar: AppBar(title: const Text('Child Screen (Streamer)')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(children: [
//           Text('Session ID: $code',
//               style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 12),
//           ElevatedButton(
//             onPressed: _isStreaming ? null : _startStreaming,
//             child: Text(_isStreaming ? 'Streaming…' : 'Start Streaming'),
//           ),
//           const SizedBox(height: 12),
//           ElevatedButton(
//             onPressed: _isStreaming ? _stopStreamingAndCleanup : null,
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//             child: const Text('Stop & Cleanup'),
//           ),
//           const SizedBox(height: 12),
//           Expanded(child: RTCVideoView(_localRenderer)),
//         ]),
//       ),
//     );
//   }
// }
// import 'dart:io' show Platform;
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:uuid/uuid.dart';

// class ChildScreenSharePage extends StatefulWidget {
//   const ChildScreenSharePage({Key? key}) : super(key: key);

//   @override
//   State<ChildScreenSharePage> createState() => _ChildScreenSharePageState();
// }

// class _ChildScreenSharePageState extends State<ChildScreenSharePage> {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   RTCPeerConnection? _peerConnection;
//   MediaStream? _screenStream;
//   String? sessionId;
//   bool isSharing = false;

//   Future<void> startScreenShare() async {
//     // 1. Generate unique session ID
//     sessionId = const Uuid().v4();

//     // 2. Capture screen
//     if (kIsWeb) {
//       _screenStream = await navigator.mediaDevices.getDisplayMedia({
//         'video': true,
//         'audio': false,
//       });
//     } else if (Platform.isAndroid) {
//       _screenStream = await navigator.mediaDevices.getDisplayMedia({
//         'video': {'width': 1280, 'height': 720},
//         'audio': false,
//       });
//     }

//     // 3. Create peer connection
//     _peerConnection = await createPeerConnection({
//       'iceServers': [
//         {'urls': 'stun:stun.l.google.com:19302'},
//       ]
//     });

//     // 4. Add screen stream
//     _peerConnection!.addStream(_screenStream!);

//     // 5. Handle ICE candidates from child
//     _peerConnection!.onIceCandidate = (RTCIceCandidate? candidate) async {
//       if (candidate != null) {
//         await _firestore
//             .collection('sessions')
//             .doc(sessionId)
//             .collection('iceCandidates')
//             .add({
//           'from': 'child',
//           'candidate': candidate.toMap(),
//         });
//       }
//     };

//     // 6. Create offer
//     RTCSessionDescription offer = await _peerConnection!.createOffer();
//     await _peerConnection!.setLocalDescription(offer);

//     // 7. Save session ID + offer in Firestore
//     await _firestore.collection('sessions').doc(sessionId).set({
//       'offer': offer.sdp,
//     });

//     // 8. Listen for answer
//     _firestore.collection('sessions').doc(sessionId).snapshots().listen((doc) async {
//       if (doc.exists && doc.data()!['answer'] != null) {
//         await _peerConnection!.setRemoteDescription(
//           RTCSessionDescription(doc['answer'], 'answer'),
//         );
//       }
//     });

//     // 9. Listen for ICE candidates from parent
//     _firestore
//         .collection('sessions')
//         .doc(sessionId)
//         .collection('iceCandidates')
//         .snapshots()
//         .listen((snapshot) {
//       for (var docChange in snapshot.docChanges) {
//         var data = docChange.doc.data()!;
//         if (data['from'] == 'parent') {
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
//       isSharing = true;
//     });
//   }

//   @override
//   void dispose() {
//     _peerConnection?.close();
//     _screenStream?.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Child Screen Share')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             if (!isSharing)
//               ElevatedButton(
//                 onPressed: startScreenShare,
//                 child: const Text('Start Screen Sharing'),
//               ),
//             if (isSharing && sessionId != null) ...[
//               const SizedBox(height: 20),
//               const Text('Screen sharing started!'),
//               const SizedBox(height: 10),
//               SelectableText(
//                 'Session ID: $sessionId',
//                 style: const TextStyle(fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 10),
//               const Text('Share this session ID with the parent device to view the screen.'),
//             ]
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

import 'controller.dart';
import 'screensharing.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
// Import your ScreenView

class ChildScreen extends StatefulWidget {
  const ChildScreen({super.key});

  @override
  State<ChildScreen> createState() => _ChildScreenState();
}

class _ChildScreenState extends State<ChildScreen> {
  final _localRenderer = RTCVideoRenderer();
  final _signaling = SignalingService();

  @override
  void initState() {
    super.initState();
    _localRenderer.initialize();
  }

  @override
  void dispose() {
    _localRenderer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Child Screen (Sharer)")),
      body: Column(
        children: [
          // Video feed part
         // ScreenView(localRenderer: _localRenderer),

          // Controls part
          Controller(localRenderer: _localRenderer, signaling: _signaling),
        ],
      ),
    );
  }
}

// import 'dart:math';
// import 'package:flutter/material.dart';
// //import 'package:flutter_application_11/siginal.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:screen_share_plugin/screen_share_plugin.dart';

// import 'screensharing.dart';
// class ChildScreen extends StatefulWidget {
//   const ChildScreen({super.key});

//   @override
//   State<ChildScreen> createState() => _ChildScreenState();
// }

// class _ChildScreenState extends State<ChildScreen> {
//   final _localRenderer = RTCVideoRenderer();
//   RTCPeerConnection? _pc;
//   MediaStream? _screenStream;
//   String? _roomId;
//   final _signaling = SignalingService();

//   @override
//   void initState() {
//     super.initState();
//     _localRenderer.initialize();
//   }

//   String _generateRoomId() {
//     final random = Random();
//     return (100000 + random.nextInt(900000)).toString(); // 6-digit code
//   }

//   Future<void> _startShare() async {
//     _roomId = _generateRoomId();

//     // 🔹 Start native screen share
//     await ScreenSharePlugin.startScreenShare();

//     // 🔹 Capture the system screen stream
//     _screenStream = await navigator.mediaDevices.getDisplayMedia({
//       'video': true,
//       'audio': false,
//     });

//     // Create PeerConnection
//     _pc = await createPeerConnection({
//       "iceServers": [
//         {"urls": "stun:stun.l.google.com:19302"}
//       ]
//     });

//     // Add screen tracks
//     _screenStream?.getTracks().forEach((t) {
//       _pc?.addTrack(t, _screenStream!);
//     });

//     // Show local preview
//     _localRenderer.srcObject = _screenStream;

//     // Create signaling room
//     await _signaling.createRoom(_pc!, _roomId!);

//     setState(() {});
//   }

//   Future<void> _stopShare() async {
//     // 🔹 Stop system capture
//     await ScreenSharePlugin.stopScreenShare();

//     await _screenStream?.dispose();
//     await _pc?.close();
//     _localRenderer.srcObject = null;

//     if (_roomId != null) {
//       await _signaling.deleteRoom(_roomId!);
//     }

//     setState(() => _roomId = null);
//   }

//   @override
//   void dispose() {
//     _localRenderer.dispose();
//     _stopShare();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Child Screen (Sharer)")),
//       body: Column(
//         children: [
//           //Expanded(child: RTCVideoView(_localRenderer, mirror: true)),
//           if (_roomId != null)
//             Padding(
//               padding: const EdgeInsets.all(12.0),
//               child: SelectableText(
//                 "Room ID: $_roomId",
//                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//               ),
//             ),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               ElevatedButton(onPressed: _startShare, child: const Text("Start Share")),
//               ElevatedButton(onPressed: _stopShare, child: const Text("Stop Share")),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }