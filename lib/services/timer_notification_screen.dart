import 'dart:async';
import 'package:flutter/material.dart';
import '../models/timer_model.dart';
import '../services/notification_service.dart';

class TimerNotificationScreen extends StatefulWidget {
  final TimerModel timer;

  const TimerNotificationScreen({Key? key, required this.timer})
    : super(key: key);

  @override
  _TimerNotificationScreenState createState() =>
      _TimerNotificationScreenState();
}

class _TimerNotificationScreenState extends State<TimerNotificationScreen> {
  late TimerModel timer;
  Timer? _timer;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    timer = widget.timer;
    _startTimer();
  }

  void _startTimer() {
    if (timer.isRunning) return;

    setState(() {
      timer.isRunning = true;
    });

    NotificationService.showRunningTimer(
      "Timer Started",
      "${timer.name} - ${timer.remaining.inMinutes}m ${timer.remaining.inSeconds % 60}s left",
    );

    _timer = Timer.periodic(Duration(seconds: 1), (t) {
      setState(() {
        if (timer.remaining.inSeconds > 0) {
          timer.remaining -= Duration(seconds: 1);

          NotificationService.showRunningTimer(
            timer.name,
            "${timer.remaining.inMinutes}m ${timer.remaining.inSeconds % 60}s left",
          );
        } else {
          t.cancel();
          timer.isRunning = false;
          setState(() {
            _isCompleted = true;
          });
          NotificationService.showRunningTimer(
            "Timer Finished",
            "${timer.name} has finished!",
          );
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minutes = timer.remaining.inMinutes.toString().padLeft(2, '0');
    final seconds = (timer.remaining.inSeconds % 60).toString().padLeft(2, '0');

    return Scaffold(
      appBar: AppBar(title: Text("Timer Notification")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              timer.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            _isCompleted
                ? Text(
                  "Complete Task",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                )
                : Text(
                  "$minutes:$seconds",
                  style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                ),
            SizedBox(height: 20),
            if (!_isCompleted)
              ElevatedButton(
                onPressed: () {
                  _timer?.cancel();
                  setState(() {
                    timer.isRunning = false;
                    _isCompleted = true;
                  });
                  NotificationService.cancelAll();
                },
                child: Text("Stop Timer"),
              ),
          ],
        ),
      ),
    );
  }
}
