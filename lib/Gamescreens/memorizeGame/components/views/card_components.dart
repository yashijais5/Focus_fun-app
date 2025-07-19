import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/input.dart';
//import 'package:flutter/material.dart' hide Image;
import 'package:flame/flame.dart';

// class CardComponent extends PositionComponent with TapCallbacks {
//   final String imagePath;
//   final int cardId;
//   final int index;
//   final bool isTarget;
//   final void Function(CardComponent) onTap;

//   late SpriteComponent front;
//   late RectangleComponent back;
//   //late RectangleComponent visible;
//   bool isCovered = false;

//   static const double cardWidth = 70;
//   static const double cardHeight = 90;

//   CardComponent({
//     required this.imagePath,
//     required this.cardId,
//     required this.index,
//     required this.isTarget,
//     required this.onTap,
//     required Vector2 position,
//   }) : super(
//           position: position,
//           size: Vector2(cardWidth, cardHeight),
//         );

//   @override
//   Future<void> onLoad() async {
//     super.onLoad();

//     // Front (Image)
//     final image = await Flame.images.load(imagePath);
//     final sprite = Sprite(image);
//     front = SpriteComponent(
//       sprite: sprite,
//       size: size,
//     );
//     add(front);

//     // Back (Cover)
//     back = RectangleComponent(
//       size: size,
//       paint: Paint()..color = const Color(0xFF444444),
//     );
//     back.priority = 1;
//     back.opacity = 0;
//     add(back);
//   }

//   @override
//   bool onTapDown(TapDownEvent event) {
//     if (!isCovered) return false; // Ignore if card not covered
//     onTap(this);
//     return true;
//   }

//   void cover() {
//     isCovered = true;
//     back.opacity = 1;
//     front.opacity = 0;
//   }

//   void uncover() {
//     isCovered = false;
//     back.opacity = 0;
//     front.opacity = 1;
//   }

//   void showFeedbackCorrect() {
//     back.paint.color = Colors.green;
//     back.opacity = 1;
//   }

//   void showFeedbackWrong() {
//     back.paint.color = Colors.red;
//     back.opacity = 1;
//   }
// }

class CardComponent extends SpriteComponent with TapCallbacks {
  final String imagePath;
  final bool isTarget;
  final void Function(CardComponent) onTap;
  bool isFaceUp = true;

  CardComponent({
    required this.imagePath,
    required Vector2 size,
    required Vector2 position,
    required this.isTarget,
    required this.onTap,
  }) : super(size: size, position: position);

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load(imagePath);
  }

  void hide() {
    isFaceUp = false;
    sprite = Sprite(Flame.images.fromCache('card_back.png')); // Placeholder image
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (isFaceUp) return;
    sprite = Sprite(Flame.images.fromCache(imagePath));
    isFaceUp = true;
    onTap(this);
  }
}