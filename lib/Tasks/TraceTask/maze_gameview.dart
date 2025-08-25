// import 'package:flutter/material.dart';
// import 'package:flame/game.dart';
// import 'package:focus_fun_app/Tasks/TraceTask/maze.dart';

// //import 'maze.dart';
// //import 'package:flutter_application_12/new%20game/new.dart';


// class GamePage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final mazeGame = MazeGame();

//     return Scaffold(
//       body: GameWidget(
//         game: mazeGame,
//         overlayBuilderMap: {
//           // HUD overlay with hint + regenerate buttons
//           'hud': (ctx, game) {
//             final MazeGame g = mazeGame;
//             return SafeArea(
//               child: Stack(
//                 children: [
//                   // Top-right buttons
//                  Positioned(
  
//   child: Column(
//     children: [
//        const Text(
//         'Maze Game',  // Change this to your actual title
//         style: TextStyle(
//           fontSize: 24,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//       const SizedBox(height: 20),
         
//       const SizedBox(height: 70), // Space between level and buttons
//       Center(  // Center the Row
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,  // Ensure buttons are centered within the Row
//           children: [
//             ElevatedButton(
//               onPressed: () => g.restartLevel(),
//               child: const Text('Restart Level'),
//             ),
//             const SizedBox(width: 12),
//             ElevatedButton(
//               onPressed: () => g.nextLevel(),
//               style: ElevatedButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//               ),
//               child: const Text('Next Level'),
//             ),
//           ],
//         ),
//       ),
//     ],
//   ),
//                  )
//                 ]
//               )
//               );
//           }}
//               ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flame/game.dart';
import 'package:focus_fun_app/Tasks/TraceTask/maze.dart';


class GamePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final mazeGame = MazeGame();

    return Scaffold(
      body: GameWidget(
        game: mazeGame,
        overlayBuilderMap: {
          // HUD overlay with hint + regenerate buttons
          'hud': (ctx, game) {
            final MazeGame g = mazeGame;
            return SafeArea(
              child: Stack(
                children: [
                  // Top-right buttons
                 Positioned(
  
  child: Column(
    children: [
       const Text(
        'Maze Game',  // Change this to your actual title
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 20),
         
      const SizedBox(height: 70), // Space between level and buttons
      Center(  // Center the Row
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,  // Ensure buttons are centered within the Row
          children: [
            ElevatedButton(
              onPressed: () => g.restartLevel(),
              child: const Text('Restart Level'),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () => g.nextLevel(),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Next Level'),
            ),
          ],
        ),
      ),
    ],
  ),
)



                ],
              ),
            );
          },

          // congrats overlay (center)
          'congrats': (ctx, game) {
            return Center(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.25), blurRadius: 10)],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text('🎉 Well done!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('Great job — next maze incoming!', textAlign: TextAlign.center),
                  ],
                ),
              ),
            );
          },

          // completed overlay when looping
          'completed': (ctx, game) {
            return Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text('You completed all levels!\nRestarting...', textAlign: TextAlign.center),
              ),
            );
          },

          // optional hintActive overlay (not required visually)
          'hintActive': (ctx, game) {
            return const SizedBox.shrink();
          },
        },
        initialActiveOverlays: const ['hud'],
      ),
    );
}
}