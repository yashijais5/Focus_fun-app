// import 'package:flame/components.dart';
// import 'package:flutter/material.dart';
// //import '/Gamescreens/memorizeGame/constants.dart';
// import 'dart:math';
// class TimerCircle extends PositionComponent {
//   final double duration;
//   double timeLeft;
//   final double radius;
//   double _pulseScale = 0.5;
//   final Random _random = Random();

//   late Paint _circlePaint;
//   late TextPaint _textPaint;

//   // Sparkles list (x, y, lifetime)
//   final List<_Sparkle> _sparkles = [];

//   TimerCircle({
//     required Vector2 position,
//     required this.duration,
//     this.radius = 40,
//   })  : timeLeft = duration,
//         super(position: position, anchor: Anchor.center) {
//     _circlePaint = Paint()
//       ..shader = LinearGradient(
//         colors: [Colors.pink, Colors.orange, Colors.yellow, Colors.green, Colors.blue, Colors.purple],
//         begin: Alignment.topLeft,
//         end: Alignment.bottomRight,
//       ).createShader(Rect.fromCircle(center: Offset.zero, radius: radius));

//     _textPaint = TextPaint(
//       style: const TextStyle(
//         fontSize: 28,
//         color: Colors.white,
//         fontWeight: FontWeight.w900,
//       ),
//     );
//   }

//   @override
//   void render(Canvas canvas) {
//     // Apply pulsing effect
//     canvas.save();
//     canvas.scale(_pulseScale);

//     // Glow effect
//     canvas.drawCircle(
//       Offset.zero,
//       radius + 6,
//       Paint()..color = Colors.yellow.withOpacity(0.4),
//     );

//     // Main colorful circle
//     canvas.drawCircle(Offset.zero, radius, _circlePaint);

//     // White progress arc
//     double progress = timeLeft / duration;
//     Paint progressPaint = Paint()
//       ..color = Colors.white.withOpacity(0.3)
//       ..style = PaintingStyle.fill;
//     canvas.drawArc(
//       Rect.fromCircle(center: Offset.zero, radius: radius),
//       -pi / 2,
//       2 * pi * progress,
//       true,
//       progressPaint,
//     );

//     // Face expression changes
//     String faceEmoji = timeLeft > duration / 2
//         ? "😊"
//         : (timeLeft > duration / 4 ? "😯" : "😱");

//     // Emoji
//     TextPaint emojiPaint = TextPaint(
//       style: const TextStyle(fontSize: 22),
//     );
//     emojiPaint.render(canvas, faceEmoji, Vector2(0, radius / 2), anchor: Anchor.center);

//     // Time text
//     _textPaint.render(
//       canvas,
//       timeLeft.ceil().toString(),
//       Vector2.zero(),
//       anchor: Anchor.center,
//     );

//     canvas.restore();

//     // Draw sparkles
//     for (final sparkle in _sparkles) {
//       sparkle.paint.color = sparkle.paint.color.withOpacity(sparkle.opacity);
//       canvas.drawCircle(Offset(sparkle.x, sparkle.y), sparkle.size, sparkle.paint);
//     }
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);

//     // Pulse animation when time is low
//     if (timeLeft < 5) {
//       _pulseScale = 1.0 + 0.05 * sin(DateTime.now().millisecondsSinceEpoch / 100);
//     } else {
//       _pulseScale = 1.0;
//     }

//     // Sparkle generation
//     if (_random.nextDouble() < 0.1) {
//       _sparkles.add(_Sparkle(
//         x: (_random.nextDouble() - 0.5) * radius * 2,
//         y: (_random.nextDouble() - 0.5) * radius * 2,
//         size: _random.nextDouble() * 3 + 1,
//         color: Colors.white,
//       ));
//     }

//     // Update sparkles (fade out)
//     _sparkles.removeWhere((s) => s.opacity <= 0);
//     for (final sparkle in _sparkles) {
//       sparkle.opacity -= dt * 2;
//     }
//   }

//   void updateTime(double time) {
//     timeLeft = max(time, 0);
//   }
// }

// class _Sparkle {
//   double x, y, size, opacity;
//   Paint paint;

//   _Sparkle({
//     required this.x,
//     required this.y,
//     required this.size,
//     required Color color,
//   })  : opacity = 1.0,
//         paint = Paint()..color = color;
// }
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class TimerCircle extends PositionComponent {
  final double duration;
  double timeLeft;
  final double radius;
  final Random _random = Random();

  late Paint _circlePaint;
  late TextPaint _textPaint;

  // Sparkles list (x, y, lifetime)
  //final List<_Sparkle> _sparkles = [];

  TimerCircle({
    required Vector2 position,
    required this.duration,
    this.radius = 40,
  })  : timeLeft = duration,
        super(position: position, anchor: Anchor.center) {
    _circlePaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.pink,
          Colors.orange,
          Colors.yellow,
          Colors.green,
          Colors.blue,
          Colors.purple
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromCircle(center: Offset.zero, radius: radius));

    _textPaint = TextPaint(
      style: const TextStyle(
        fontSize: 28,
        color: Colors.white,
        fontWeight: FontWeight.w900,
      ),
    );
  }

  @override
  void render(Canvas canvas) {
    // Glow effect
    canvas.drawCircle(
      Offset.zero,
      radius + 6,
      Paint()..color = Colors.yellow.withOpacity(0.4),
    );

    // Main colorful circle
    canvas.drawCircle(Offset.zero, radius, _circlePaint);

    // White progress arc
    double progress = timeLeft / duration;
    Paint progressPaint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.fill;
    canvas.drawArc(
      Rect.fromCircle(center: Offset.zero, radius: radius),
      -pi / 2,
      2 * pi * progress,
      true,
      progressPaint,
    );

    // Face expression changes
    String faceEmoji = timeLeft > duration / 2
        ? "😊"
        : (timeLeft > duration / 4 ? "😯" : "😱");

    // Emoji
    TextPaint emojiPaint = TextPaint(
      style: const TextStyle(fontSize: 22),
    );
    emojiPaint.render(
        canvas, faceEmoji, Vector2(0, radius / 2), anchor: Anchor.center);

    // Time text
    _textPaint.render(
      canvas,
      timeLeft.ceil().toString(),
      Vector2.zero(),
      anchor: Anchor.center,
    );

    // Draw sparkles
    // for (final sparkle in _sparkles) {
    //   sparkle.paint.color =
    //       sparkle.paint.color.withOpacity(sparkle.opacity);
    //   canvas.drawCircle(
    //       Offset(sparkle.x, sparkle.y), sparkle.size, sparkle.paint);
    // }
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Sparkle generation
    if (_random.nextDouble() < 0.1) {
      // _sparkles.add(_Sparkle(
      //   x: (_random.nextDouble() - 0.5) * radius * 2,
      //   y: (_random.nextDouble() - 0.5) * radius * 2,
      //   size: _random.nextDouble() * 3 + 1,
      //   color: Colors.white,
      // ));
    }

    // Update sparkles (fade out)
    // _sparkles.removeWhere((s) => s.opacity <= 0);
    // for (final sparkle in _sparkles) {
    //   sparkle.opacity -= dt * 2;
    // }
  }

  void updateTime(double time) {
    timeLeft = max(time, 0);
  }
}

class _Sparkle {
  double x, y, size, opacity;
  Paint paint;

  _Sparkle({
    required this.x,
    required this.y,
    required this.size,
    required Color color,
  })  : opacity = 1.0,
        paint = Paint()..color = color;
}