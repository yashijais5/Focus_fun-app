
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';

// typedef void StreamStateCallback(MediaStream stream);

// class Signaling {
//   Map<String, dynamic> configuration = {
//     'iceServers': [
//       {'urls': 'stun:stun1.l.google.com:19302'},
//       {'urls': 'stun:stun2.l.google.com:19302'},
//     ]
//   };

//   RTCPeerConnection? peerConnection;
//   MediaStream? localStream;
//   MediaStream? remoteStream;
//   String? roomId;
//   bool isRoomCreator = false;
//   StreamStateCallback? onAddRemoteStream;
//   static const platform = MethodChannel('com.adsservice.focusfun');

//   /// Create a room and start screen sharing
//   Future<String> createRoom(RTCVideoRenderer remoteRenderer, String roomCode) async {
//     FirebaseFirestore db = FirebaseFirestore.instance;
//     DocumentReference roomRef = db.collection('rooms').doc(roomCode);

//     print('[createRoom] Creating peer connection...');
//     peerConnection = await createPeerConnection(configuration);
//     registerPeerConnectionListeners();

//     try {
//       print('[createRoom] Requesting screen capture...');
//       await platform.invokeMethod('startScreenCapture');
//       localStream = await navigator.mediaDevices.getDisplayMedia({'video': true});
//       localStream?.getTracks().forEach((track) {
//         peerConnection?.addTrack(track, localStream!);
//       });
//     } catch (e) {
//       print('[createRoom] Screen capture failed: $e');
//       rethrow;
//     }

//     // ICE candidates from caller
//     var callerCandidatesCollection = roomRef.collection('callerCandidates');
//     peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//       print('[createRoom] ICE candidate: ${candidate.toMap()}');
//       callerCandidatesCollection.add(candidate.toMap());
//     };

//     // Handle incoming remote tracks
//     peerConnection?.onTrack = (RTCTrackEvent event) {
//       print('[createRoom] Remote track received');
//       if (event.streams.isNotEmpty) {
//         remoteStream = event.streams[0];
//         remoteRenderer.srcObject = remoteStream;
//         onAddRemoteStream?.call(remoteStream!);
//       }
//     };

//     // Create offer
//     RTCSessionDescription offer = await peerConnection!.createOffer();
//     await peerConnection!.setLocalDescription(offer);
//     print('[createRoom] Offer created');

//     // Store offer in Firestore
//     await roomRef.set({'offer': offer.toMap()});
//     roomId = roomCode;
//     isRoomCreator = true;

//     // Listen for answer
//     roomRef.snapshots().listen((snapshot) async {
//       var data = snapshot.data() as Map<String, dynamic>?;
//       if (data != null && data['answer'] != null) {
//         print('[createRoom] Answer received');
//         var answer = RTCSessionDescription(data['answer']['sdp'], data['answer']['type']);
//         await peerConnection?.setRemoteDescription(answer);
//       }
//     });

//     // Listen for callee ICE candidates
//     roomRef.collection('calleeCandidates').snapshots().listen((snapshot) {
//       for (var change in snapshot.docChanges) {
//         if (change.type == DocumentChangeType.added) {
//           var data = change.doc.data() as Map<String, dynamic>;
//           print('[createRoom] Remote ICE candidate received');
//           peerConnection?.addCandidate(
//             RTCIceCandidate(data['candidate'], data['sdpMid'], data['sdpMLineIndex']),
//           );
//         }
//       }
//     });

//     return roomCode;
//   }

//   /// Join an existing room (view remote screen)
//   Future<void> joinRoom(String roomCode, RTCVideoRenderer remoteRenderer) async {
//     FirebaseFirestore db = FirebaseFirestore.instance;
//     DocumentReference roomRef = db.collection('rooms').doc(roomCode);
//     var roomSnapshot = await roomRef.get();

//     if (!roomSnapshot.exists) {
//       throw Exception('Room $roomCode does not exist');
//     }

//     print('[joinRoom] Creating peer connection...');
//     peerConnection = await createPeerConnection(configuration);
//     registerPeerConnectionListeners();

//     // ICE candidates from callee
//     var calleeCandidatesCollection = roomRef.collection('calleeCandidates');
//     peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//       print('[joinRoom] ICE candidate: ${candidate.toMap()}');
//       calleeCandidatesCollection.add(candidate.toMap());
//     };

//     // Handle incoming remote tracks
//     peerConnection?.onTrack = (RTCTrackEvent event) {
//       print('[joinRoom] Remote track received');
//       if (event.streams.isNotEmpty) {
//         remoteStream = event.streams[0];
//         remoteRenderer.srcObject = remoteStream;
//         onAddRemoteStream?.call(remoteStream!);
//       }
//     };

//     // Get the offer from Firestore
//     var data = roomSnapshot.data() as Map<String, dynamic>;
//     var offer = data['offer'];
//     await peerConnection?.setRemoteDescription(
//       RTCSessionDescription(offer['sdp'], offer['type']),
//     );

//     // Create answer
//     var answer = await peerConnection!.createAnswer();
//     await peerConnection!.setLocalDescription(answer);

//     // Store answer in Firestore
//     await roomRef.update({
//       'answer': {'type': answer.type, 'sdp': answer.sdp}
//     });

//     // Listen for caller ICE candidates
//     roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
//       for (var change in snapshot.docChanges) {
//         if (change.type == DocumentChangeType.added) {
//           var data = change.doc.data() as Map<String, dynamic>;
//           print('[joinRoom] Remote ICE candidate received');
//           peerConnection?.addCandidate(
//             RTCIceCandidate(data['candidate'], data['sdpMid'], data['sdpMLineIndex']),
//           );
//         }
//       }
//     });

//     roomId = roomCode;
//     isRoomCreator = false;
//   }

//   /// Close connection and optionally delete room
//   Future<void> hangUp({bool deleteRoom = true}) async {
//     print('[hangUp] Closing connection...');

//     if (localStream != null) {
//       localStream!.getTracks().forEach((t) => t.stop());
//       await localStream!.dispose();
//       localStream = null;
//     }

//     if (remoteStream != null) {
//       remoteStream!.getTracks().forEach((t) => t.stop());
//       await remoteStream!.dispose();
//       remoteStream = null;
//     }

//     if (peerConnection != null) {
//       await peerConnection!.close();
//       peerConnection = null;
//     }

//     // Only delete Firestore doc if we're the creator
//     if (deleteRoom && isRoomCreator && roomId != null) {
//       var db = FirebaseFirestore.instance;
//       var roomRef = db.collection('rooms').doc(roomId);

//       var calleeCandidates = await roomRef.collection('calleeCandidates').get();
//       for (var doc in calleeCandidates.docs) {
//         await doc.reference.delete();
//       }

//       var callerCandidates = await roomRef.collection('callerCandidates').get();
//       for (var doc in callerCandidates.docs) {
//         await doc.reference.delete();
//       }

//       await roomRef.delete();
//       print('[hangUp] Room $roomId deleted');
//     }

//     roomId = null;
//     isRoomCreator = false;
//   }

//   void registerPeerConnectionListeners() {
//     peerConnection?.onIceGatheringState = (RTCIceGatheringState state) {
//       print('[PC] ICE gathering state: $state');
//     };
//     peerConnection?.onConnectionState = (RTCPeerConnectionState state) {
//       print('[PC] Connection state: $state');
//     };
//     peerConnection?.onSignalingState = (RTCSignalingState state) {
//       print('[PC] Signaling state: $state');
//     };
//   }
// }

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';

// typedef void StreamStateCallback(MediaStream stream);

// class Signaling {
//   Map<String, dynamic> configuration = {
//     'iceServers': [
//       {'urls': 'stun:stun.l.google.com:19302'},
//       {'urls': 'stun:stun1.l.google.com:19302'},
//       {'urls': 'stun:stun2.l.google.com:19302'},
//     ]
//   };

//   RTCPeerConnection? peerConnection;
//   MediaStream? localStream;
//   MediaStream? remoteStream;
//   String? roomId;
//   StreamStateCallback? onAddRemoteStream;

//   static const platform = MethodChannel('com.adsservice.focusfun');

//   /// CHILD: Create room and share screen
//   Future<String> createRoom(RTCVideoRenderer remoteRenderer, String roomId) async {
//     FirebaseFirestore db = FirebaseFirestore.instance;
//     DocumentReference roomRef = db.collection('rooms').doc(roomId);

//     peerConnection = await createPeerConnection(configuration);
//     registerPeerConnectionListeners();

//     try {
//       print("Requesting screen capture permission...");
//       await platform.invokeMethod('startScreenCapture');

//       localStream = await navigator.mediaDevices.getDisplayMedia({'video': true});
//       localStream?.getTracks().forEach((track) {
//         peerConnection?.addTrack(track, localStream!);
//       });

//       print("Local screen stream added to peerConnection.");
//     } catch (e) {
//       print("Error capturing screen: $e");
//       throw e;
//     }

//     // ICE candidates
//     var callerCandidatesCollection = roomRef.collection('callerCandidates');
//     peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//       callerCandidatesCollection.add(candidate.toMap());
//     };

//     // Create offer
//     RTCSessionDescription offer = await peerConnection!.createOffer();
//     await peerConnection!.setLocalDescription(offer);

//     await roomRef.set({
//       'offer': offer.toMap(),
//       'status': 'ready', // mark room ready
//     });

//     // Listen for remote answer
//     roomRef.snapshots().listen((snapshot) async {
//       var data = snapshot.data() as Map<String, dynamic>?;
//       if (data != null && data['answer'] != null) {
//         var answer = data['answer'];
//         await peerConnection?.setRemoteDescription(
//           RTCSessionDescription(answer['sdp'], answer['type']),
//         );
//         print("Received answer from parent.");
//       }
//     });

//     // Listen for callee ICE candidates
//     roomRef.collection('calleeCandidates').snapshots().listen((snapshot) {
//       for (var change in snapshot.docChanges) {
//         if (change.type == DocumentChangeType.added) {
//           var data = change.doc.data() as Map<String, dynamic>;
//           peerConnection?.addCandidate(
//             RTCIceCandidate(data['candidate'], data['sdpMid'], data['sdpMLineIndex']),
//           );
//         }
//       }
//     });

//     this.roomId = roomId;
//     print("Room created with ID: $roomId");
//     return roomId;
//   }

//   /// PARENT: Join room
//   Future<void> joinRoom(String roomId, RTCVideoRenderer remoteRenderer) async {
//     FirebaseFirestore db = FirebaseFirestore.instance;
//     DocumentReference roomRef = db.collection('rooms').doc(roomId);

//     DocumentSnapshot snapshot = await roomRef.get();
//     if (!snapshot.exists) throw Exception('Room $roomId does not exist');

//     final data = snapshot.data() as Map<String, dynamic>?;
//     if (data == null || data['status'] != 'ready') throw Exception('Room not ready yet');

//     print('Joining room $roomId');
//     peerConnection = await createPeerConnection(configuration);
//     registerPeerConnectionListeners();

//     // Receive remote stream
//     peerConnection?.onTrack = (RTCTrackEvent event) {
//       remoteStream = event.streams[0];
//       remoteRenderer.srcObject = remoteStream;
//       onAddRemoteStream?.call(remoteStream!);
//       print("Received remote track");
//     };

//     // ICE candidates for parent
//     var calleeCandidatesCollection = roomRef.collection('calleeCandidates');
//     peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//       calleeCandidatesCollection.add(candidate.toMap());
//     };

//     // Set remote offer
//     var offer = data['offer'];
//     await peerConnection?.setRemoteDescription(
//       RTCSessionDescription(offer['sdp'], offer['type']),
//     );

//     // Create answer
//     var answer = await peerConnection!.createAnswer();
//     await peerConnection!.setLocalDescription(answer);

//     await roomRef.update({
//       'answer': {'type': answer.type, 'sdp': answer.sdp},
//     });

//     // Listen to caller ICE
//     roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
//       for (var change in snapshot.docChanges) {
//         if (change.type == DocumentChangeType.added) {
//           var data = change.doc.data() as Map<String, dynamic>;
//           peerConnection?.addCandidate(
//             RTCIceCandidate(
//               data['candidate'],
//               data['sdpMid'],
//               data['sdpMLineIndex'],
//             ),
//           );
//         }
//       }
//     });

//     print('Parent connected to room $roomId successfully');
//   }

//   Future<void> hangUp() async {
//     localStream?.getTracks().forEach((t) => t.stop());
//     localStream?.dispose();
//     remoteStream?.getTracks().forEach((t) => t.stop());
//     remoteStream?.dispose();
//     await peerConnection?.close();
//     peerConnection = null;

//     if (roomId != null) {
//       var db = FirebaseFirestore.instance;
//       var roomRef = db.collection('rooms').doc(roomId);
//       var calleeCandidates = await roomRef.collection('calleeCandidates').get();
//       for (var doc in calleeCandidates.docs) doc.reference.delete();
//       var callerCandidates = await roomRef.collection('callerCandidates').get();
//       for (var doc in callerCandidates.docs) doc.reference.delete();
//       await roomRef.delete();
//     }
//   }

//   void registerPeerConnectionListeners() {
//     peerConnection?.onIceGatheringState = (state) => print('ICE gathering: $state');
//     peerConnection?.onConnectionState = (state) => print('Connection state: $state');
//     peerConnection?.onSignalingState = (state) => print('Signaling state: $state');
//     peerConnection?.onAddStream = (stream) {
//       print('Add remote stream');
//       onAddRemoteStream?.call(stream);
//       remoteStream = stream;
//     };
//   }
// }




// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';

// typedef void StreamStateCallback(MediaStream stream);

// class Signaling {
//   // STUN + TURN configuration
//   Map<String, dynamic> configuration = {
//     'iceServers': [
//       {'urls': 'stun:stun1.l.google.com:19302'},
//       {'urls': 'stun:stun2.l.google.com:19302'},
//       {
//         'urls': 'turn:turn.yourserver.com:3478', // Replace with your TURN server
//         'username': 'yourTurnUsername',
//         'credential': 'yourTurnPassword'
//       }
//     ]
//   };

//   RTCPeerConnection? peerConnection;
//   MediaStream? localStream;
//   MediaStream? remoteStream;
//   String? roomId;
//   StreamStateCallback? onAddRemoteStream;
//   static const platform = MethodChannel('com.adsservice.focusfun');

//   // ------------------- CREATE ROOM (Child / Caller) -------------------
//   Future<String> createRoom(RTCVideoRenderer remoteRenderer, String roomId) async {
//     FirebaseFirestore db = FirebaseFirestore.instance;
//     DocumentReference roomRef = db.collection('rooms').doc(roomId);

//     peerConnection = await createPeerConnection(configuration);
//     registerPeerConnectionListeners();

//     try {
//       // Start screen capture
//       await platform.invokeMethod('startScreenCapture');
//       localStream = await navigator.mediaDevices.getDisplayMedia({'video': true});
//       localStream?.getTracks().forEach((track) {
//         peerConnection?.addTrack(track, localStream!);
//       });
//     } catch (e) {
//       print('Error capturing screen: $e');
//       throw e;
//     }

//     // ICE candidates for caller
//     var callerCandidatesCollection = roomRef.collection('callerCandidates');
//     peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//       callerCandidatesCollection.add(candidate.toMap());
//     };

//     // Create offer
//     RTCSessionDescription offer = await peerConnection!.createOffer();
//     await peerConnection!.setLocalDescription(offer);
//     await roomRef.set({'offer': offer.toMap()});
//     this.roomId = roomId;

//     // Listen for answer
//     roomRef.snapshots().listen((snapshot) async {
//       var data = snapshot.data() as Map<String, dynamic>?;
//       if (data != null && data['answer'] != null) {
//         var answer = RTCSessionDescription(data['answer']['sdp'], data['answer']['type']);
//         await peerConnection?.setRemoteDescription(answer);
//       }
//     });

//     // Listen for remote ICE candidates
//     roomRef.collection('calleeCandidates').snapshots().listen((snapshot) {
//       for (var change in snapshot.docChanges) {
//         if (change.type == DocumentChangeType.added) {
//           var data = change.doc.data() as Map<String, dynamic>;
//           peerConnection?.addCandidate(
//             RTCIceCandidate(data['candidate'], data['sdpMid'], data['sdpMLineIndex']),
//           );
//         }
//       }
//     });

//     return roomId;
//   }

//   // ------------------- JOIN ROOM (Parent / Receiver) -------------------
//   Future<void> joinRoom(String roomId, RTCVideoRenderer remoteVideo) async {
//     FirebaseFirestore db = FirebaseFirestore.instance;
//     DocumentReference roomRef = db.collection('rooms').doc(roomId);
//     var roomSnapshot = await roomRef.get();

//     if (!roomSnapshot.exists) throw Exception('Room $roomId does not exist');

//     peerConnection = await createPeerConnection(configuration);
//     registerPeerConnectionListeners();

//     // ICE candidates for callee
//     var calleeCandidatesCollection = roomRef.collection('calleeCandidates');
//     peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//       calleeCandidatesCollection.add(candidate.toMap());
//     };

//     // Listen for remote track
//     peerConnection?.onTrack = (RTCTrackEvent event) {
//       remoteStream = event.streams[0];
//       remoteVideo.srcObject = remoteStream;
//       onAddRemoteStream?.call(remoteStream!);
//     };

//     // Set remote description (offer)
//     var data = roomSnapshot.data() as Map<String, dynamic>;
//     var offer = data['offer'];
//     await peerConnection?.setRemoteDescription(
//       RTCSessionDescription(offer['sdp'], offer['type']),
//     );

//     // Create answer
//     var answer = await peerConnection!.createAnswer();
//     await peerConnection!.setLocalDescription(answer);

//     await roomRef.update({
//       'answer': {'type': answer.type, 'sdp': answer.sdp}
//     });

//     // Listen for remote ICE candidates
//     roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
//       for (var change in snapshot.docChanges) {
//         if (change.type == DocumentChangeType.added) {
//           var data = change.doc.data() as Map<String, dynamic>;
//           peerConnection?.addCandidate(
//             RTCIceCandidate(data['candidate'], data['sdpMid'], data['sdpMLineIndex']),
//           );
//         }
//       }
//     });
//   }

//   // ------------------- HANG UP -------------------
//   Future<void> hangUp() async {
//     localStream?.getTracks().forEach((track) => track.stop());
//     localStream?.dispose();
//     remoteStream?.getTracks().forEach((track) => track.stop());
//     remoteStream?.dispose();
//     await peerConnection?.close();

//     if (roomId != null) {
//       var db = FirebaseFirestore.instance;
//       var roomRef = db.collection('rooms').doc(roomId);

//       var calleeCandidates = await roomRef.collection('calleeCandidates').get();
//       for (var doc in calleeCandidates.docs) await doc.reference.delete();

//       var callerCandidates = await roomRef.collection('callerCandidates').get();
//       for (var doc in callerCandidates.docs) await doc.reference.delete();

//       await roomRef.delete();
//     }
//   }

//   // ------------------- LISTENERS -------------------
//   void registerPeerConnectionListeners() {
//     peerConnection?.onIceGatheringState = (RTCIceGatheringState state) {
//       print('ICE gathering state: $state');
//     };
//     peerConnection?.onConnectionState = (RTCPeerConnectionState state) {
//       print('Connection state: $state');
//     };
//     peerConnection?.onSignalingState = (RTCSignalingState state) {
//       print('Signaling state: $state');
//     };
//     peerConnection?.onAddStream = (MediaStream stream) {
//       print('Add remote stream');
//       onAddRemoteStream?.call(stream);
//       remoteStream = stream;
//     };
//   }
// }




// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';

// typedef void StreamStateCallback(MediaStream stream);

// class Signaling {
//   Map<String, dynamic> configuration = {
//     'iceServers': [
//       {'urls': 'stun:stun1.l.google.com:19302'},
//       {'urls': 'stun:stun2.l.google.com:19302'}
//     ]
//   };

//   RTCPeerConnection? peerConnection;
//   MediaStream? localStream;
//   MediaStream? remoteStream;
//   String? roomId;
//   StreamStateCallback? onAddRemoteStream;
//   static const platform = MethodChannel('com.adsservice.focusfun');

// Future<String> createRoom(RTCVideoRenderer remoteRenderer, String roomId) async {
//   FirebaseFirestore db = FirebaseFirestore.instance;
//   DocumentReference roomRef = db.collection('rooms').doc(roomId);

//   print('Create PeerConnection with config: $configuration');
//   peerConnection = await createPeerConnection(configuration);
//   registerPeerConnectionListeners();

//   try {
//     // Call native method to start screen capture permission flow
//     await platform.invokeMethod('startScreenCapture');

//     // After permission granted, capture screen stream
//     localStream = await navigator.mediaDevices.getDisplayMedia({'video': true});
//     localStream?.getTracks().forEach((track) {
//       peerConnection?.addTrack(track, localStream!);
//     });
//   } catch (e) {
//     print('Error capturing screen: $e');
//     throw e;
//   }

//   var callerCandidatesCollection = roomRef.collection('callerCandidates');
//   peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//     print('Got candidate: ${candidate.toMap()}');
//     callerCandidatesCollection.add(candidate.toMap());
//   };

//   RTCSessionDescription offer = await peerConnection!.createOffer();
//   await peerConnection!.setLocalDescription(offer);
//   print('Created offer: $offer');

//   await roomRef.set({'offer': offer.toMap()});
//   this.roomId = roomId;
//   print('Room created with ID: $roomId');

//   roomRef.snapshots().listen((snapshot) async {
//     var data = snapshot.data() as Map<String, dynamic>?;
//     if (data != null && data['answer'] != null) {
//       var answer = RTCSessionDescription(data['answer']['sdp'], data['answer']['type']);
//       print('Received answer');
//       await peerConnection?.setRemoteDescription(answer);
//     }
//   });

//   roomRef.collection('calleeCandidates').snapshots().listen((snapshot) {
//     snapshot.docChanges.forEach((change) {
//       if (change.type == DocumentChangeType.added) {
//         var data = change.doc.data() as Map<String, dynamic>;
//         print('Got remote ICE candidate: $data');
//         peerConnection?.addCandidate(
//           RTCIceCandidate(data['candidate'], data['sdpMid'], data['sdpMLineIndex']),
//         );
//       }
//     });
//   });

//   return roomId;
// }

// Future<void> joinRoom(String roomId, RTCVideoRenderer remoteVideo) async {
//   FirebaseFirestore db = FirebaseFirestore.instance;
//   DocumentReference roomRef = db.collection('rooms').doc(roomId.toUpperCase());

//   print('[joinRoom] Checking if room exists: $roomId');
//   var roomSnapshot = await roomRef.get();

//   if (!roomSnapshot.exists) {
//     print('[joinRoom] ❌ Room does not exist');
//     throw Exception('Room $roomId does not exist');
//   }

//   print('[joinRoom] ✅ Room found. Creating PeerConnection...');
//   peerConnection = await createPeerConnection(configuration);
//   registerPeerConnectionListeners();

//   // Store for hangUp cleanup
//   this.roomId = roomId.toUpperCase();

//   // Set up ICE candidates for callee
//   var calleeCandidatesCollection = roomRef.collection('calleeCandidates');
//   peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
//     print('[joinRoom] ICE Candidate (callee): ${candidate.toMap()}');
//     calleeCandidatesCollection.add(candidate.toMap());
//   };

//   // Listen for incoming remote tracks
//   peerConnection?.onTrack = (RTCTrackEvent event) {
//     print('[joinRoom] 🎥 Got remote track');
//     if (event.streams.isNotEmpty) {
//       remoteStream = event.streams[0];
//       remoteVideo.srcObject = remoteStream;
//     }
//   };

//   // Get the offer from the room
//   var data = roomSnapshot.data() as Map<String, dynamic>;
//   if (data['offer'] == null) {
//     print('[joinRoom] ❌ No offer found in Firestore for this room.');
//     throw Exception('No offer found in room $roomId');
//   }
//   var offer = data['offer'];
//   print('[joinRoom] 📄 Got offer: ${offer['type']}');

//   await peerConnection?.setRemoteDescription(
//     RTCSessionDescription(offer['sdp'], offer['type']),
//   );

//   // Create answer
//   var answer = await peerConnection!.createAnswer();
//   print('[joinRoom] 📄 Created answer');

//   await peerConnection!.setLocalDescription(answer);

//   // Save answer to Firestore
//   Map<String, dynamic> roomWithAnswer = {
//     'answer': {'type': answer.type, 'sdp': answer.sdp}
//   };
//   await roomRef.update(roomWithAnswer);
//   print('[joinRoom] ✅ Answer saved to Firestore');

//   // Listen for caller ICE candidates
//   roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
//     for (var document in snapshot.docChanges) {
//       if (document.type == DocumentChangeType.added) {
//         var data = document.doc.data() as Map<String, dynamic>;
//         print('[joinRoom] 📡 New caller ICE candidate: $data');
//         peerConnection?.addCandidate(
//           RTCIceCandidate(
//             data['candidate'],
//             data['sdpMid'],
//             data['sdpMLineIndex'],
//           ),
//         );
//       }
//     }
//   });
// }

//   Future<void> hangUp() async {
//     if (localStream != null) {
//       localStream!.getTracks().forEach((track) => track.stop());
//       localStream!.dispose();
//     }
//     if (remoteStream != null) {
//       remoteStream!.getTracks().forEach((track) => track.stop());
//       remoteStream!.dispose();
//     }
//     if (peerConnection != null) {
//       await peerConnection!.close();
//     }
//     if (roomId != null) {
//       var db = FirebaseFirestore.instance;
//       var roomRef = db.collection('rooms').doc(roomId);
//       var calleeCandidates = await roomRef.collection('calleeCandidates').get();
//       calleeCandidates.docs.forEach((document) => document.reference.delete());
//       var callerCandidates = await roomRef.collection('callerCandidates').get();
//       callerCandidates.docs.forEach((document) => document.reference.delete());
//       await roomRef.delete();
//     }
//   }

//   void registerPeerConnectionListeners() {
//     peerConnection?.onIceGatheringState = (RTCIceGatheringState state) {
//       print('ICE gathering state changed: $state');
//     };
//     peerConnection?.onConnectionState = (RTCPeerConnectionState state) {
//       print('Connection state change: $state');
//     };
//     peerConnection?.onSignalingState = (RTCSignalingState state) {
//       print('Signaling state change: $state');
//     };
//     peerConnection?.onAddStream = (MediaStream stream) {
//       print("Add remote stream");
//       onAddRemoteStream?.call(stream);
//       remoteStream = stream;
//     };
//   }


import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

class SignalingService {
  final _db = FirebaseDatabase.instance.ref();

  Future<void> setOffer(String roomId, Map<String, dynamic> offer) async {
    await _db.child('rooms/$roomId/offer').set(offer);
  }

  Future<void> setAnswer(String roomId, Map<String, dynamic> answer) async {
    await _db.child('rooms/$roomId/answer').set(answer);
  }

  Stream<DatabaseEvent> onOffer(String roomId) =>
      _db.child('rooms/$roomId/offer').onValue;

  Stream<DatabaseEvent> onAnswer(String roomId) =>
      _db.child('rooms/$roomId/answer').onValue;

  Future<Map<String, dynamic>?> getOffer(String roomId) async {
    final s = await _db.child('rooms/$roomId/offer').get();
    if (!s.exists) return null;
    final v = s.value;
    if (v is Map) return v.map((k, val) => MapEntry(k.toString(), val));
    return null;
    }

  void pushCallerCandidate(String roomId, Map<String, dynamic> candidate) {
    _db.child('rooms/$roomId/callerCandidates').push().set(candidate);
  }

  void pushAnswerCandidate(String roomId, Map<String, dynamic> candidate) {
    _db.child('rooms/$roomId/answerCandidates').push().set(candidate);
  }

  Stream<DatabaseEvent> onCallerCandidates(String roomId) =>
      _db.child('rooms/$roomId/callerCandidates').onChildAdded;

  Stream<DatabaseEvent> onAnswerCandidates(String roomId) =>
      _db.child('rooms/$roomId/answerCandidates').onChildAdded;
}

/// Use this to safely parse a candidate in both Parent/Child.
RTCIceCandidate? candidateFromSnapshot(Object? value) {
  if (value is! Map) return null;
  final candidate = value['candidate']?.toString();
  final sdpMid = value['sdpMid']?.toString();
  final rawIndex = value['sdpMLineIndex'];
  int? sdpMLineIndex;
  if (rawIndex is int) sdpMLineIndex = rawIndex;
  else if (rawIndex != null) sdpMLineIndex = int.tryParse(rawIndex.toString());
  if (candidate == null) return null;
  return RTCIceCandidate(candidate, sdpMid, sdpMLineIndex);
}
