
/*import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

class ColorPickerComponent extends CircleComponent with TapCallbacks {
  final void Function(Color) onSelect;
  final Color color;

  ColorPickerComponent({
    required this.color,
    required Vector2 position,
    required bool isSelected,
    required this.onSelect,
  }) : super(
          position: position,
          radius: 20,
          paint: Paint()..color = color,
        ) {
    if (isSelected) {
    //  add(CircleComponent(radius: 25, paint: Paint()..color = Colors.blue.withOpacity(0.3)));
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    onSelect(color);
  }
}*/
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

class ColorPickerComponent extends PositionComponent with TapCallbacks {
  final Color color;
  final bool isSelected;
  final void Function(Color) onSelect;

  late Paint _paint;
  late Paint _borderPaint;

  ColorPickerComponent({
    required this.color,
    required Vector2 position,
    this.isSelected = false,
    required this.onSelect,
  }) : super(position: position, size: Vector2(40, 40));

  @override
  Future<void> onLoad() async {
    super.onLoad();
    _paint = Paint()..color = color;
    _borderPaint = Paint()
      ..color = isSelected ? Colors.transparent : Colors.transparent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRect(size.toRect(), _paint);
    if (isSelected) {
      canvas.drawRect(size.toRect(), _borderPaint);
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    onSelect(color);
  }
}


