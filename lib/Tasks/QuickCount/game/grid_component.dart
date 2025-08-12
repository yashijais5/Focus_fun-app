import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../models/level_data.dart';

class GridComponent extends PositionComponent with HasGameRef {
  final LevelData data;

  GridComponent(this.data);

  @override
  Future<void> onLoad() async {
    super.onLoad();
    
    size = gameRef.size;

    final gridSize = data.gridSize;
    final padding = 10.0;

    final cellWidth = (gameRef.size.x - (padding * (gridSize + 1))) / gridSize;
    final cellHeight = (gameRef.size.y - (padding * (gridSize + 1))) / gridSize;

    final numberCount = data.numberCount;
    final numbers = List.generate(numberCount, (_) => Random().nextInt(data.maxNumber) + 1);

    List<TextComponent> cells = [];

    for (int i = 0; i < gridSize * gridSize; i++) {
      final row = i ~/ gridSize;
      final col = i % gridSize;

      final number = i < numbers.length ? numbers[i].toString() : '';

      final textComponent = TextComponent(
        text: number,
        position: Vector2(
          padding + col * (cellWidth + padding),
          padding + row * (cellHeight + padding),
        ),
        textRenderer: TextPaint(
          style: TextStyle(
            fontSize: min(cellWidth, cellHeight) / 2,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF000000),
          ),
        ),
      );

      cells.add(textComponent);
    }

    addAll(cells);

    // Hide numbers after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      for (var child in children.whereType<TextComponent>()) {
        child.text = '?';
      }
    });
  }
}

