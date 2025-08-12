import 'package:flutter/material.dart';
import '../match_game.dart';

class WinOverlay extends StatelessWidget {
  final MatchGame game;

  const WinOverlay({super.key, required this.game});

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

    return Center(
      child: Container(
        padding: EdgeInsets.all(game.size.y * 0.02),
        decoration: BoxDecoration(
          color: Colors.green[100]?.withOpacity(0.9),
          borderRadius: BorderRadius.circular(game.size.y * 0.015),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Level Completed..',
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
            SizedBox(height: game.size.y * 0.015),
            if (!game.isCelebrating)
              ElevatedButton(
                onPressed: () {
                  game.overlays.remove('win');
                  game.loadNextLevel();
                },
                child: Text(
                  'Continue',
                  style: TextStyle(fontSize: game.size.y * 0.025),
                ),
              ),
          ],
        ),
      ),
    );
  }
}