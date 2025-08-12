import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../models/level_data.dart';
import '../game/quick_count_game.dart';
import '../utils/hex_color.dart';

class GameScreen extends StatelessWidget {
  final LevelData levelData;

  const GameScreen({super.key, required this.levelData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: levelData.backgroundColor.toColor(),
      appBar: AppBar(title: Text('Level ${levelData.level}')),
      body: GameWidget(game: QuickCountGame(levelData)),
    );
  }
}
