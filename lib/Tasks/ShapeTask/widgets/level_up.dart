// import 'package:flame/components.dart';
// import 'package:flutter/material.dart' as material;
// import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_game.dart';

// class LevelUpComponent extends PositionComponent with HasGameRef<BubbleGame> {
//   //final VoidCallback onNext;

//   //LevelUpComponent({required this.onNext});

//   @override
//   Future<void> onLoad() async {
//     size = gameRef.size;
//     anchor = Anchor.topLeft;

//     add(
//       TextComponent(
//         text: "Level ${gameRef.currentLevel} Complete!",
//         position: Vector2(size.x / 2, size.y / 3),
//         anchor: Anchor.center,
//         textRenderer: TextPaint(
//           style: const material.TextStyle(
//             fontSize: 36,
//             color: material.Colors.white,
//             fontWeight: material.FontWeight.bold,
//           ),
//         ),
//       ),
//     );

//     add(
//       TextComponent(
//         text: "Tap to Continue",
//         position: Vector2(size.x / 2, size.y / 2),
//         anchor: Anchor.center,
//         textRenderer: TextPaint(
//           style: const material.TextStyle(
//             fontSize: 24,
//             color: material.Colors.yellow,
//           ),
//         ),
//       )
//     );
//   }

 
  // bool onTapDown(TapDownEvent event) {
  //   removeFromParent(); // remove the level-up screen
  //   onNext();           // trigger nextLevel()
  //   return true;
  // }
//}
