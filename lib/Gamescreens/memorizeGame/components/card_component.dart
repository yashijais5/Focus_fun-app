import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flutter/animation.dart';
import 'package:task_1/Gamescreens/memorizeGame/constants.dart';

class CardComponent extends SpriteComponent with CollisionCallbacks {
  final int index;
  final String imagePath;
  final Sprite cardBackSprite;
  Sprite? imageSprite; // Changed from late to nullable
  bool isShowingImage = false;

  CardComponent({
    required Vector2 position,
    required this.index,
    required this.imagePath,
    required this.cardBackSprite,
  }) : super(
          position: position,
          size: Vector2(GameConstants.cardSize, GameConstants.cardSize),
          sprite: cardBackSprite,
        );

  @override
  Future<void> onLoad() async {
    imageSprite = await Sprite.load(imagePath); // Initialize here
    add(RectangleHitbox());
  }

  void showImage() {
    if (imageSprite == null) return; // Safety check
    isShowingImage = true;
    sprite = imageSprite;
    add(ScaleEffect.to(
      Vector2(1.0, 1.0),
      EffectController(duration: 0.5, curve: Curves.easeInOut),
    ));
  }

  void hideImage() {
    isShowingImage = false;
    add(ScaleEffect.to(
      Vector2(0.0, 1.0),
      EffectController(duration: 0.5, curve: Curves.easeInOut),
      onComplete: () {
        sprite = cardBackSprite;
        add(ScaleEffect.to(
          Vector2(1.0, 1.0),
          EffectController(duration: 0.5, curve: Curves.easeInOut),
        ));
      },
    ));
  }

  void flipToShow() {
    if (!isShowingImage) {
      showImage();
    }
  }

  void reset() {
    sprite = cardBackSprite;
    isShowingImage = false;
  }
}