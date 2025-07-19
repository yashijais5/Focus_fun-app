// feedback_overlay_component.dart
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' as m;

class FeedbackOverlayComponent extends PositionComponent {
  final bool isCorrect;
//  final SpriteComponent targetImage;
  final VoidCallback onNext;

  FeedbackOverlayComponent({
    required this.isCorrect,
    //  required this.targetImage,
    required this.onNext,
  }) : super(priority: 10);

  @override
  Future<void> onLoad() async {
    final bg = RectangleComponent(
      position: Vector2.zero(),
      size: Vector2(400, 300),
      paint: Paint()..color = const m.Color.fromARGB(150, 0, 0, 0),
    );

    final text = TextComponent(
      text: isCorrect ? "Correct!" : "Wrong!",
      position: Vector2(20, 20),
      textRenderer: TextPaint(
        style: const m.TextStyle(
          color: m.Colors.white,
          fontSize: 32,
          fontWeight: m.FontWeight.bold,
        ),
      ),
    );

    // final sprite = targetImage.sprite;
    // final img = targetImage
    //   ..position = Vector2(20, 80);

    final btn = NextButton(
      onPressed: onNext,
      text: "Next",
      position: Vector2(20, 200),
    );

    addAll([bg, text, btn]);
  }
}

class NextButton extends TextComponent with TapCallbacks {
  final VoidCallback onPressed;

  NextButton({
    required this.onPressed,
    required String text,
    required Vector2 position,
  }) : super(
          text: text,
          position: position,
          textRenderer: TextPaint(
            style: const m.TextStyle(
              color: m.Colors.blue,
              fontSize: 28,
            ),
          ),
        );

  @override
  void onTapDown(TapDownEvent event) {
    onPressed();
  }
}
