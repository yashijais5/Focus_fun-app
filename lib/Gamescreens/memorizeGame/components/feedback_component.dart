import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flutter/animation.dart';

class FeedbackComponent extends SpriteComponent {
  FeedbackComponent({required Sprite sprite, required Vector2 position})
    : super(
        sprite: sprite,
        position: position,
        size: Vector2(100, 100),
        anchor: Anchor.center,
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(
      ScaleEffect.to(
        Vector2(2.0, 2.0),
        EffectController(duration: 0.5, curve: Curves.easeIn),
        onComplete: () {
          add(
            ScaleEffect.to(
              Vector2(1.0, 1.0),
              EffectController(duration: 0.5, curve: Curves.easeOut),
            ),
          );
        },
      ),
    );
  }
}
