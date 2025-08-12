import 'package:flutter/material.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/components/line_component.dart';
import '../match_game.dart';

class LimitOverOverlay extends StatelessWidget {
  final MatchGame game;

  const LimitOverOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(game.size.y * 0.035),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 223, 205, 207),
          borderRadius: BorderRadius.circular(game.size.y * 0.015),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Limit Over',
              style: TextStyle(
                fontSize: game.size.y * 0.04,
                color: Colors.black,
              ),
            ),
            SizedBox(height: game.size.y * 0.015),
            ElevatedButton(
              onPressed: () {
                game.overlays.remove('limitOver');
                game.userConnections.clear();
                game.lineComponents.clear();
                game.removeAll(game.children.whereType<LineComponent>());
                game.remainingTime = game.maxTime;
                game.isTimerRunning = true;
                game.onLoad();
              },
              child: Text(
                'Restart',
                style: TextStyle(fontSize: game.size.y * 0.025),
              ),
            ),
          ],
        ),
      ),
    );
  }
}