
// import 'dart:ui' as ui;
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flame/input.dart';
// import 'package:flutter/material.dart';
// import 'flag.dart'; // For FlagGame

// class FeedbackOverlay extends PositionComponent
//     with HasGameRef<FlagGame>, TapCallbacks {
//   final String? spritePath;
//   final String? message;
//   final VoidCallback onPlayAgain;
//   final VoidCallback onNEXT;

//   late TextComponent msgText;
//   SpriteComponent? icon;
//   late ButtonComponent playAgainButton;
//   late ButtonComponent nextButton;

//   FeedbackOverlay({
//     required Vector2 size,
//     this.spritePath,
//     this.message,
//     required this.onPlayAgain,
//     required this.onNEXT,
//   }) {
//     this.size = size;
//   }

//   @override
//   Future<void> onLoad() async {
//     position = Vector2.zero();

//     // Dark background
//     add(RectangleComponent(
//       position: Vector2(20, 100),
//       size: size - Vector2(40, 200),
//       paint: Paint()..color = Colors.black.withOpacity(0.75),
//       priority: -1,
//     ));

//     // Optional icon
//     if (spritePath != null) {
//       final sprite = await Sprite.load(spritePath!);
//       icon = SpriteComponent(
//         sprite: sprite,
//         size: Vector2(80, 80),
//         anchor: Anchor.center,
//         position: size / 2 - Vector2(0, 120),
//       );
//       add(icon!);
//     }

//     // Message
//     if (message != null) {
//       msgText = TextComponent(
//         text: message!,
//         anchor: Anchor.center,
//         position: size / 2 - Vector2(0, 40),
//         textRenderer: TextPaint(
//           style: const TextStyle(
//             fontSize: 28,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//       );
//       add(msgText);
//     }

//     // Play Again Button
//     playAgainButton = _createButton(
//       label: 'Play Again',
//       colorStart: Colors.green[700]!,
//       colorEnd: Colors.green[400]!,
//       positionOffset: Vector2(0, 40),
//       onPressed: () {
//         onPlayAgain();
//         removeFromParent();
//       },
//     );
//     add(playAgainButton);

//     // Next Flag Button
//     nextButton = _createButton(
//       label: 'Next Flag',
//       colorStart: Colors.red[700]!,
//       colorEnd: Colors.red[400]!,
//       positionOffset: Vector2(0, 110),
//       onPressed: () {
//         onNEXT(); // callback passed from parent
//         removeFromParent();
//       },
//     );
//     add(nextButton);
//   }

//   ButtonComponent _createButton({
//     required String label,
//     required Color colorStart,
//     required Color colorEnd,
//     required Vector2 positionOffset,
//     required VoidCallback onPressed,
//   }) {
//     return ButtonComponent(
//       position: size / 2 + positionOffset,
//       anchor: Anchor.center,
//       onPressed: onPressed,
//       button: RectangleComponent(
//         size: Vector2(200, 55),
//         paint: Paint()
//           ..shader = ui.Gradient.linear(
//             Offset(0, 0),
//             Offset(200, 0),
//             [colorStart, colorEnd],
//           )
//           ..maskFilter = const ui.MaskFilter.blur(ui.BlurStyle.outer, 5),
//       ),
//       children: [
//         TextComponent(
//           text: label,
//           anchor: Anchor.center,
//           position: Vector2(100, 27.5),
//           textRenderer: TextPaint(
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
