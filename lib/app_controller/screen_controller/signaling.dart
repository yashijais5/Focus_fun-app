
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/services.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

typedef void StreamStateCallback(MediaStream stream);

class Signaling {
  Map<String, dynamic> configuration = {
    'iceServers': [
      {'urls': 'stun:stun1.l.google.com:19302'},
      {'urls': 'stun:stun2.l.google.com:19302'}
    ]
  };

  RTCPeerConnection? peerConnection;
  MediaStream? localStream;
  MediaStream? remoteStream;
  String? roomId;
  StreamStateCallback? onAddRemoteStream;
  static const platform = MethodChannel('com.adsservice.focusfun');

Future<String> createRoom(RTCVideoRenderer remoteRenderer, String roomId) async {
  FirebaseFirestore db = FirebaseFirestore.instance;
  DocumentReference roomRef = db.collection('rooms').doc(roomId);

  print('Create PeerConnection with config: $configuration');
  peerConnection = await createPeerConnection(configuration);
  registerPeerConnectionListeners();

  try {
    // Call native method to start screen capture permission flow
    await platform.invokeMethod('startScreenCapture');

    // After permission granted, capture screen stream
    localStream = await navigator.mediaDevices.getDisplayMedia({'video': true});
    localStream?.getTracks().forEach((track) {
      peerConnection?.addTrack(track, localStream!);
    });
  } catch (e) {
    print('Error capturing screen: $e');
    throw e;
  }

  var callerCandidatesCollection = roomRef.collection('callerCandidates');
  peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
    print('Got candidate: ${candidate.toMap()}');
    callerCandidatesCollection.add(candidate.toMap());
  };

  RTCSessionDescription offer = await peerConnection!.createOffer();
  await peerConnection!.setLocalDescription(offer);
  print('Created offer: $offer');

  await roomRef.set({'offer': offer.toMap()});
  this.roomId = roomId;
  print('Room created with ID: $roomId');

  roomRef.snapshots().listen((snapshot) async {
    var data = snapshot.data() as Map<String, dynamic>?;
    if (data != null && data['answer'] != null) {
      var answer = RTCSessionDescription(data['answer']['sdp'], data['answer']['type']);
      print('Received answer');
      await peerConnection?.setRemoteDescription(answer);
    }
  });

  roomRef.collection('calleeCandidates').snapshots().listen((snapshot) {
    snapshot.docChanges.forEach((change) {
      if (change.type == DocumentChangeType.added) {
        var data = change.doc.data() as Map<String, dynamic>;
        print('Got remote ICE candidate: $data');
        peerConnection?.addCandidate(
          RTCIceCandidate(data['candidate'], data['sdpMid'], data['sdpMLineIndex']),
        );
      }
    });
  });

  return roomId;
}

  Future<void> joinRoom(String roomId, RTCVideoRenderer remoteVideo) async {
  FirebaseFirestore db = FirebaseFirestore.instance;
  DocumentReference roomRef = db.collection('rooms').doc(roomId);
  var roomSnapshot = await roomRef.get();
  print('Got room ${roomSnapshot.exists}');

  if (roomSnapshot.exists) {
    print('Create PeerConnection with configuration: $configuration');
    peerConnection = await createPeerConnection(configuration);

    registerPeerConnectionListeners();

    // NOTE: Remove screen capture for joiner
    // localStream = await navigator.mediaDevices.getDisplayMedia({'video': true});
    // localStream?.getTracks().forEach((track) {
    //   peerConnection?.addTrack(track, localStream!);
    // });

    var calleeCandidatesCollection = roomRef.collection('calleeCandidates');
    peerConnection?.onIceCandidate = (RTCIceCandidate candidate) {
      print('onIceCandidate (callee): ${candidate.toMap()}');
      calleeCandidatesCollection.add(candidate.toMap());
    };

    peerConnection?.onTrack = (RTCTrackEvent event) {
      print('Got remote track: ${event.streams[0]}');
      remoteStream = event.streams[0];
      remoteVideo.srcObject = remoteStream;
    };

    var data = roomSnapshot.data() as Map<String, dynamic>;
    print('Got offer $data');
    var offer = data['offer'];
    await peerConnection?.setRemoteDescription(
      RTCSessionDescription(offer['sdp'], offer['type']),
    );

    var answer = await peerConnection!.createAnswer();
    print('Created Answer $answer');

    await peerConnection!.setLocalDescription(answer);

    Map<String, dynamic> roomWithAnswer = {
      'answer': {'type': answer.type, 'sdp': answer.sdp}
    };
    await roomRef.update(roomWithAnswer);

    roomRef.collection('callerCandidates').snapshots().listen((snapshot) {
      snapshot.docChanges.forEach((document) {
        var data = document.doc.data() as Map<String, dynamic>;
        print('Got new remote ICE candidate (caller): $data');
        peerConnection?.addCandidate(
          RTCIceCandidate(
            data['candidate'],
            data['sdpMid'],
            data['sdpMLineIndex'],
          ),
        );
      });
    });
  } else {
    throw Exception('Room $roomId does not exist');
  }
}

  Future<void> hangUp() async {
    if (localStream != null) {
      localStream!.getTracks().forEach((track) => track.stop());
      localStream!.dispose();
    }
    if (remoteStream != null) {
      remoteStream!.getTracks().forEach((track) => track.stop());
      remoteStream!.dispose();
    }
    if (peerConnection != null) {
      await peerConnection!.close();
    }
    if (roomId != null) {
      var db = FirebaseFirestore.instance;
      var roomRef = db.collection('rooms').doc(roomId);
      var calleeCandidates = await roomRef.collection('calleeCandidates').get();
      calleeCandidates.docs.forEach((document) => document.reference.delete());
      var callerCandidates = await roomRef.collection('callerCandidates').get();
      callerCandidates.docs.forEach((document) => document.reference.delete());
      await roomRef.delete();
    }
  }

  void registerPeerConnectionListeners() {
    peerConnection?.onIceGatheringState = (RTCIceGatheringState state) {
      print('ICE gathering state changed: $state');
    };
    peerConnection?.onConnectionState = (RTCPeerConnectionState state) {
      print('Connection state change: $state');
    };
    peerConnection?.onSignalingState = (RTCSignalingState state) {
      print('Signaling state change: $state');
    };
    peerConnection?.onAddStream = (MediaStream stream) {
      print("Add remote stream");
      onAddRemoteStream?.call(stream);
      remoteStream = stream;
    };
  }
}