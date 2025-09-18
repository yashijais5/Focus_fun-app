import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:awesome_notifications/awesome_notifications.dart';

class ChildRoutineScreen extends StatefulWidget {
  const ChildRoutineScreen({super.key});

  @override
  State<ChildRoutineScreen> createState() => _ChildRoutineScreenState();
}

class _ChildRoutineScreenState extends State<ChildRoutineScreen> {
  final _dbRef = FirebaseDatabase.instance.ref();
  final TextEditingController _codeController = TextEditingController();

  String? _pairCode;
  Timer? _countdownTimer;
  String message = "Enter parent code to connect";

  Map<String, dynamic>? routine;
  String? activeRoutine;
  Duration? remaining;

  @override
  void initState() {
    super.initState();

    // 🔔 Foreground FCM listener
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
          channelKey: 'alert_channel',
          title: message.notification?.title ?? "Routine Alert",
          body: message.notification?.body ?? "",
        ),
      );
    });
  }

  Future<void> _connect() async {
    setState(() => _pairCode = _codeController.text.trim());
    if (_pairCode == null || _pairCode!.isEmpty) return;

    // 🔹 Save FCM token in Firebase
    final token = await FirebaseMessaging.instance.getToken();
    if (token != null) {
      await _dbRef.child("device_tokens/$_pairCode").set(token);
    }

    // 🔹 Listen for routine updates
    _dbRef.child("routines/$_pairCode").onValue.listen((event) {
      final data = event.snapshot.value as Map?;
      if (data == null) return;
      routine = Map<String, dynamic>.from(data);
      _startTracking();
    });

    setState(() => message = "Connected. Waiting for routines...");
  }

  void _startTracking() {
    _countdownTimer?.cancel();

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (t) async {
      if (routine == null) return;

      final now = TimeOfDay.now();
      for (final entry in routine!.entries) {
        final type = entry.key;
        final start = _parseTime(entry.value["start"]);
        final end = _parseTime(entry.value["end"]);

        if (_isBetween(now, start, end)) {
          final rem = _remainingDuration(now, end);

          setState(() {
            activeRoutine = type;
            remaining = rem;
            message = "$type → ${_formatDuration(rem)} left";
          });

          // 🔔 Show/update countdown notification
          await AwesomeNotifications().createNotification(
            content: NotificationContent(
              id: 1, // same ID so it updates
              channelKey: 'alert_channel',
              title: "$type Time",
              body: "⏳ ${_formatDuration(rem)} left",
              notificationLayout: NotificationLayout.Default,
              locked: true,
            ),
          );
          return;
        }
      }

      // If no active routine
      setState(() {
        activeRoutine = null;
        remaining = null;
        message = "No active routine now";
      });

      // 🔔 Cancel notification when no routine is active
      await AwesomeNotifications().cancel(1);
    });
  }

  TimeOfDay _parseTime(String time) {
    final parts = time.split(":");
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  bool _isBetween(TimeOfDay now, TimeOfDay start, TimeOfDay end) {
    final n = now.hour * 60 + now.minute;
    final s = start.hour * 60 + start.minute;
    final e = end.hour * 60 + end.minute;
    if (s <= e) {
      return n >= s && n < e;
    } else {
      return n >= s || n < e;
    }
  }

  Duration _remainingDuration(TimeOfDay now, TimeOfDay end) {
    final n = now.hour * 60 + now.minute;
    final e = end.hour * 60 + end.minute;
    int remaining = e - n;
    if (remaining < 0) remaining += 24 * 60;
    return Duration(minutes: remaining);
  }

  String _formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes % 60;
    final s = d.inSeconds % 60;
    if (h > 0) {
      return "${h}h ${m}m ${s}s";
    } else {
      return "${m}m ${s}s";
    }
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Child Connect")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _codeController,
              decoration: const InputDecoration(labelText: "Enter Parent Code"),
              keyboardType: TextInputType.number,
              maxLength: 6,
            ),
            ElevatedButton(onPressed: _connect, child: const Text("Connect")),
            const SizedBox(height: 20),

            Text(
              message,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            if (routine != null) ...[
              const Text(
                "All Routines",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Expanded(
                child: ListView(
                  children: routine!.entries.map((entry) {
                    final isActive = entry.key == activeRoutine;
                    return Card(
                      color: isActive ? Colors.green.shade100 : null,
                      child: ListTile(
                        title: Text(entry.key.toUpperCase()),
                        subtitle: Text(
                          "${entry.value["start"]} - ${entry.value["end"]}",
                        ),
                        trailing: isActive && remaining != null
                            ? Text(
                                _formatDuration(remaining!),
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red),
                              )
                            : null,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}