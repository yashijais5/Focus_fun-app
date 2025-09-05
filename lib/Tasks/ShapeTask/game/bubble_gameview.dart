import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_game.dart';
import 'package:focus_fun_app/screens/homepage.dart';

import 'bubble_gameoverelay.dart';
import 'bubble_hud.dart';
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
    'SettingsOverlay': (context, BubbleGame game) =>SettingsPopup(game: game
    
    ),
     'GameOverOverlay': (context,BubbleGame game) => GameOverOverlay(
              onRestart: () {
                game.resumeEngine();
                game.startLevel();
                game.overlays.remove('GameOverOverlay');
              },

               onNext: () {
          game.overlays.remove('GameOverOverlay');
          game.resumeEngine();
          game.startLevel();
        },
            ),
        'WinOverlay': (context,BubbleGame game) => WinOverlay(
              onRestart: () {
                game.resumeEngine();
                game.startLevel();
                game.overlays.remove('WinOverlay');
              },
            ),
    "HintOverlay": (context,BubbleGame  game) {
  return HintOverlay(
    hintText: game.currentLevel.hint!,
    onClose: () { game.resumeEngine();
      game.overlays.remove("HintOverlay");
    },
  );
},

  // ✅ Correct InstructionOverlay
            "InstructionOverlay": (context, BubbleGame game) {
              return InstructionOverlay(
                message: "Instruction: ${game.currentLevel.instruction}",
                onOk: () {
                   game.resumeEngine();                  // ▶ Resume game
      game.countdownTimer.start();          // ⏱ Start timer
      game.spawnBubbles();                  // 🎈 Spawn bubbles
      game.overlays.remove("InstructionOverlay");
      // game.overlays.add("HudOverlay");
                },
              );
            },
            'HudOverlay': (context, BubbleGame game) {
  return GameHud(
  score: game.score,
  level: 1,
  );
},
    } ,

    
        ),
      ),
    );
  }
}