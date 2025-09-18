import 'dart:math';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ParentManualScreen extends StatefulWidget {
  const ParentManualScreen({super.key});

  @override
  State<ParentManualScreen> createState() => _ParentManualScreenState();
}

class _ParentManualScreenState extends State<ParentManualScreen> {
  final _dbRef = FirebaseDatabase.instance.ref("routines");
  String? _pairCode;
  Map<String, dynamic> routineData = {};

  // 🔹 Replace with your Firebase project server key
  static const String serverKey = "973359976928";

  @override
  void initState() {
    super.initState();
    _pairCode = _generate6DigitCode();
    _listenRoutine();
  }

  String _generate6DigitCode() {
    final random = Random();
    return (100000 + random.nextInt(900000)).toString();
  }

  void _listenRoutine() {
    _dbRef.child(_pairCode!).onValue.listen((event) {
      final data = event.snapshot.value as Map?;
      if (data != null) {
        setState(() {
          routineData = Map<String, dynamic>.from(data);
        });
      } else {
        setState(() {
          routineData = {};
        });
      }
    });
  }

  Future<void> _pickTime(Function(TimeOfDay) onPicked) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) onPicked(picked);
  }

  void _saveRoutine(String type, TimeOfDay start, TimeOfDay end) async {
    await _dbRef.child(_pairCode!).child(type).set({
      "start": start.format(context),
      "end": end.format(context),
    });

    // 🔹 Get child FCM token and send push
    final tokenSnap = await FirebaseDatabase.instance.ref("device_tokens/$_pairCode").get();
    if (tokenSnap.exists) {
      final token = tokenSnap.value.toString();
      await _sendPushMessage(token, "Routine Updated",
          "$type → ${start.format(context)} - ${end.format(context)}");
    }
  }

  Future<void> _sendPushMessage(String token, String title, String body) async {
    final response = await http.post(
      Uri.parse("https://fcm.googleapis.com/fcm/send"),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'key=$serverKey',
      },
      body: jsonEncode({
        "to": token,
        "notification": {"title": title, "body": body},
      }),
    );
    print("FCM response: ${response.body}");
  }

  void _deleteRoutine(String type) async {
    await _dbRef.child(_pairCode!).child(type).remove();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Parent Set Routine")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              "Share this Code with Child:\n$_pairCode",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const Divider(),
            Expanded(
              child: ListView(
                children: [
                  _buildRoutineEditor("study"),
                  _buildRoutineEditor("break"),
                  _buildRoutineEditor("sleep"),
                  const SizedBox(height: 20),
                  const Text(
                    "Current Routine",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  ...routineData.entries.map((entry) {
                    return ListTile(
                      title: Text(entry.key.toUpperCase()),
                      subtitle: Text(
                          "${entry.value["start"]} - ${entry.value["end"]}"),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteRoutine(entry.key),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoutineEditor(String type) {
    TimeOfDay? startTime;
    TimeOfDay? endTime;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(type.toUpperCase(),
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                    onPressed: () async {
                      await _pickTime((t) => startTime = t);
                      if (startTime != null && endTime != null) {
                        _saveRoutine(type, startTime!, endTime!);
                      }
                    },
                    child: const Text("Set Start")),
                TextButton(
                    onPressed: () async {
                      await _pickTime((t) => endTime = t);
                      if (startTime != null && endTime != null) {
                        _saveRoutine(type, startTime!, endTime!);
                      }
                    },
                    child: const Text("Set End")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}