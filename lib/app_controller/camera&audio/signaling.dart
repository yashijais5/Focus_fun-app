import 'package:firebase_database/firebase_database.dart';

class SignalingService {
  final DatabaseReference _db = FirebaseDatabase.instance.ref();

  DatabaseReference roomRef(String roomId) => _db.child('rooms/$roomId');

  // ---- Clear methods ----

  /// Clears everything except control/camera
  Future<void> clearRoom(String roomId) async {
    final r = roomRef(roomId);
    await r.child('offer').remove();
    await r.child('answer').remove();
    await r.child('callerCandidates').remove();
    await r.child('answerCandidates').remove();
    // keep control/camera so parent can set it anytime
  }

  /// Clears only the answer (for re-offer scenarios)
  Future<void> clearAnswer(String roomId) async {
    await roomRef(roomId).child('answer').remove();
  }

  /// Clears all ICE candidates (both caller + answer)
  Future<void> clearCandidates(String roomId) async {
    await roomRef(roomId).child('callerCandidates').remove();
    await roomRef(roomId).child('answerCandidates').remove();
  }

  // ---- Offer/Answer ----

    /// Completely deletes the entire room (used on parent disconnect)
  Future<void> deleteRoom(String roomId) async {
    await roomRef(roomId).remove();
  }

  Future<void> setOffer(String roomId, Map<String, dynamic> offer) async {
    await roomRef(roomId).child('offer').set(offer);
  }

  Future<DataSnapshot> getOfferOnce(String roomId) async {
    return await roomRef(roomId).child('offer').get();
  }

  Stream<DatabaseEvent> onAnswer(String roomId) {
    return roomRef(roomId).child('answer').onValue;
  }

  Future<void> setAnswer(String roomId, Map<String, dynamic> answer) async {
    await roomRef(roomId).child('answer').set(answer);
  }

  // ---- ICE Candidates ----

  Future<void> pushCallerCandidate(String roomId, Map<String, dynamic> cand) async {
    await roomRef(roomId).child('callerCandidates').push().set(cand);
  }

  Future<void> pushAnswerCandidate(String roomId, Map<String, dynamic> cand) async {
    await roomRef(roomId).child('answerCandidates').push().set(cand);
  }

  Stream<DatabaseEvent> onAnswerCandidates(String roomId) {
    return roomRef(roomId).child('answerCandidates').onChildAdded;
  }

  Stream<DatabaseEvent> onCallerCandidates(String roomId) {
    return roomRef(roomId).child('callerCandidates').onChildAdded;
  }

  // ---- Control (e.g. Camera Switch) ----

  Future<void> setCameraCommand(String roomId, String which) async {
    await roomRef(roomId).child('control/camera').set(which);
  }

  Stream<DatabaseEvent> onCameraSwitch(String roomId) {
    return roomRef(roomId).child('control/camera').onValue;
  }
}