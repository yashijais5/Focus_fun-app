import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'models/memory_game.dart';
//import '/Gamescreens/memorizeGame/controllers/loader.dart';
import '/Gamescreens/memorizeGame/controllers/memory_game_controller.dart';
//import '/Gamescreens/memorizeGame/home_screen.dart';
//import '/Gamescreens/memorizeGame/controllers/loader.dart';
import '/Gamescreens/memorizeGame/memory_game.dart';
import '/screens/homepage.dart';

class MemorizeGame extends StatefulWidget {
  final GameProgressController controller;
   final List<GameLevel> allLevels;
  const MemorizeGame({
    Key? key,
    required this.controller,
    required this.allLevels
  }) : super(key: key);

  @override
  State<MemorizeGame> createState() => _MemorizeGameState();
}

class _MemorizeGameState extends State<MemorizeGame> {
  late final VoidCallback onBackToHome;

  @override
  Widget build(BuildContext context) {
     final controller = widget.controller;

  // Safety check to avoid out of range
  final int safeLevelIndex = controller.currentLevel.clamp(0, widget.allLevels.length - 1);
  final currentLevel = widget.allLevels[safeLevelIndex];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) {
          void onBackToHome() {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => Homepage()),
            );
          }

          return GameWidget(
            game: MemoryGame(
              [currentLevel],
              onBackToHome,
              controller,
            ),
          );
        },
      ),
    );
  }
}