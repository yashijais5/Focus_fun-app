import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

class ColorPickerComponent extends PositionComponent with TapCallbacks {
  final Color color;
  final bool isSelected;
  final void Function(Color) onSelect;

  late Paint _fillPaint;
  late Paint _borderPaint;

  ColorPickerComponent({
    required this.color,
    required Vector2 position,
    this.isSelected = false,
    required this.onSelect,
  }) : super(position: position, size: Vector2(40, 60)); // Circle size

  @override
  Future<void> onLoad() async {
    super.onLoad();
    _fillPaint = Paint()..color = color;
    _borderPaint = Paint()
      ..color = isSelected ? Colors.transparent : Colors.transparent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final center = size / 2;
    final radius = size.x / 2;

    // Draw filled circle
    canvas.drawCircle(center.toOffset(), radius, _fillPaint);

    // Draw border if selected
    if (isSelected) {
      canvas.drawCircle(center.toOffset(), radius, _borderPaint);
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    onSelect(color);
  }
}
