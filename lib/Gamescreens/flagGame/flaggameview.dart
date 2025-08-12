import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../../Screens/homepage.dart';
import '../flagGame/flag.dart';
import 'popupscreen.dart';

class Flaggameview extends StatefulWidget {
  const Flaggameview({super.key});

  @override
  State<Flaggameview> createState() => _FlaggameviewState();
}

class _FlaggameviewState extends State<Flaggameview> {
  void onBack() {
  Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => Homepage()),
            );
  }

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
       
        body: GameWidget.controlled(
          gameFactory: () => FlagGame(onBack:onBack ),
          overlayBuilderMap: {
    'SettingsOverlay': (context, FlagGame game) {
      return SettingsPopup(game: game, );
    },} ,
        ),
      ),
    );
  }
}