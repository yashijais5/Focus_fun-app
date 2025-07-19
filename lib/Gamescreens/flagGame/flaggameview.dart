import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:task_1/Gamescreens/flagGmae/flag.dart';

class Flaggameview extends StatelessWidget {
  const Flaggameview({super.key});


  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        body: GameWidget.controlled(
          gameFactory: () => FlagGame(),
        ),
      ),
    );
  }
}