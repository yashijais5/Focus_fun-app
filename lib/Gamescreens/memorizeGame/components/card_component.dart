import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flutter/animation.dart';
import '/Gamescreens/memorizeGame/constants.dart';

class CardComponent extends SpriteComponent with CollisionCallbacks {
  final int index;
  final String imagePath;
  final Sprite cardBackSprite;
  Sprite? imageSprite; // Changed from late to nullable
  bool isShowingImage = false;
  bool animate = true;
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

  void hideImage( {bool animate = true}) {
    isShowingImage = false;
    if (!animate) {
    sprite = cardBackSprite; // directly cover without scaling
    return;
  }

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








// class CardComponent extends SpriteComponent with CollisionCallbacks {
//   final int index;
//   final String imagePath;
//   final Sprite cardBackSprite;

//   Sprite? imageSprite;
//   bool isShowingImage = false;
//   late TextComponent numberLabel;
//   bool shouldShowOnLoad; // 👈 NEW FLAG

//   CardComponent({
//     required Vector2 position,
//     required this.index,
//     required this.imagePath,
//     required this.cardBackSprite,
//     this.shouldShowOnLoad = false, // 👈 default false
//   }) : super(
//           position: position,
//           size: Vector2(GameConstants.cardSize, GameConstants.cardSize),
//           sprite: cardBackSprite,
//           anchor: Anchor.center,
//         );

//   @override
//   Future<void> onLoad() async {
//     await super.onLoad();

//     imageSprite = await Sprite.load(imagePath);
//     sprite = cardBackSprite;

//     add(RectangleHitbox());

//     numberLabel = TextComponent(
//       text: '${index + 1}',
//       anchor: Anchor.bottomCenter,
//       position: Vector2(size.x / 2, size.y - 8),
//       textRenderer: TextPaint(
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//     add(numberLabel);

//     // 👇 Show image immediately if memorizing
//     if (shouldShowOnLoad && imageSprite != null) {
//       showImage();
//     }
//   }

//   void showImage() {
//     if (imageSprite == null) return;
//     isShowingImage = true;
//     sprite = imageSprite;
//     add(ScaleEffect.to(
//       Vector2(1.0, 1.0),
//       EffectController(duration: 0.5, curve: Curves.easeInOut),
//     ));
//   }

//   void hideImage() {
//     isShowingImage = false;
//     add(ScaleEffect.to(
//       Vector2(0.0, 1.0),
//       EffectController(duration: 0.5, curve: Curves.easeInOut),
//       onComplete: () {
//         sprite = cardBackSprite;
//         add(ScaleEffect.to(
//           Vector2(1.0, 1.0),
//           EffectController(duration: 0.5, curve: Curves.easeInOut),
//         ));
//       },
//     ));
//   }

//   void flipToShow() {
//     if (!isShowingImage && imageSprite != null) {
//       showImage();
//     }
//   }

//   void reset() {
//     sprite = cardBackSprite;
//     isShowingImage = false;
//   }
// }






// import 'package:flame/collisions.dart';
// import 'package:flame/components.dart';
// import 'package:flame/effects.dart';
// import 'package:flutter/animation.dart';
// import '/Gamescreens/memorizeGame/constants.dart';

// class CardComponent extends SpriteComponent with CollisionCallbacks {
//   final int index;
//   final String imagePath;
//   final Sprite cardBackSprite;
//   Sprite? imageSprite; // Changed from late to nullable
//   bool isShowingImage = false;

//   CardComponent({
//     required Vector2 position,
//     required this.index,
//     required this.imagePath,
//     required this.cardBackSprite,
//   }) : super(
//           position: position,
//           size: Vector2(GameConstants.cardSize, GameConstants.cardSize),
//           sprite: cardBackSprite,
//         );

//   @override
//   Future<void> onLoad() async {
//     imageSprite = await Sprite.load(imagePath); // Initialize here
//     add(RectangleHitbox());
//   }

//   void showImage() {
//     if (imageSprite == null) return; // Safety check
//     isShowingImage = true;
//     sprite = imageSprite;
//     add(ScaleEffect.to(
//       Vector2(1.0, 1.0),
//       EffectController(duration: 0.5, curve: Curves.easeInOut),
//     ));
//   }

//   void hideImage() {
//     isShowingImage = false;
//     add(ScaleEffect.to(
//       Vector2(0.0, 1.0),
//       EffectController(duration: 0.5, curve: Curves.easeInOut),
//       onComplete: () {
//         sprite = cardBackSprite;
//         add(ScaleEffect.to(
//           Vector2(1.0, 1.0),
//           EffectController(duration: 0.5, curve: Curves.easeInOut),
//         ));
//       },
//     ));
//   }

//   void flipToShow() {
//     if (!isShowingImage) {
//       showImage();
//     }
//   }

//   void reset() {
//     sprite = cardBackSprite;
//     isShowingImage = false;
//   }
// }