import 'dart:async';
import 'package:flutter/material.dart';

class MultiTimerScreen extends StatefulWidget {
  const MultiTimerScreen({super.key});

  @override
  _MultiTimerScreenState createState() => _MultiTimerScreenState();
}

class TimerModel {
  String name;
  Duration duration;
  Duration remaining;
  bool isRunning;

  TimerModel({
    required this.name,
    required this.duration,
  })  : remaining = duration,
        isRunning = false;
}

class _MultiTimerScreenState extends State<MultiTimerScreen> {
  final TextEditingController _nameController = TextEditingController();
  Duration _selectedDuration = Duration(minutes: 1);
  final List<TimerModel> _timers = [];
  final Map<TimerModel, Timer?> _runningTimers = {};

  void _addTimer() {
    if (_nameController.text.isEmpty || _selectedDuration.inSeconds == 0) return;

    setState(() {
      final timer = TimerModel(
        name: _nameController.text,
        duration: _selectedDuration,
      );
      _timers.add(timer);
      _runningTimers[timer] = null;
      _nameController.clear();
      _selectedDuration = Duration(minutes: 1);
    });
  }

  void _startTimer(TimerModel timer) {
    if (timer.isRunning) return;

    setState(() => timer.isRunning = true);
    _runningTimers[timer] = Timer.periodic(Duration(seconds: 1), (t) {
      setState(() {
        if (timer.remaining.inSeconds > 0) {
          timer.remaining -= Duration(seconds: 1);
        } else {
          t.cancel();
          timer.isRunning = false;
        }
      });
    });
  }

  void _updateTimer(TimerModel timer) {
    showDialog(
      context: context,
      builder: (_) {
        final TextEditingController updateController =
            TextEditingController(text: timer.name);
        Duration newDuration = timer.duration;

        return AlertDialog(
          title: Text("Update Timer"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: updateController,
                decoration: InputDecoration(labelText: 'Name'),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: () async {
                  TimeOfDay? picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay(
                        hour: newDuration.inHours,
                        minute: newDuration.inMinutes % 60),
                  );
                  if (picked != null) {
                    newDuration =
                        Duration(hours: picked.hour, minutes: picked.minute);
                  }
                },
                child: Text("Pick New Time"),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  timer.name = updateController.text;
                  timer.duration = newDuration;
                  timer.remaining = newDuration;
                });
                Navigator.pop(context);
              },
              child: Text("Update"),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTimePicker() {
    return InkWell(
      onTap: () async {
        TimeOfDay? picked = await showTimePicker(
          context: context,
          initialTime:
              TimeOfDay(hour: _selectedDuration.inHours, minute: _selectedDuration.inMinutes % 60),
        );
        if (picked != null) {
          setState(() {
            _selectedDuration = Duration(
              hours: picked.hour,
              minutes: picked.minute,
            );
          });
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          border: Border.all(),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text("${_selectedDuration.inMinutes} : 00"),
      ),
    );
  }

  Widget _buildTimerCard(TimerModel timer) {
    final minutes = timer.remaining.inMinutes.toString().padLeft(2, '0');
    final seconds = (timer.remaining.inSeconds % 60).toString().padLeft(2, '0');

    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(timer.name, style: TextStyle(fontWeight: FontWeight.bold)),
            Text("$minutes:$seconds", style: TextStyle(fontSize: 24)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: Icon(Icons.play_arrow),
                  onPressed: () => _startTimer(timer),
                ),
                IconButton(
                  icon: Icon(Icons.edit),
                  onPressed: () => _updateTimer(timer),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Focus Fun - Multi Timer")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _nameController,
                    decoration: InputDecoration(hintText: "Task Name"),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(child: _buildTimePicker()),
                IconButton(
                  icon: Icon(Icons.add_circle, size: 30),
                  onPressed: _addTimer,
                ),
              ],
            ),
            SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: _timers.length,
                itemBuilder: (_, index) => _buildTimerCard(_timers[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
