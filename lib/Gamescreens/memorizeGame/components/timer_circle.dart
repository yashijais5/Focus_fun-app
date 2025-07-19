import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:task_1/Gamescreens/memorizeGame/constants.dart';
import 'dart:math';
class TimerCircle extends PositionComponent {
  final double duration;
  double timeLeft;
  final TextPaint _textPaint = TextPaint(
    style: const TextStyle(
      fontSize: 20,
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
  );
  final Paint _circlePaint = Paint()..color = Colors.red;

  TimerCircle({required Vector2 position, required this.duration})
    : timeLeft = duration,
      super(position: position, anchor: Anchor.center);

  @override
  void render(Canvas canvas) {
    canvas.drawCircle(
      Offset.zero,
      GameConstants.timerCircleRadius,
      _circlePaint,
    );
    _textPaint.render(
      canvas,
      timeLeft.ceil().toString(),
      Vector2(0, -10),
      anchor: Anchor.center,
    );
  }

  void updateTime(double time) {
    timeLeft = max(time,0);
  }
}
