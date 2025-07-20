import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../flagGame/flag.dart';

class Flaggameview extends StatelessWidget {
  const Flaggameview({super.key});


  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
       
        body: GameWidget.controlled(
          gameFactory: () => FlagGame(),
        ),
      ),
    );
  }
}