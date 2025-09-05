import 'dart:async';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:firebase_database/firebase_database.dart';

class SignalingService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref();

  Future<void> createRoom(RTCPeerConnection pc, String roomId) async {
    // Save offer
    var offer = await pc.createOffer();
    await pc.setLocalDescription(offer);
    await _db.child("rooms/$roomId").set({"offer": offer.toMap()});

    // Push ICE candidates
    pc.onIceCandidate = (candidate) {
      if (candidate.candidate != null) {
        _db.child("rooms/$roomId/callerCandidates").push().set(candidate.toMap());
      }
    };

    // Listen for answer
    _db.child("rooms/$roomId/answer").onValue.listen((event) async {
      if (event.snapshot.value != null) {
        var data = Map<String, dynamic>.from(event.snapshot.value as Map);
        var answer = RTCSessionDescription(data["sdp"], data["type"]);
        await pc.setRemoteDescription(answer);
      }
    });

    // Listen for remote ICE candidates
    _db.child("rooms/$roomId/receiverCandidates").onChildAdded.listen((event) {
      var data = Map<String, dynamic>.from(event.snapshot.value as Map);
      pc.addCandidate(RTCIceCandidate(
        data["candidate"],
        data["sdpMid"],
        data["sdpMLineIndex"],
      ));
    });
  }

  Future<void> joinRoom(RTCPeerConnection pc, String roomId) async {
    // Push ICE candidates
    pc.onIceCandidate = (candidate) {
      if (candidate.candidate != null) {
        _db.child("rooms/$roomId/receiverCandidates").push().set(candidate.toMap());
      }
    };

    // Get offer
    var snapshot = await _db.child("rooms/$roomId/offer").get();
    if (!snapshot.exists) throw Exception("Room not found");
    var data = Map<String, dynamic>.from(snapshot.value as Map);
    var offer = RTCSessionDescription(data["sdp"], data["type"]);
    await pc.setRemoteDescription(offer);

    // Create answer
    var answer = await pc.createAnswer();
    await pc.setLocalDescription(answer);

    // Save answer
    await _db.child("rooms/$roomId/answer").set(answer.toMap());

    // Listen for caller ICE
    _db.child("rooms/$roomId/callerCandidates").onChildAdded.listen((event) {
      var data = Map<String, dynamic>.from(event.snapshot.value as Map);
      pc.addCandidate(RTCIceCandidate(
        data["candidate"],
        data["sdpMid"],
        data["sdpMLineIndex"],
      ));
    });
  }

  Future<void> deleteRoom(String roomId) async {
    await _db.child("rooms/$roomId").remove();
  }
}