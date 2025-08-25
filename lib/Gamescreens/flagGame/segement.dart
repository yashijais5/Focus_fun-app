// import 'dart:math' as math;
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flutter/material.dart';
// import 'flag.dart';
// import 'segment_moduel.dart';



// class SegmentComponent extends PositionComponent
//     with TapCallbacks, HasGameRef<FlagGame> {
//   final Segment segment;
//   final Color correctColor;
//   final String? logoPath;
//   final Color Function() onColorFill;
//   final VoidCallback onTapCallback;

//   late final Paint _paint;
//   late final Paint outlinePaint;

//   Color originalColor = const Color(0xFFCCCCCC); // for restoring after hint
//   bool isShowingHint = false;

//   SegmentComponent({
//     required this.segment,
//     required this.correctColor,
//     required Color initialColor,
//     required this.onColorFill,
//     required this.onTapCallback,
//     this.logoPath,
//   }) {
//     _paint = Paint()..color = initialColor;
//     originalColor = initialColor;

//     outlinePaint = Paint()
//       ..color = Colors.black
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 2.0;

//     // Set size and position
//     if (segment.shape == 'rectangle') {
//       size = Vector2(segment.width!, segment.height!);
//       position = Vector2(segment.x!, segment.y!);
//     } else if (segment.shape == 'circle' || segment.shape == 'star') {
//       final diameter = segment.r! * 2;
//       size = Vector2(diameter, diameter);
//       position = Vector2(segment.cx! - segment.r!, segment.cy! - segment.r!);
//     }

//     anchor = Anchor.topLeft;
//   }

//   @override
//   Future<void> onLoad() async {
//     super.onLoad();
//     if (logoPath != null) {
//       final sprite = await Sprite.load(logoPath!);
//       final logo = SpriteComponent(
//         sprite: sprite,
//         size: size * 0.8,
//         position: size * 0.1,
//       );
//       add(logo);
//     }
//   }

//   @override
//   void onTapDown(TapDownEvent event) {
//     // ✅ Prevent interaction if time is up or flag is completed
//     if (!gameRef.isInteractive) return;

//     if (logoPath == null && !isShowingHint) {
//       originalColor = onColorFill(); // store color
//       _paint.color = originalColor;
//       onTapCallback();
//     }
//   }

//   /// Temporarily show correct color for 2 seconds, then revert to original
//   void showHintTemporarily() {
//     if (logoPath != null || isShowingHint) return;

//     isShowingHint = true;
//     final previousColor = _paint.color;
//     _paint.color = correctColor;

//     Future.delayed(const Duration(seconds: 2), () {
//       _paint.color = originalColor; // revert to previous color
//       isShowingHint = false;
//     });
//   }

//   bool isCorrect() {
//     if (logoPath != null) return true;
//     return _paint.color.value == correctColor.value;
//   }

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);

//     if (segment.shape == 'rectangle') {
//       final rect = size.toRect();
//       canvas.drawRect(rect, _paint);
//       if (!isCorrect()) canvas.drawRect(rect, outlinePaint);

//     } else if (segment.shape == 'circle') {
//       final center = Offset(size.x / 2, size.y / 2);
//       final radius = size.x / 2;
//       canvas.drawCircle(center, radius, _paint);
//       if (!isCorrect()) canvas.drawCircle(center, radius, outlinePaint);

//     } else if (segment.shape == 'star') {
//       final rect = size.toRect();
//       final starPath = createStarPath(rect.center, size.x / 2, 5);
//       canvas.drawPath(starPath, _paint);
//       if (!isCorrect()) canvas.drawPath(starPath, outlinePaint);
//     }
//   }

//   /// Helper to draw a 5-point star
//   Path createStarPath(Offset center, double radius, int points) {
//     final path = Path();
//     final angle = (2 * math.pi) / points;
//     final halfAngle = angle / 2.0;

//     for (int i = 0; i <= points; i++) {
//       final outerX = center.dx + radius * math.cos(i * angle);
//       final outerY = center.dy + radius * math.sin(i * angle);
//       final innerX = center.dx + (radius / 2) * math.cos(i * angle + halfAngle);
//       final innerY = center.dy + (radius / 2) * math.sin(i * angle + halfAngle);

//       if (i == 0) {
//         path.moveTo(outerX, outerY);
//       } else {
//         path.lineTo(outerX, outerY);
//       }
//       path.lineTo(innerX, innerY);
//     }

//     path.close();
//     return path;
//   }
// }

import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/Gamescreens/flagGame/flag.dart';
import 'package:focus_fun_app/Gamescreens/flagGame/segment_moduel.dart';




class SegmentComponent extends PositionComponent
    with TapCallbacks, HasGameRef<FlagGame> {
  final Segment segment;
  final Color correctColor;
  final String? logoPath;
  final Color Function() onColorFill;
  final VoidCallback onTapCallback;

  late final Paint _paint;
  late final Paint outlinePaint;
  static const Color emptyColor = Color(0xFFCCCCCC);

Color currentColor;
  Color originalColor = const Color(0xFFCCCCCC); // for restoring after hint
  bool isShowingHint = false;

  SegmentComponent({
  required this.segment,
  required this.correctColor,
  required Color initialColor,
  required this.onColorFill,
  required this.onTapCallback,
  this.logoPath,
}) : currentColor = initialColor {
  _paint = Paint()..color = initialColor;
  outlinePaint = Paint()
    ..color = Colors.black
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.0;


    // Set size and position
    if (segment.shape == 'rectangle') {
      size = Vector2(segment.width!, segment.height!);
      position = Vector2(segment.x!, segment.y!);
    } else if (segment.shape == 'circle' || segment.shape == 'star') {
      final diameter = segment.r! * 2;
      size = Vector2(diameter, diameter);
      position = Vector2(segment.cx! - segment.r!, segment.cy! - segment.r!);
    }

    anchor = Anchor.topLeft;
  }

  @override
  Future<void> onLoad() async {
    super.onLoad();
    if (logoPath != null) {
      final sprite = await Sprite.load(logoPath!);
      final logo = SpriteComponent(
        sprite: sprite,
        size: size * 0.8,
        position: size * 0.1,
      );
      add(logo);
    }
  }

  @override
void onTapDown(TapDownEvent event) {
  if (!gameRef.isInteractive) return;

  if (logoPath == null && !isShowingHint) {
    currentColor = onColorFill(); // store selected
    _paint.color = currentColor;
    onTapCallback();
  }
}

  /// Temporarily show correct color for 2 seconds, then revert to original
  void showHintTemporarily() {
    if (logoPath != null || isShowingHint) return;

    isShowingHint = true;
    
    _paint.color = correctColor;

    Future.delayed(const Duration(seconds: 2), () {
      _paint.color = originalColor; // revert to previous color
      isShowingHint = false;
    });
  }

  bool isCorrect() {
    if (logoPath != null) return true;
    return _paint.color.value == correctColor.value;
  }
   bool get isFilled => _paint.color.value != emptyColor.value;
  @override
  void render(Canvas canvas) {
    super.render(canvas);

    if (segment.shape == 'rectangle') {
      final rect = size.toRect();
      canvas.drawRect(rect, _paint);
      if (!isCorrect()) canvas.drawRect(rect, outlinePaint);

    } else if (segment.shape == 'circle') {
      final center = Offset(size.x / 2, size.y / 2);
      final radius = size.x / 2;
      canvas.drawCircle(center, radius, _paint);
      if (!isCorrect()) canvas.drawCircle(center, radius, outlinePaint);

    } else if (segment.shape == 'star') {
      final rect = size.toRect();
      final starPath = createStarPath(rect.center, size.x / 2, 5);
      canvas.drawPath(starPath, _paint);
      if (!isCorrect()) canvas.drawPath(starPath, outlinePaint);
    }
  }

  /// Helper to draw a 5-point star
  Path createStarPath(Offset center, double radius, int points) {
    final path = Path();
    final angle = (2 * math.pi) / points;
    final halfAngle = angle / 2.0;

    for (int i = 0; i <= points; i++) {
      final outerX = center.dx + radius * math.cos(i * angle);
      final outerY = center.dy + radius * math.sin(i * angle);
      final innerX = center.dx + (radius / 2) * math.cos(i * angle + halfAngle);
      final innerY = center.dy + (radius / 2) * math.sin(i * angle + halfAngle);

      if (i == 0) {
        path.moveTo(outerX, outerY);
      } else {
        path.lineTo(outerX, outerY);
      }
      path.lineTo(innerX, innerY);
    }

    path.close();
    return path;
  }
}