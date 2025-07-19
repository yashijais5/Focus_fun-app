/*import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'package:myapp/flag_module.dart';


class SegmentComponent extends RectangleComponent with TapCallbacks {
  final Segment segment;
  final Color correctColor;
  final String? logoPath;
  final Color Function() onColorFill;
  final VoidCallback onTapCallback;

  SegmentComponent({
    required this.segment,
    required this.correctColor,
    required Color initialColor,
    required this.onColorFill,
    required this.onTapCallback,
    this.logoPath,
  }) : super(
          position: Vector2(segment.x, segment.y),
          size: Vector2(segment.width, segment.height),
          paint: Paint()..color = initialColor,
        );

  @override
  Future<void> onLoad() async {
    super.onLoad();
    if (logoPath != null) {
      final sprite = await Sprite.load(logoPath!);
      final logo = SpriteComponent(sprite: sprite, size: size * 0.8, position: size * 0.1);
      add(logo);
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (logoPath == null) {
      paint.color = onColorFill();
      onTapCallback(); // 👈 notify game
    }
  }

  bool isCorrect() {
    if (logoPath != null) return true; // logo segment is always correct
    return paint.color.value == correctColor.value;
  }
}*/

/*import 'dart:math' as Math;

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'package:myapp/flag_module.dart';

class SegmentComponent extends PositionComponent with TapCallbacks {
  final Segment segment;
  final Color correctColor;
  final String? logoPath;
  final Color Function() onColorFill;
  final VoidCallback onTapCallback;

  late final Paint _paint;
  late Paint outlinePaint;

  SegmentComponent({
    required this.segment,
    required this.correctColor,
    required Color initialColor,
    required this.onColorFill,
    required this.onTapCallback,
    this.logoPath,
  }) {
    _paint = Paint()..color = initialColor;
     outlinePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    if (segment.shape == 'rectangle') {
      size = Vector2(segment.width!, segment.height!);
      position = Vector2(segment.x!, segment.y!);
    } else if (segment.shape == 'circle' || segment.shape == 'star') {
      final d = segment.r! * 2;
      size = Vector2(d, d);
      position = Vector2(segment.cx! - segment.r!, segment.cy! - segment.r!);
    }

    anchor = Anchor.topLeft;
  }

  @override
  Future<void> onLoad() async {
    super.onLoad();
    if (logoPath != null) {
      final sprite = await Sprite.load(logoPath!);
      final logo = SpriteComponent(
        sprite: sprite,
        size: size * 0.8,
        position: size * 0.1,
      );
      add(logo);
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (segment.shape == 'rectangle') {
      canvas.drawRect(size.toRect(), _paint);
    } else if (segment.shape == 'circle') {
      canvas.drawCircle(Offset(size.x / 2, size.y / 2), size.x / 2, _paint);
    } else if (segment.shape == 'star') {
      //final starPaint = _paint;
      final rect = size.toRect();
      final starPath = createStarPath(rect.center, size.x / 2, 5);
      canvas.drawPath(starPath, _paint);
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (logoPath == null) {
      _paint.color = onColorFill();
      onTapCallback();
    }
  }

  bool isCorrect() {
    if (logoPath != null) return true;
    return _paint.color.value == correctColor.value;
  }

  Path createStarPath(Offset center, double radius, int points) {
    final path = Path();
    final double angle = (2 * 3.14159265) / points;
    final double halfAngle = angle / 2.0;

    for (int i = 0; i <= points; i++) {
      final double outerX = center.dx + radius * Math.cos(i * angle);
      final double outerY = center.dy + radius * Math.sin(i * angle);
      final double innerX =
          center.dx + (radius / 2) * Math.cos(i * angle + halfAngle);
      final double innerY =
          center.dy + (radius / 2) * Math.sin(i * angle + halfAngle);

      if (i == 0) {
        path.moveTo(outerX, outerY);
      } else {
        path.lineTo(outerX, outerY);
      }
      path.lineTo(innerX, innerY);
    }
    path.close();
    return path;
  }
}*/

import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'package:task_1/Gamescreens/flagGmae/flag_module.dart'; // Make sure this has the Segment model

class SegmentComponent extends PositionComponent with TapCallbacks {
  final Segment segment;
  final Color correctColor;
  final String? logoPath;
  final Color Function() onColorFill;
  final VoidCallback onTapCallback;

  late final Paint _paint;
  late final Paint outlinePaint;

  SegmentComponent({
    required this.segment,
    required this.correctColor,
    required Color initialColor,
    required this.onColorFill,
    required this.onTapCallback,
    this.logoPath,
  }) {
    _paint = Paint()..color = initialColor;
    outlinePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    // Set size and position based on shape
    if (segment.shape == 'rectangle') {
      size = Vector2(segment.width!, segment.height!);
      position = Vector2(segment.x!, segment.y!);
    } else if (segment.shape == 'circle' || segment.shape == 'star') {
      final diameter = segment.r! * 2;
      size = Vector2(diameter, diameter);
      position = Vector2(segment.cx! - segment.r!, segment.cy! - segment.r!);
    }

    anchor = Anchor.topLeft;
  }

  @override
  Future<void> onLoad() async {
    super.onLoad();
    if (logoPath != null) {
      final sprite = await Sprite.load(logoPath!);
      final logo = SpriteComponent(
        sprite: sprite,
        size: size * 0.8,
        position: size * 0.1,
      );
      add(logo);
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    if (segment.shape == 'rectangle') {
      final rect = size.toRect();
      canvas.drawRect(rect, _paint);
      if (!isCorrect()) {
        canvas.drawRect(rect, outlinePaint);
      }

    } else if (segment.shape == 'circle') {
      final center = Offset(size.x / 2, size.y / 2);
      final radius = size.x / 2;
      canvas.drawCircle(center, radius, _paint);
      if (!isCorrect()) {
        canvas.drawCircle(center, radius, outlinePaint);
      }

    } else if (segment.shape == 'star') {
      final rect = size.toRect();
      final starPath = createStarPath(rect.center, size.x / 2, 5);
      canvas.drawPath(starPath, _paint);
      if (!isCorrect()) {
        canvas.drawPath(starPath, outlinePaint);
      }
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (logoPath == null) {
      _paint.color = onColorFill();
      onTapCallback();
    }
  }

  bool isCorrect() {
    if (logoPath != null) return true;
    return _paint.color.value == correctColor.value;
  }

  /// Helper to draw a star path
  Path createStarPath(Offset center, double radius, int points) {
    final path = Path();
    final angle = (2 * math.pi) / points;
    final halfAngle = angle / 2.0;

    for (int i = 0; i <= points; i++) {
      final outerX = center.dx + radius * math.cos(i * angle);
      final outerY = center.dy + radius * math.sin(i * angle);
      final innerX = center.dx + (radius / 2) * math.cos(i * angle + halfAngle);
      final innerY = center.dy + (radius / 2) * math.sin(i * angle + halfAngle);

      if (i == 0) {
        path.moveTo(outerX, outerY);
      } else {
        path.lineTo(outerX, outerY);
      }
      path.lineTo(innerX, innerY);
    }

    path.close();
    return path;
  }
}

