import 'package:flame/game.dart';
import 'package:flutter/material.dart';
//import 'package:flutter/services.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/match_game.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false, // Prevent content behind app bar
      body: SafeArea(child: GameWidget(game: MatchGame(),
     
      )),
    );
  }
}
