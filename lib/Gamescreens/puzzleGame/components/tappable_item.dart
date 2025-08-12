import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

class TappableItem extends SpriteComponent with TapCallbacks {
  final int id;
  final void Function(int id) onTap;
  final Paint borderPaint =
      Paint()
        ..color = Colors.transparent
        ..strokeWidth = 5
        ..style = PaintingStyle.stroke;
  final String name;
  bool showName = false;

  TappableItem({
    required this.id,
    required this.onTap,
    required super.sprite,
    required super.position,
    required super.size,
    required this.name,
  }) {
    anchor = Anchor.center;
  }

  @override
  void onTapDown(TapDownEvent event) {
    onTap(id);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRect(size.toRect(), borderPaint);
  }
}