import 'package:flame/game.dart';
import 'package:flutter/material.dart';
//import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/win_overlay.dart';
//import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/win_overlay.dart';
import '../../Screens/homepage.dart';
import '../flagGame/flag.dart';
//import '../puzzleGame/overlayes/lose_overlay.dart';
import 'flaggame_overlay.dart';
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
    },
    'FeedbackOverlay': (context, FlagGame game) => FeedbackOverlay1(
  onRetry: () {
    game.overlays.remove('FeedbackOverlay');   // ✅ Close overlay
    game.loadFlag(game.currentFlagIndex);
    game.resumeEngine();
  },
  onNext: () {
    game.overlays.remove('FeedbackOverlay');   // ✅ Close overlay
    game.currentFlagIndex = (game.currentFlagIndex + 1) % game.allFlags.length;
    game.loadFlag(game.currentFlagIndex);
    game.resumeEngine();
  },
  score: 0,
),
'TimesUpOverlay': (context, FlagGame game) => TimesUpOverlay(
  onRetry: () {
    game.overlays.remove('TimesUpOverlay');   // ✅ Close overlay
    game.loadFlag(game.currentFlagIndex);
    game.resumeEngine();
  },
  onNext: () {
    game.overlays.remove('TimesUpOverlay');   // ✅ Close overlay
    game.currentFlagIndex = (game.currentFlagIndex + 1) % game.allFlags.length;
    game.loadFlag(game.currentFlagIndex);
    game.resumeEngine();
  },
),
    'WinOverlay': (context, FlagGame game) => RightAnswerOverlay(
  onNext: () {
    game.overlays.remove('WinOverlay');   // ✅ Close overlay
    game.currentFlagIndex = (game.currentFlagIndex + 1) % game.allFlags.length;
    game.loadFlag(game.currentFlagIndex);
    game.resumeEngine();
  },
),
   'LoseOverlay': (context, FlagGame game) => WrongAnswerOverlay(
  onRetry: () {
    game.overlays.remove('LoseOverlay');   // ✅ Close overlay
    game.loadFlag(game.currentFlagIndex);
    game.resumeEngine();
  },
  onNext: () {
    game.overlays.remove('LoseOverlay');   // ✅ Close overlay
    game.currentFlagIndex = (game.currentFlagIndex + 1) % game.allFlags.length;
    game.loadFlag(game.currentFlagIndex);
    game.resumeEngine();
  },
),
    } ,
        ),
      ),
    );
  }
}