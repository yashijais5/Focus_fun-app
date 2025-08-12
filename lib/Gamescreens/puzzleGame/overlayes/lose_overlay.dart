import 'package:flutter/material.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/components/line_component.dart';
import '../match_game.dart';

class LoseOverlay extends StatelessWidget {
  final MatchGame game;

  const LoseOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    final correctCount =
        game.userConnections.where((pair) {
          final pairKey = game.pairKey(pair.$1, pair.$2);
          final correctKey = game.correctConnections
              .map((c) => game.pairKey(c.from, c.to))
              .contains(pairKey);
          return correctKey;
        }).length;
    final totalConnections = game.correctConnections.length;
    final wrongCount = totalConnections - correctCount;
    final isTimeUp = game.remainingTime <= 0;

    return Center(
      child: Container(
        padding: EdgeInsets.all(game.size.y * 0.035),
        decoration: BoxDecoration(
          color: Colors.white70,
          borderRadius: BorderRadius.circular(game.size.y * 0.015),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isTimeUp ? 'Time\'s Up' : 'Wrong Connection',
              style: TextStyle(
                fontSize: game.size.y * 0.04,
                color: Colors.black,
              ),
            ),
            SizedBox(height: game.size.y * 0.015),
            Text(
              'Correct: $correctCount/$totalConnections',
              style: TextStyle(
                fontSize: game.size.y * 0.03,
                color: Colors.green,
              ),
            ),
            Text(
              'Wrong: $wrongCount',
              style: TextStyle(fontSize: game.size.y * 0.03, color: Colors.red),
            ),
            SizedBox(height: game.size.y * 0.015),
            ElevatedButton(
              onPressed: () {
                game.overlays.remove('lose');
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