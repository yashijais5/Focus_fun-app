import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_game.dart';
import 'package:focus_fun_app/screens/homepage.dart';

import 'bubble_popup.dart';

class BubbleGameview extends StatelessWidget {
  const BubbleGameview({super.key});

  @override
  Widget build(BuildContext context) {
    void onBackToHome() {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => Homepage()),
            );
          }
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
       
        body: GameWidget.controlled(
          gameFactory: () =>BubbleGame(onBackToHome ),
          overlayBuilderMap: {
    'SettingsOverlay': (context, BubbleGame game) {
      return SettingsPopup(game: game);
    },} ,
        ),
      ),
    );
  }
}