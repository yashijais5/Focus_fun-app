
// import 'package:shared_preferences/shared_preferences.dart';

// class GameFlowManager {
//   static const List<String> defaultGames = [
//     'quiz',
//     'memory',
//     'bubble',
//     'connect_puzzle',
//     'drag',
//     'arrow',
//     'flag'
//   ];

//   List<String> selectedGames;
//   int currentIndex = 0;

//   GameFlowManager({this.selectedGames = defaultGames});

//   Future<void> saveProgress() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setInt('currentGameIndex', currentIndex);
//   }

//   Future<void> loadProgress() async {
//     final prefs = await SharedPreferences.getInstance();
//     currentIndex = prefs.getInt('currentGameIndex') ?? 0;
//   }

//   String get currentGame => selectedGames[currentIndex];

//   bool get hasNext => currentIndex < selectedGames.length - 1;

//   void goToNextGame() {
//     if (hasNext) {
//       currentIndex++;
//     } else {
//       currentIndex = 0; // restart from beginning if needed
//     }
//     saveProgress();
//   }

//   void reset() {
//     currentIndex = 0;
//     saveProgress();
//   }
// }
import 'package:flutter/material.dart';
import 'package:focus_fun_app/screens/homepage.dart';

import 'game_runner.dart';

class GameLoopRunner extends StatefulWidget {
  final List<String> games;
  final int durationSeconds; // per-game
  const GameLoopRunner({super.key, required this.games, required this.durationSeconds});

  @override
  State<GameLoopRunner> createState() => _GameLoopRunnerState();
}

class _GameLoopRunnerState extends State<GameLoopRunner> {
  int currentIndex = 0;
  bool stopped = false;

  void onGameEnd() {
    if (stopped) return;
    // move to next game or finish
    setState(() => currentIndex++);
    if (currentIndex >= widget.games.length) {
      // loop finished: go back to home
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const Homepage()),
        (route) => false,
      );
    }
    // else rebuild to show next game (GameRunner will be rebuilt with new game)
  }

  void stopLoopAndReturnHome() {
    setState(() => stopped = true);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const Homepage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (currentIndex >= widget.games.length) {
      // safety: if finished, return an empty container (shouldn't happen often)
      return Scaffold(body: Center(child: Text('All done — returning home...')));
    }

    final String gameName = widget.games[currentIndex];
    final Duration duration = Duration(seconds: widget.durationSeconds);

    return Scaffold(
      appBar: AppBar(
        title: Text('Playing: ${gameName.toUpperCase()} (${currentIndex + 1}/${widget.games.length})'),
        actions: [
          IconButton(
            tooltip: 'Stop loop and go home',
            icon: const Icon(Icons.stop_circle_outlined),
            onPressed: stopLoopAndReturnHome,
          ),
        ],
      ),
      body: GameRunner(
        gameName: gameName,
        duration: duration,
        onGameEnd: onGameEnd,
      ),
    );
  }
}