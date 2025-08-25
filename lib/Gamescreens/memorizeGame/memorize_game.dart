import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/components/overelay_component.dart';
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
    required this.allLevels
  }) : super(key: key);

  @override
  State<MemorizeGame> createState() => _MemorizeGameState();
}

class _MemorizeGameState extends State<MemorizeGame> {
  //late final VoidCallback onBackToHome;
    void onBackToHome() {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => Homepage()),
            );
          }

  @override
  Widget build(BuildContext context) {
     final controller = widget.controller;
     
  // Safety check to avoid out of range
  final int safeLevelIndex = controller.currentLevel.clamp(0, widget.allLevels.length - 1);
  final currentLevel = widget.allLevels[safeLevelIndex];
    final memoryGame = MemoryGame(
    [currentLevel],
    onBackToHome,
    controller,
  );

  // ✅ Set context so it can show dialogs
  memoryGame.setContext(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: 

           SafeArea(
             child: GameWidget(
              game: MemoryGame(
                [currentLevel],
                onBackToHome,
                controller,
             
                
              ),
               overlayBuilderMap: {
                 'SettingsOverlay': (context, MemoryGame game) {
                   return SettingsPopup(game: game ,);
                 },
                 'RightAnswerOverlay': (context, MemoryGame game) => RightAnswerOverlay(
               onNext: game.onOverlayNext, // go to next target
             ),
             
             'WrongAnswerOverlay': (context, MemoryGame game) => WrongAnswerOverlay(
               onNext: game.onOverlayNext,       // skip to next target
               onRetry: game.onOverlayRetry,     // replay round
             ),
             
             'TimesUpOverlay': (context, MemoryGame game) => TimesUpOverlay(
               onNext: game.onOverlayNext,       // skip to next target
               onRetry: game.onOverlayRetry,     // replay round
             ),
             
             'FeedbackOverlay': (context, MemoryGame game) => FeedbackOverlay1(
               score: game.correctCount,         // or pass both correct/wrong if your UI supports it
               onNext: game.onOverlayNextRound,  // advance to next round
               onRetry: game.onOverlayRetry,     // replay round
             ), 
             
                 }
                       ),
           )
        
      );
    
  }
}