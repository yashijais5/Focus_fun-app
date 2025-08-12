import 'package:flutter/material.dart';
import 'package:focus_fun_app/screens/homepage.dart';
import '../match_game.dart';

class AllCompleteOverlay extends StatelessWidget {
  final MatchGame game;

  const AllCompleteOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(game.size.y * 0.035),
        decoration: BoxDecoration(
          color: Colors.blue[100]?.withOpacity(0.9),
          borderRadius: BorderRadius.circular(game.size.y * 0.015),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'All Levels Complete!',
              style: TextStyle(
                fontSize: game.size.y * 0.04,
                color: Colors.black,
              ),
            ),
            SizedBox(height: game.size.y * 0.015),
            ElevatedButton(
              onPressed: () {
                game.overlays.remove('allComplete');
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Homepage()),
                );
              },
              child: Text(
                'Go to Lobby',
                style: TextStyle(fontSize: game.size.y * 0.025),
              ),
            ),
          ],
        ),
      ),
    );
  }
}