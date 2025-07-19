import 'package:flutter/material.dart';

class TimerProgressWidget extends StatelessWidget {
  final int remainingTime;
  final int totalDuration;
  final bool isStopped;

  const TimerProgressWidget({
    Key? key,
    required this.remainingTime,
    required this.totalDuration,
    this.isStopped = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final progress = isStopped ? 0.0 : (remainingTime / totalDuration).clamp(0.0, 1.0);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Circular Progress Indicator for Timer
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 60,
              height: 60,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 6,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation<Color>(Colors.deepOrange),
              ),
            ),
            Text(
              '$remainingTime s',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
          ],
        ),
        // Linear Progress Bar
        Expanded(
          child: Container(
            height: 10,
            margin: const EdgeInsets.symmetric(horizontal: 10),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[300],
              valueColor: AlwaysStoppedAnimation<Color>(Colors.deepOrange),
              borderRadius: BorderRadius.circular(5),
            ),
          ),
        ),
      ],
    );
  }
}