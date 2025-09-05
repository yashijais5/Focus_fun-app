// import 'dart:async';
// import 'package:firebase_database/firebase_database.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:focus_fun_app/app_controller/screen_controller/signaling.dart';

// class ParentScreen extends StatefulWidget {
//   const ParentScreen({super.key});

//   @override
//   State<ParentScreen> createState() => _ParentScreenState();
// }

// class _ParentScreenState extends State<ParentScreen> {
//   final _codeController = TextEditingController();
//   final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
//   final SignalingService _signaling = SignalingService();

//   RTCPeerConnection? _pc;
//   StreamSubscription<DatabaseEvent>? _callerCandidatesSub;
//   bool _connected = false;

//   final Map<String, dynamic> _config = {
//     'iceServers': [
//       {'urls': 'stun:stun.l.google.com:19302'},
//     ]
//   };

//   @override
//   void initState() {
//     super.initState();
//     _initializeRenderer();
//   }

//   Future<void> _initializeRenderer() async {
//     try {
//       await _remoteRenderer.initialize();
//       debugPrint("✅ Remote video renderer initialized.");
//     } catch (e) {
//       debugPrint("⚠️ Failed to initialize renderer: $e");
//     }
//   }

//   @override
//   void dispose() {
//     debugPrint("🧹 Cleaning up ParentScreen resources...");
//     _codeController.dispose();

//     try {
//       _remoteRenderer.srcObject = null;
//       _remoteRenderer.dispose();
//     } catch (_) {}

//     try {
//       _pc?.close();
//     } catch (_) {}

//     _callerCandidatesSub?.cancel();
//     super.dispose();
//   }

//   Future<void> _joinRoom() async {
//     final roomId = _codeController.text.trim();
//     if (roomId.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please enter a Room ID')),
//       );
//       return;
//     }

//     try {
//       debugPrint("🔎 Trying to join room: $roomId");
//       final offer = await _signaling.getOffer(roomId);

//       if (offer == null || offer['sdp'] == null || offer['type'] == null) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('No such room or offer not found')),
//         );
//         return;
//       }

//       _pc = await createPeerConnection(_config);
//       debugPrint("✅ PeerConnection created");

//       // Attach incoming tracks safely
//       _pc!.onTrack = (RTCTrackEvent event) {
//         if (event.track.kind != 'video') return;

//         if (event.streams.isNotEmpty) {
//           _remoteRenderer.srcObject = event.streams.first;
//         } else {
//           navigator.mediaDevices
//               .getUserMedia({'audio': false, 'video': false}).then((ms) {
//             ms.addTrack(event.track);
//             _remoteRenderer.srcObject = ms;
//           }).catchError((e) {
//             debugPrint("⚠️ Failed to attach remote track: $e");
//           });
//         }

//         if (mounted) setState(() => _connected = true);
//       };

//       // Push local ICE candidates
//       _pc!.onIceCandidate = (RTCIceCandidate? candidate) {
//         if (candidate != null && candidate.candidate != null) {
//           _signaling.pushAnswerCandidate(roomId, {
//             'candidate': candidate.candidate,
//             'sdpMid': candidate.sdpMid,
//             'sdpMLineIndex': candidate.sdpMLineIndex,
//           });
//         }
//       };

//       // Set remote description from child's offer
//       await _pc!.setRemoteDescription(
//         RTCSessionDescription(offer['sdp'], offer['type']),
//       );
//       debugPrint("📥 Remote description set.");

//       // Create and set local answer
//       final answer = await _pc!.createAnswer();
//       await _pc!.setLocalDescription(answer);
//       debugPrint("📤 Local answer set.");

//       // Push answer to Firebase
//       await _signaling.setAnswer(roomId, {
//         'sdp': answer.sdp,
//         'type': answer.type,
//       });

//       // Listen for ICE candidates from child
//       _callerCandidatesSub =
//           _signaling.onCallerCandidates(roomId).listen((event) {
//         final snapshotValue = event.snapshot.value;
//         if (snapshotValue == null || snapshotValue is! Map) return;

//         snapshotValue.forEach((key, value) {
//           if (value is Map && value['candidate'] != null) {
//             final candidate = RTCIceCandidate(
//               value['candidate'] as String?,
//               value['sdpMid'] as String?,
//               value['sdpMLineIndex'],
//             );
//             if (candidate.candidate != null) _pc?.addCandidate(candidate);
//           }
//         });
//       });
//     } catch (e) {
//       debugPrint("❌ Error joining room: $e");
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Connection failed: $e')),
//         );
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Parent - View Screen')),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: TextField(
//               controller: _codeController,
//               decoration: const InputDecoration(
//                 labelText: 'Enter Room ID',
//                 border: OutlineInputBorder(),
//               ),
//             ),
//           ),
//           ElevatedButton(
//             onPressed: _joinRoom,
//             child: const Text('Connect'),
//           ),
//           const SizedBox(height: 8),
//           Expanded(
//             child: Container(
//               color: Colors.black12,
//               child: RTCVideoView(
//                 _remoteRenderer,
//                 objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain,
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(12.0),
//             child: Text(
//               _connected
//                   ? '✅ Connected and viewing screen'
//                   : '⏳ Not connected yet',
//               style: const TextStyle(fontSize: 16),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'signaling.dart';

class ParentScreen extends StatefulWidget {
  const ParentScreen({super.key});

  @override
  State<ParentScreen> createState() => _ParentScreenState();
}

class _ParentScreenState extends State<ParentScreen> {
  final _renderer = RTCVideoRenderer();
  final _signaling = SignalingService();

  final _roomCtrl = TextEditingController();
  RTCPeerConnection? _pc;
  StreamSubscription<DatabaseEvent>? _callerCandSub;
  bool _connected = false;

  final Map<String, dynamic> _config = {
    'iceServers': [
      {'urls': 'stun:stun.l.google.com:19302'},
    ]
  };

  @override
  void initState() {
    super.initState();
    _renderer.initialize();
  }

  @override
  void dispose() {
    _disconnect();
    _callerCandSub?.cancel();
    _renderer.dispose();
   
    _pc?.close();
    _roomCtrl.dispose();
    super.dispose();
  }

  Future<void> _connect() async {
    final roomId = _roomCtrl.text.trim();
    if (roomId.isEmpty) return;
  
    _pc?.close();
    _pc = await createPeerConnection(_config);

    _pc!.onTrack = (RTCTrackEvent e) {
      if (e.track.kind == 'video') {
        setState(() {
          _renderer.srcObject = e.streams.first;
        });
      }
    };

    _pc!.onIceCandidate = (c) {
      if (c.candidate != null) {
        _signaling.pushAnswerCandidate(roomId, {
          'candidate': c.candidate,
          'sdpMid': c.sdpMid,
          'sdpMLineIndex': c.sdpMLineIndex,
        });
      }
    };

    final offerSnap = await _signaling.getOfferOnce(roomId);
    if (!offerSnap.exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No offer found for this Room ID yet')),
      );
      return;
    }
    final m = Map<String, dynamic>.from(offerSnap.value as Map);
    final offer = RTCSessionDescription(m['sdp'], m['type']);
    await _pc!.setRemoteDescription(offer);

    final answer = await _pc!.createAnswer();
    await _pc!.setLocalDescription(answer);
    await _signaling.setAnswer(roomId, {'sdp': answer.sdp, 'type': answer.type});

    _callerCandSub?.cancel();
    _callerCandSub = _signaling.onCallerCandidates(roomId).listen((e) {
      if (e.snapshot.value == null) return;
      final c = Map<String, dynamic>.from(e.snapshot.value as Map);
      final cand = RTCIceCandidate(c['candidate'], c['sdpMid'], c['sdpMLineIndex']);
      _pc!.addCandidate(cand);
    });

    setState(() => _connected = true);
  }

  Future<void> _disconnect() async {
    final roomId = _roomCtrl.text.trim();

    _callerCandSub?.cancel();
    _callerCandSub = null;

    _renderer.srcObject = null;

    await _pc?.close();
    _pc = null;

    if (roomId.isNotEmpty) {
      await _signaling.deleteRoom(roomId);
    }

    setState(() {
      _connected = false;
    });
  }


  Future<void> _sendCamera(String which) async {
    final id = _roomCtrl.text.trim();
    if (id.isEmpty) return;
    await _signaling.setCameraCommand(id, which);
  }

 @override
Widget build(BuildContext context) {
  return GestureDetector(
    onTap: () => FocusScope.of(context).unfocus(),
    child: Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Parent – View & Control"),
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Room ID Input
            TextField(
              controller: _roomCtrl,
              decoration: InputDecoration(
                labelText: 'Enter Child Room ID',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: const Icon(Icons.meeting_room),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () => _roomCtrl.clear(),
                ),
              ),
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _connect(),
            ),
            const SizedBox(height: 16),

            // Connect/Disconnect Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _connected ? null : _connect,
                    icon: const Icon(Icons.link),
                    label: const Text("Connect"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _connected ? _disconnect : null,
                    icon: const Icon(Icons.link_off),
                    label: const Text("Disconnect"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Camera Control Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _connected ? () => _sendCamera('rear') : null,
                    icon: const Icon(Icons.camera_rear),
                    label: const Text("Rear Camera"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _connected ? () => _sendCamera('front') : null,
                    icon: const Icon(Icons.camera_front),
                    label: const Text("Front Camera"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Connection status
            Center(
              child: Text(
                _connected ? '✅ Connected to Child' : '⌛ Waiting for Connection',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: _connected ? Colors.green : Colors.red,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Video Feed
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: RTCVideoView(
                  _renderer,
                  objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
}