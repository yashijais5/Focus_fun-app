//import 'dart:math';
// import 'dart:math';
// import 'dart:ui' as ui;

import 'dart:ui' as ui;

import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/events.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import 'bubble_game.dart';

// class BubbleComponent extends CircleComponent with TapCallbacks, HasGameRef<BubbleGame> {
//   final int number;
//   final bool isCorrect;

//   late TextComponent numberText;

//   BubbleComponent({
//     required this.number,
//     required this.isCorrect,
//     required Vector2 position,
//   }) : super(
//           position: position,
//           radius: _getSizeByValue(number),
//           anchor: Anchor.center,
//           paint: Paint()..color = _getColor(number),
//         );

//   static double _getSizeByValue(int number) {
//     // Returns radius between 40 and 80 based on number
//     double size = 40 + (number / 50 * 40);
//     return size.clamp(40, 80);
//   }

//   static Color _getColor(int number) {
//     if (number % 2 == 0) return Colors.blueAccent;
//     if (number % 3 == 0) return Colors.purpleAccent;
//     if (number % 5 == 0) return Colors.orangeAccent;
//     return Colors.pinkAccent;
//   }

//   @override
//   Future<void> onLoad() async {
//     super.onLoad();

//     // Number inside bubble
//     numberText = TextComponent(
//       text: "$number",
//       anchor: Anchor.center,
//       position: Vector2(radius, radius),
//       textRenderer: TextPaint(
//         style: const TextStyle(
//           fontSize: 24,
//           color: Colors.white,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//     add(numberText);
//   }

//   @override
//   bool onTapDown(TapDownEvent info) {
//     if (isCorrect) {
//       FlameAudio.play('correct.mp3');
//       gameRef.increaseScore();
//       _playPopEffect();
//     } else {
//       FlameAudio.play('click.mp3');
//       _playWrongEffect();
//     }
//     return true;
//   }

//   void _playPopEffect() {
//     addAll([
//       ScaleEffect.to(Vector2.all(1.5), EffectController(duration: 0.2)),
//       OpacityEffect.to(0, EffectController(duration: 0.2), onComplete: () {
//         gameRef.spawnCheeringAnimal(position);
//         gameRef.showConfetti();
//         _spawnSparkle();
//         removeFromParent();
//       }),
//     ]);
//   }

//   void _playWrongEffect() {
//     add(MoveEffect.by(
//       Vector2(10, 0),
//       EffectController(
//         duration: 0.05,
//         reverseDuration: 0.05,
//         repeatCount: 2,
//         alternate: true,
//       ),
//     ));
//   }

//   void _spawnSparkle() {
//     final sparkle = CircleComponent(
//       position: position.clone(),
//       radius: 5,
//       paint: Paint()..color = Colors.yellowAccent,
//     );

//     gameRef.add(sparkle);

//     sparkle.addAll([
//       ScaleEffect.to(Vector2.all(5), EffectController(duration: 0.3)),
//       OpacityEffect.to(0, EffectController(duration: 0.3), onComplete: () {
//         sparkle.removeFromParent();
//       }),
//     ]);
//   }
// }

// class BubbleComponent extends PositionComponent
//     with TapCallbacks, HasGameRef<BubbleGame> {
//   final int number;
//   final bool isCorrect;
//   late CircleComponent circle;
//   late TextComponent numberText;

//   BubbleComponent({
//     required this.number,
//     required this.isCorrect,
//     required Vector2 position,
//   }) : super(
//           position: position,
//           anchor: Anchor.center,
//         );

//   static double _getSizeByValue(int number) {
//     double size = 40 + (number / 50 * 40);
//     return size.clamp(40, 80);
//   }

//   static Paint _getBubblePaint(int number) {
//     // 3D-look radial-style fake gradient using shader
//     final radius = _getSizeByValue(number);
//     return Paint()
//       ..shader = ui.Gradient.radial(
//         Offset(radius, radius),
//         radius,
//         [
//           Colors.white.withOpacity(0.8),
//           _getColor(number),
//         ],
//         [0.2, 1.0],
//       );
//   }

//   static Color _getColor(int number) {
//     if (number % 2 == 0) return Colors.blueAccent;
//     if (number % 3 == 0) return Colors.purpleAccent;
//     if (number % 5 == 0) return Colors.orangeAccent;
//     return Colors.pinkAccent;
//   }

//   @override
//   Future<void> onLoad() async {
//     super.onLoad();
//     final radius = _getSizeByValue(number);

//     // Main 3D-style circle
//     circle = CircleComponent(
//       radius: radius,
//       anchor: Anchor.center,
//       paint: _getBubblePaint(number),
//     );
//     add(circle);

//     // Number text
//     numberText = TextComponent(
//       text: "$number",
//       anchor: Anchor.center,
//       position: Vector2.zero(),
//       textRenderer: TextPaint(
//         style: const TextStyle(
//           fontSize: 24,
//           color: Colors.white,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//     add(numberText);
//   }

//   @override
//   bool onTapDown(TapDownEvent info) {
//     if (isCorrect) {
//       FlameAudio.play('correct.mp3');
//       gameRef.increaseScore();
//       _playPopEffect();
//     } else {
//       FlameAudio.play('click.mp3');
//       _playWrongEffect();
//     }
//     return true;
//   }

//   void _playPopEffect() {
//     addAll([
//       ScaleEffect.to(Vector2.all(1.5), EffectController(duration: 0.2)),
//       OpacityEffect.to(0, EffectController(duration: 0.2), onComplete: () {
//         gameRef.spawnCheeringAnimal(position);
//         gameRef.showConfetti();
//         _spawnSparkle();
//         removeFromParent();
//       }),
//     ]);
//   }

//   void _playWrongEffect() {
//     add(MoveEffect.by(
//       Vector2(10, 0),
//       EffectController(
//         duration: 0.05,
//         reverseDuration: 0.05,
//         repeatCount: 2,
//         alternate: true,
//       ),
//     ));
//   }

//   void _spawnSparkle() {
//     final sparkle = CircleComponent(
//       position: position.clone(),
//       radius: 5,
//       paint: Paint()..color = Colors.yellowAccent,
//     );

//     gameRef.add(sparkle);

//     sparkle.addAll([
//       ScaleEffect.to(Vector2.all(5), EffectController(duration: 0.3)),
//       OpacityEffect.to(0, EffectController(duration: 0.3), onComplete: () {
//         sparkle.removeFromParent();
//       }),
//     ]);
//   }
// }


// class BubbleComponent extends PositionComponent
//     with TapCallbacks, HasGameRef<BubbleGame> {
//   final int number;
//   final bool isCorrect;
//   late CircleComponent circle;
//   late TextComponent numberText;
//   late Vector2 velocity;

//   BubbleComponent({
//     required this.number,
//     required this.isCorrect,
//     required Vector2 position,
//   }) : super(
//           position: position,
//           anchor: Anchor.center,
//         );

//   static double _getSizeByValue(int number) {
//     double size = 40 + (number / 50 * 40);
//     return size.clamp(40, 80);
//   }

//   static Paint _getBubblePaint(int number) {
//     final radius = _getSizeByValue(number);
//     return Paint()
//       ..shader = ui.Gradient.radial(
//         Offset(radius, radius),
//         radius,
//         [
//           Colors.white.withOpacity(0.8),
//           _getColor(number),
//         ],
//         [0.2, 1.0],
//       );
//   }

//   static Color _getColor(int number) {
//     if (number % 2 == 0) return Colors.blueAccent;
//     if (number % 3 == 0) return Colors.purpleAccent;
//     if (number % 5 == 0) return Colors.orangeAccent;
//     return Colors.pinkAccent;
//   }

//   @override
//   Future<void> onLoad() async {
//     super.onLoad();

//     final radius = _getSizeByValue(number);
//     size = Vector2.all(radius * 2);
//     // 🎲 Random velocity for drifting
//     final rand = Random();
//     velocity = Vector2(
//       (rand.nextDouble() * 40) - 20, // -20 to +20
//       (rand.nextDouble() * 40) - 20, // -20 to +20
//     );

//     // Main 3D-style circle
//     circle = CircleComponent(
//       radius: radius,
//       anchor: Anchor.center,
//       paint: _getBubblePaint(number),
//     );
//     add(circle);

//     // Number text
//     numberText = TextComponent(
//       text: "$number",
//       anchor: Anchor.center,
//       position: Vector2.zero(),
//       textRenderer: TextPaint(
//         style: const TextStyle(
//           fontSize: 24,
//           color: Color(0xFF003366),
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//     add(numberText);
    
//     // 💓 Pulsing effect
//    add(SequenceEffect(
//   [
//     ScaleEffect.to(Vector2.all(1.1), EffectController(duration: 0.5)),
//     ScaleEffect.to(Vector2.all(1.0), EffectController(duration: 0.5)),
//   ],
//   infinite: true,
// ));
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);

//     // 🌀 Drift movement
//     position += velocity * dt;

//     // 🧱 Bounce off screen edges
//     final screenSize = gameRef.size;
//     final halfWidth = width / 2;
//     final halfHeight = height / 2;

//     if (position.x - halfWidth <= 0 || position.x + halfWidth >= screenSize.x) {
//       velocity.x = -velocity.x;
//     }
//     if (position.y - halfHeight <= 100 || position.y + halfHeight >= screenSize.y) {
//       velocity.y = -velocity.y;
//     }
//   }

  

// @override
// bool onTapDown(TapDownEvent info) {
//   if (isCorrect) {
//     FlameAudio.play('correct.mp3');
//     gameRef.increaseScore();
//     _playPopEffect(); // Everything handled inside here now
//   } else {
//     FlameAudio.play('click.mp3');
//     _playWrongEffect();
//   }
//   return true;
// }

// void _playPopEffect() {
//   gameRef.spawnCheeringMonkey(position);
//   gameRef.showConfettiAt(position);
//   _spawnSparkle();

//   // 🎉 Animate scale and opacity, then remove
//   add(
//     SequenceEffect([
//       ScaleEffect.to(Vector2.all(1.5), EffectController(duration: 0.2)),
//       OpacityEffect.to(0, EffectController(duration: 0.2)),
//     ], onComplete: () {
//       removeFromParent();
//     }),
//   );
// }

//   void _playWrongEffect() {
//     add(MoveEffect.by(
//       Vector2(10, 0),
//       EffectController(
//         duration: 0.05,
//         reverseDuration: 0.05,
//         repeatCount: 2,
//         alternate: true,
//       ),
//     ));
//   }

//   void _spawnSparkle() {
//     final sparkle = CircleComponent(
//       position: position.clone(),
//       radius: 5,
//       paint: Paint()..color = Colors.yellowAccent,
//     );

//     gameRef.add(sparkle);

//     sparkle.addAll([
//       ScaleEffect.to(Vector2.all(5), EffectController(duration: 0.3)),
//       OpacityEffect.to(0, EffectController(duration: 0.3), onComplete: () {
//         sparkle.removeFromParent();
//       }),
//     ]);
//   }
// }




// class BubbleComponent extends PositionComponent
//     with TapCallbacks, HasGameRef<BubbleGame> {
//   final int number;
//   final bool isCorrect;
//   late CircleComponent circle;
//   late TextComponent numberText;
//   late Vector2 velocity;

//   BubbleComponent({
//     required this.number,
//     required this.isCorrect,
//     required Vector2 position,
//   }) : super(
//           position: position,
//           anchor: Anchor.center,
//         );

//   static double _getSizeByValue(int number) {
//     double size = 40 + (number / 50 * 40);
//     return size.clamp(40, 80);
//   }

//   static Paint _getBubblePaint(int number) {
//     final radius = _getSizeByValue(number);
//     return Paint()
//       ..shader = ui.Gradient.radial(
//         Offset(radius, radius),
//         radius,
//         [
//           Colors.white.withOpacity(0.8),
//           _getColor(number),
//         ],
//         [0.2, 1.0],
//       );
//   }

//   static Color _getColor(int number) {
//     if (number % 2 == 0) return Colors.blueAccent;
//     if (number % 3 == 0) return Colors.purpleAccent;
//     if (number % 5 == 0) return Colors.orangeAccent;
//     return Colors.pinkAccent;
//   }

//   @override
//   Future<void> onLoad() async {
//     await super.onLoad();

//     final radius = _getSizeByValue(number);
//     size = Vector2.all(radius * 2);

//     final rand = Random();
//     velocity = Vector2(
//       (rand.nextDouble() * 40) - 20,
//       (rand.nextDouble() * 40) - 20,
//     );

//     // Circle background
//     circle = CircleComponent(
//       radius: radius,
//       anchor: Anchor.center,
//       paint: _getBubblePaint(number),
//     );
//     add(circle);

//     // Text styling for better visibility on light backgrounds
//     numberText = TextComponent(
//       text: "$number",
//       anchor: Anchor.center,
//       position: Vector2.zero(),
//       textRenderer: TextPaint(
//         style: const TextStyle(
//           fontSize: 24,
//           color: Colors.black87, // 🔄 Changed from white for visibility
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//     add(numberText);

//     // Pulse animation
//     add(SequenceEffect(
//       [
//         ScaleEffect.to(Vector2.all(1.1), EffectController(duration: 0.5)),
//         ScaleEffect.to(Vector2.all(1.0), EffectController(duration: 0.5)),
//       ],
//       infinite: true,
//     ));
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);

//     position += velocity * dt;

//     final screenSize = gameRef.size;
//     final halfWidth = width / 2;
//     final halfHeight = height / 2;

//     if (position.x - halfWidth <= 0 || position.x + halfWidth >= screenSize.x) {
//       velocity.x = -velocity.x;
//     }
//     if (position.y - halfHeight <= 100 || position.y + halfHeight >= screenSize.y) {
//       velocity.y = -velocity.y;
//     }
//   }

//   @override
//   bool onTapDown(TapDownEvent info) {
//     if (isCorrect) {
//       FlameAudio.play('correct.mp3');
//       gameRef.increaseScore();
//       _playPopEffect();
//     } else {
//       FlameAudio.play('click.mp3');
//       _playWrongEffect();
//     }
//     return true;
//   }

//   void _playPopEffect() {
//     gameRef.spawnCheeringMonkey(position.clone());
//     gameRef.showConfettiAt(position.clone());
//     _spawnSparkle();

//     add(
//       SequenceEffect([
//         ScaleEffect.to(Vector2.all(1.5), EffectController(duration: 0.2)),
//         OpacityEffect.to(0, EffectController(duration: 0.2)),
//       ], onComplete: () {
//         removeFromParent();
//       }),
//     );
//   }

//   void _playWrongEffect() {
//     add(MoveEffect.by(
//       Vector2(10, 0),
//       EffectController(
//         duration: 0.05,
//         reverseDuration: 0.05,
//         repeatCount: 2,
//         alternate: true,
//       ),
//     ));
//   }

//   void _spawnSparkle() {
//     final sparkle = CircleComponent(
//       position: position.clone(),
//       radius: 5,
//       paint: Paint()..color = Colors.yellowAccent,
//     );

//     gameRef.add(sparkle);

//     sparkle.addAll([
//       ScaleEffect.to(Vector2.all(5), EffectController(duration: 0.3)),
//       OpacityEffect.to(0, EffectController(duration: 0.3), onComplete: () {
//         sparkle.removeFromParent();
//       }),
//     ]);
//   }
// }
//  Updated on 30-07-2025

// import 'dart:math';
// import 'dart:ui' as ui;

// import 'package:flame/components.dart';
// import 'package:flame/effects.dart';
// import 'package:flame/events.dart';
// import 'package:flame_audio/flame_audio.dart';
// import 'package:flutter/material.dart';
// import 'bubble_game.dart';

class BubbleComponent extends CircleComponent
    with TapCallbacks, HasGameRef<BubbleGame> {
  final int? number;
  final String? imagePath; // number OR image bubble
  final bool isCorrect;

  TextComponent? label;
  SpriteComponent? sprite;
  final Vector2 velocity;
  bool _tapped = false;

  BubbleComponent({
    this.number,
    this.imagePath,
    required this.isCorrect,
    required Vector2 position,
  })  : velocity = (Vector2.random() - Vector2.random()) * 80,
        super(
          radius: 40,
          position: position,
          anchor: Anchor.center,
          paint: Paint()
            ..shader = ui.Gradient.radial(
              const Offset(40, 40),
              40,
              [
                Colors.white.withOpacity(0.6),
                Colors.blueAccent.withOpacity(0.6),
                Colors.black.withOpacity(0.2),
              ],
              [0.2, 0.7, 1.0],
            ),
        );

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Pulsing animation
    add(
      SequenceEffect(
        [
          ScaleEffect.to(Vector2.all(1.1), EffectController(duration: 0.6)),
          ScaleEffect.to(Vector2.all(1.0), EffectController(duration: 0.6)),
        ],
        infinite: true,
      ),
    );

    // Choose number or image
    if (imagePath != null) {
      final spriteImage = await gameRef.loadSprite(imagePath!);
      sprite = SpriteComponent(
        sprite: spriteImage,
        size: Vector2.all(radius * 1.5),
        anchor: Anchor.center,
        position: Vector2.zero(),
      );
      add(sprite!);
    } else if (number != null) {
      label = TextComponent(
        text: number.toString(),
        anchor: Anchor.center,
        position: Vector2.zero(),
        textRenderer: TextPaint(
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [
              Shadow(
                blurRadius: 4,
                color: Colors.black54,
                offset: Offset(1, 1),
              )
            ],
          ),
        ),
      );
      add(label!);
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    position += velocity * dt;
    final r = radius;

    // Bounce from walls
    if (position.x - r < 0) {
      position.x = r;
      velocity.x *= -1;
    } else if (position.x + r > gameRef.size.x) {
      position.x = gameRef.size.x - r;
      velocity.x *= -1;
    }

    if (position.y - r < 0) {
      position.y = r;
      velocity.y *= -1;
    } else if (position.y + r > gameRef.size.y) {
      position.y = gameRef.size.y - r;
      velocity.y *= -1;
    }

    // Naive collision resolution
    for (final other in gameRef.children.query<BubbleComponent>()) {
      if (other == this) continue;
      final dist = position.distanceTo(other.position);
      final minDist = radius + other.radius;
      if (dist < minDist) {
        final overlap = minDist - dist;
        final push = (position - other.position).normalized() * (overlap / 2);
        position += push;
        other.position -= push;

        velocity.setValues(-velocity.x, -velocity.y);
        other.velocity.setValues(-other.velocity.x, -other.velocity.y);
      }
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (_tapped) return;
    _tapped = true;

    if (isCorrect) {
      FlameAudio.play('correct.mp3');
        gameRef.showConfettiAt(position);
      // 🎈 POP animation: scale up + fade out
      final popController = EffectController(duration: 0.4);
      add(
        ScaleEffect.to(Vector2.all(1.5), popController),
      );
      add(
        OpacityEffect.to(0.0, popController, onComplete: () {
          removeFromParent(); // remove after animation
        }),
      );
      
      gameRef.correctAnswer(this); // notify game
    } else {
      FlameAudio.play('click.mp3');
      gameRef.wrongAnswer(this); // deduct a life

      // ❌ Shake animation for wrong bubble
      add(
        MoveEffect.by(Vector2(5, 0), EffectController(duration: 0.05))
          ..onComplete = () {
            add(MoveEffect.by(Vector2(-5, 0), EffectController(duration: 0.05)));
          },
      );
    }
  }
}






/// Commented on 30-07-2025


// class BubbleComponent extends PositionComponent
//     with TapCallbacks, HasGameRef<BubbleGame> {
//   final int number;
//   final bool isCorrect;
//   late CircleComponent circle;
//   late TextComponent numberText;
//   late Vector2 velocity;

//   bool _tapped = false; // 👈 Prevent multiple taps

//   BubbleComponent({
//     required this.number,
//     required this.isCorrect,
//     required Vector2 position,
//   }) : super(
//           position: position.clone(),
//           anchor: Anchor.center,
//         );

//   static double _getSizeByValue(int number) {
//     double size = 40 + (number / 50 * 40);
//     return size.clamp(40, 80);
//   }

//   static Paint _getBubblePaint(int number) {
//     final radius = _getSizeByValue(number);
//     return Paint()
//       ..shader = ui.Gradient.radial(
//         Offset(radius, radius),
//         radius,
//         [
//           Colors.white.withOpacity(0.8),
//           _getColor(number),
//         ],
//         [0.2, 1.0],
//       );
//   }

//   static Color _getColor(int number) {
//     if (number % 2 == 0) return Colors.blueAccent;
//     if (number % 3 == 0) return Colors.purpleAccent;
//     if (number % 5 == 0) return Colors.orangeAccent;
//     return Colors.pinkAccent;
//   }

//   @override
//   Future<void> onLoad() async {
//     super.onLoad();

//     final radius = _getSizeByValue(number);
//     size = Vector2.all(radius * 2);

//     final rand = Random();
//     velocity = Vector2(
//       (rand.nextDouble() * 40) - 20, // -20 to +20
//       (rand.nextDouble() * 40) - 20,
//     );

//     // 🟠 Bubble circle
//     circle = CircleComponent(
//       radius: radius,
//       anchor: Anchor.center,
//       paint: _getBubblePaint(number),
//     );
//     add(circle);

//     // 🔢 Number text
//     numberText = TextComponent(
//       text: "$number",
//       anchor: Anchor.center,
//       position: Vector2.zero(),
//       textRenderer: TextPaint(
//         style: const TextStyle(
//           fontSize: 24,
//           color: Color(0xFF003366),
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//     add(numberText);

//     // 💓 Pulsing forever
//     add(
//       SequenceEffect([
//         ScaleEffect.to(Vector2.all(1.1), EffectController(duration: 0.5)),
//         ScaleEffect.to(Vector2.all(1.0), EffectController(duration: 0.5)),
//       ], infinite: true),
//     );
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);

//     // Prevent movement if already tapped
//     if (_tapped) return;

//     // 🌀 Drift
//     position += velocity * dt;

//     // 🧱 Bounce
//     final screenSize = gameRef.size;
//     final halfW = width / 2;
//     final halfH = height / 2;

//     if (position.x - halfW <= 0 || position.x + halfW >= screenSize.x) {
//       velocity.x = -velocity.x;
//     }
//     if (position.y - halfH <= 100 || position.y + halfH >= screenSize.y) {
//       velocity.y = -velocity.y;
//     }
//   }

//   @override
//   bool onTapDown(TapDownEvent info) {
//     if (_tapped) return false; // Already tapped
//     _tapped = true;

//     if (isCorrect) {
//       FlameAudio.play('correct.mp3');
//       gameRef.increaseScore();

//       _playPopEffect();
//     } else {
//       FlameAudio.play('click.mp3');
//       _playWrongEffect();
//     }

//     return true;
//   }

//   void _playPopEffect() {
//     gameRef.spawnCheeringMonkey(position.clone());
//     gameRef.showConfettiAt(position.clone());
//     _spawnSparkle();

//     // 🎉 Scale & fade
//     add(
//       SequenceEffect([
//         ScaleEffect.to(Vector2.all(1.5), EffectController(duration: 0.2)),
//         OpacityEffect.to(0, EffectController(duration: 0.2)),
//       ], onComplete: () {
//         removeFromParent();
//       }),
//     );
//   }

//   void _playWrongEffect() {
//     add(
//       MoveEffect.by(
//         Vector2(10, 0),
//         EffectController(
//           duration: 0.05,
//           reverseDuration: 0.05,
//           repeatCount: 2,
//           alternate: true,
//         ),
//       ),
//     );
//   }

//   void _spawnSparkle() {
//     final sparkle = CircleComponent(
//       position: position.clone(),
//       radius: 5,
//       paint: Paint()..color = Colors.yellowAccent,
//     );

//     gameRef.add(sparkle);

//     sparkle.addAll([
//       ScaleEffect.to(Vector2.all(5), EffectController(duration: 0.3)),
//       OpacityEffect.to(0, EffectController(duration: 0.3), onComplete: () {
//         sparkle.removeFromParent();
//       }),
//     ]);
//   }
// }

// class BubbleComponent extends PositionComponent
//     with TapCallbacks, HasGameRef<BubbleGame> {
//   final int number;
//   final bool isCorrect;
//   late CircleComponent circle;
//   late TextComponent numberText;

//   bool _tapped = false;

//   BubbleComponent({
//     required this.number,
//     required this.isCorrect,
//     required Vector2 position,
//   }) : super(
//           position: position.clone(),
//           anchor: Anchor.center,
//         );

//   static double _getSizeByValue(int number) {
//     double size = 40 + (number / 50 * 40);
//     return size.clamp(40, 80);
//   }

//   static Paint _getBubblePaint(int number) {
//     final radius = _getSizeByValue(number);
//     return Paint()
//       ..shader = ui.Gradient.radial(
//         Offset(radius, radius),
//         radius,
//         [
//           Colors.white.withOpacity(0.8),
//           _getColor(number),
//         ],
//         [0.2, 1.0],
//       );
//   }

//   static Color _getColor(int number) {
//     if (number % 2 == 0) return Colors.blueAccent;
//     if (number % 3 == 0) return Colors.purpleAccent;
//     if (number % 5 == 0) return Colors.orangeAccent;
//     return Colors.pinkAccent;
//   }

//   @override
//   Future<void> onLoad() async {
//     super.onLoad();

//     final radius = _getSizeByValue(number);
//     size = Vector2.all(radius * 2);

//     // 🟠 Bubble circle
//     circle = CircleComponent(
//       radius: radius,
//       anchor: Anchor.center,
//       paint: _getBubblePaint(number),
//     );
//     add(circle);

//     // 🔢 Number text
//     numberText = TextComponent(
//       text: "$number",
//       anchor: Anchor.center,
//       position: Vector2.zero(),
//       textRenderer: TextPaint(
//         style: const TextStyle(
//           fontSize: 24,
//           color: Color(0xFF003366),
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//     add(numberText);

//     // 💓 Pulsing forever
//     add(
//       SequenceEffect([
//         ScaleEffect.to(Vector2.all(1.1), EffectController(duration: 0.5)),
//         ScaleEffect.to(Vector2.all(1.0), EffectController(duration: 0.5)),
//       ], infinite: true),
//     );
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);
//     // ✅ No velocity-based movement here — bubble stays still
//   }

//   @override
//   bool onTapDown(TapDownEvent info) {
//     if (_tapped) return false;
//     _tapped = true;

//     if (isCorrect) {
//       FlameAudio.play('correct.mp3');
//       gameRef.increaseScore();
//       _playPopEffect();
//     } else {
//       FlameAudio.play('click.mp3');
//       _playWrongEffect();
//     }

//     return true;
//   }

//   void _playPopEffect() {
//     gameRef.spawnCheeringMonkey(position.clone());
//     gameRef.showConfettiAt(position.clone());
//     _spawnSparkle();

//     add(
//       SequenceEffect([
//         ScaleEffect.to(Vector2.all(1.5), EffectController(duration: 0.2)),
//         OpacityEffect.to(0, EffectController(duration: 0.2)),
//       ], onComplete: () {
//         removeFromParent();
//       }),
//     );
//   }

//   void _playWrongEffect() {
//     add(
//       MoveEffect.by(
//         Vector2(10, 0),
//         EffectController(
//           duration: 0.05,
//           reverseDuration: 0.05,
//           repeatCount: 2,
//           alternate: true,
//         ),
//       ),
//     );
//   }

//   void _spawnSparkle() {
//     final sparkle = CircleComponent(
//       position: position.clone(),
//       radius: 5,
//       paint: Paint()..color = Colors.yellowAccent,
//     );

//     gameRef.add(sparkle);

//     sparkle.addAll([
//       ScaleEffect.to(Vector2.all(5), EffectController(duration: 0.3)),
//       OpacityEffect.to(0, EffectController(duration: 0.3), onComplete: () {
//         sparkle.removeFromParent();
//       }),
//     ]);
//   }
// }