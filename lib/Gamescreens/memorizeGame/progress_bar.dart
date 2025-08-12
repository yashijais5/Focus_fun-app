import 'dart:ui' as ui;
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '/Gamescreens/memorizeGame/constants.dart';

class ProgressBar extends PositionComponent {
  double progress = 1.0;
  final double duration; 
  bool isPaused = false;
  double elapsed = 0;

  ProgressBar({
    required Vector2 position,
    required this.duration,
  }) : super(position: position, anchor: Anchor.center);

  @override
  void update(double dt) {
    super.update(dt);

    if (!isPaused && progress > 0) {
      elapsed += dt;
      progress = (1 - (elapsed / duration)).clamp(0.0, 1.0);
    }
  }

  @override
  void render(Canvas canvas) {
    final barWidth = GameConstants.progressBarWidth;
    final barHeight = GameConstants.progressBarHeight;
    final radius = Radius.circular(barHeight / 2);

    final bgRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(-barWidth / 2, 0, barWidth, barHeight),
      radius,
    );

    final fgRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(-barWidth / 2, 0, barWidth * progress, barHeight),
      radius,
    );

    final backgroundPaint = Paint()..color = Color(0xFFE0E0E0);

    final gradient = ui.Gradient.linear(
      Offset(-barWidth / 2, 0),
      Offset(barWidth / 2, 0),
      [
        Color(0xFFFFA726), // orange
        Color(0xFFFFEB3B), // yellow
        Color(0xFF66BB6A), // green
      ],
      [0.0, 0.5, 1.0],
    );
    final progressPaint = Paint()..shader = gradient;

    final glowPaint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 8);

    final borderPaint = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawRRect(bgRect, backgroundPaint);
    canvas.drawRRect(fgRect, glowPaint);
    canvas.drawRRect(fgRect, progressPaint);
    canvas.drawRRect(fgRect, borderPaint);
  }

  // 👇 Call these methods from buttons

  void pause() {
    isPaused = true;
  }

  void resume() {
    isPaused = false;
  }

  void reset([double? newDuration]) {
    elapsed = 0;
    progress = 1.0;
    if (newDuration != null) {
      // Optional: Update duration if passed
      // duration = newDuration; // If duration is not final
    }
  }
}

