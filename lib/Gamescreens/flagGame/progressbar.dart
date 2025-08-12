import 'package:flame/components.dart';
import 'package:flutter/material.dart';

typedef VoidCallback = void Function();

class ProgressBar extends PositionComponent {
  final double width;
  final double height;
  final double maxTime; // in seconds
  double elapsed = 0.0;
  bool running = false;

  late RectangleComponent _background;
  late RectangleComponent _fill;

  VoidCallback? onTimeUp;

  ProgressBar({
    required this.width,
    required this.height,
    required this.maxTime,
  });

  @override
  Future<void> onLoad() async {
    _background = RectangleComponent(
      size: Vector2(width, height),
      paint: Paint()..color = Colors.grey.shade300,
    );

    _fill = RectangleComponent(
      size: Vector2(width, height),
      paint: Paint()..color = Colors.green,
    );

    add(_background);
    add(_fill);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!running) return;

    elapsed += dt;
    if (elapsed >= maxTime) {
      elapsed = maxTime;
      running = false;
      onTimeUp?.call();
    }

    final progress = (maxTime - elapsed) / maxTime;
    _fill.size = Vector2(width * progress, height);
  }

  /// Starts the timer from 0
  void start() {
    elapsed = 0;
    running = true;
  }

  /// Pauses the timer (no change to elapsed time)
  void stop() {
    running = false;
  }

  /// Resumes the timer from where it was stopped
  void resume() {
    running = true;
  }

  /// Resets the timer to 0 and stops it
  void reset() {
    elapsed = 0;
    running = false;
    _fill.size = Vector2(width, height); // Reset full bar
  }
}