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

  void start() {
    elapsed = 0;
    running = true;
  }

  void stop() {
    running = false;
  }

  void reset() {}
}

