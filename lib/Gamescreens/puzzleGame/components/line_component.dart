import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../match_game.dart';

class LineComponent extends ShapeComponent {
  final int startId;
  final int endId;
  final bool isCorrect;
  Vector2 start;
  Vector2 end;
  final MatchGame game;
  bool isFinal = false;

  LineComponent({
    required this.startId,
    required this.endId,
    required this.isCorrect,
    required this.game,
  }) : start = game.itemPositions[startId]!,
       end = game.itemPositions[endId]!,
       super(
         paint:
             Paint()
               ..strokeWidth = game.size.y * 0.007
               ..style = PaintingStyle.stroke,
       );

  @override
  void render(Canvas canvas) {
    paint.color =
        isFinal
            ? (isCorrect ? const Color(0xFF00FF00) : const Color(0xFFFF0000))
            : const Color(0xFF00FF00);
    final startComponent = game.itemComponents[startId]!;
    final endComponent = game.itemComponents[endId]!;

    final startRect = Rect.fromCenter(
      center: startComponent.position.toOffset(),
      width: startComponent.size.x,
      height: startComponent.size.y,
    );
    final endRect = Rect.fromCenter(
      center: endComponent.position.toOffset(),
      width: endComponent.size.x,
      height: endComponent.size.y,
    );

    final dx = endRect.center.dx - startRect.center.dx;
    final dy = endRect.center.dy - startRect.center.dy;
    final distance = math.sqrt(dx * dx + dy * dy);

    final startX =
        startRect.center.dx + (dx / distance) * (startRect.width / 2);
    final startY =
        startRect.center.dy + (dy / distance) * (startRect.height / 2);
    final endX = endRect.center.dx - (dx / distance) * (endRect.width / 2);
    final endY = endRect.center.dy - (dy / distance) * (endRect.height / 2);

    canvas.drawLine(Offset(startX, startY), Offset(endX, endY), paint);
  }

  void updatePositions(Vector2 newStart, Vector2 newEnd) {
    start = newStart;
    end = newEnd;
  }
}