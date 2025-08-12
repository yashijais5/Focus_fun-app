//import 'package:flame/components.dart'; // for Vector2
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../models/level_data.dart';
import 'grid_component.dart';

class QuickCountGame extends FlameGame {
  final LevelData levelData;

  QuickCountGame(this.levelData);

  @override
  Future<void> onLoad() async {
    super.onLoad();
    add(GridComponent(levelData));
  }

  @override
  void render(Canvas canvas) {
    // Paint the background based on the level
    canvas.drawRect(
      canvasSize.toRect(),
      Paint()..color = HexColor(levelData.backgroundColor),
    );
    super.render(canvas);
  }
}

// Helper function to convert hex color strings to Color
Color HexColor(String hexColor) {
  hexColor = hexColor.replaceAll("#", "");
  return Color(int.parse("FF$hexColor", radix: 16));
}
