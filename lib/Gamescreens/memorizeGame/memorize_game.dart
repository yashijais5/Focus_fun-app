import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/components/overelay_component.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/components/resultscreen.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/components/views/popup_screen.dart';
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
    required this.allLevels,
  }) : super(key: key);

  @override
  State<MemorizeGame> createState() => _MemorizeGameState();
}

class _MemorizeGameState extends State<MemorizeGame> {
  late MemoryGame memoryGame;

  void onBackToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => Homepage()),
    );
  }

  void onLevelComplete(int correct, int wrong) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => MemoryGameResultScreen(
        correctCount: correct,
        wrongCount: wrong,
        totalStars: correct, 
        timeTaken: 60, 

        // ✅ Proper retry: reload the game widget
        onRetry: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => MemorizeGame(
                controller: widget.controller,
                allLevels: widget.allLevels,
              ),
            ),
          );
        },

        // ✅ Home
        onHome: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => Homepage()),
            (route) => false,
          );
        },
      ),
    ),
  );
}

  @override
  void initState() {
    super.initState();
    final int safeLevelIndex =
        widget.controller.currentLevel.clamp(0, widget.allLevels.length - 1);
    final currentLevel = widget.allLevels[safeLevelIndex];

    memoryGame = MemoryGame(
      [currentLevel],
      onBackToHome,
      widget.controller,
      onLevelComplete, // ✅ Pass the callback here
    );
  }

  @override
  Widget build(BuildContext context) {
    memoryGame.setContext(context); // Set context for dialogs

    return SafeArea(
      child: GameWidget(
        game: memoryGame,
        overlayBuilderMap: {
          'SettingsOverlay': (context, MemoryGame game) {
            return SettingsPopup(game: game);
          },
          'RightAnswerOverlay': (context, MemoryGame game) =>
              RightAnswerOverlay(onNext: game.onOverlayNext),
          'WrongAnswerOverlay': (context, MemoryGame game) =>
              WrongAnswerOverlay(
                onNext: game.onOverlayNext,
                onRetry: game.onOverlayRetry,
              ),
          'TimesUpOverlay': (context, MemoryGame game) => TimesUpOverlay(
                onNext: game.onOverlayNext,
                onRetry: game.onOverlayRetry,
              ),
          'FeedbackOverlay': (context, MemoryGame game) => FeedbackOverlay1(
                score: game.correctCount,
                onNext: game.onOverlayNextRound,
                onRetry: game.onOverlayRetry,
              ),
        },
      ),
    );
  }
}
