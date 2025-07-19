import 'package:flutter/material.dart';
import 'package:task_1/Gamescreens/memorizeGame/components/views/memory_game.dart';
import 'package:task_1/Gamescreens/memorizeGame/controllers/memory_game_controller.dart';
import 'package:task_1/Gamescreens/memorizeGame/memorize_game.dart';
import 'package:task_1/screens/homepage.dart';
//import 'package:task_1/controller/game_progress_controller.dart';
//import 'package:task_1/models/game_level.dart';
//import 'package:task_1/homepage.dart';

class LevelsScreen extends StatefulWidget {
  final List<GameLevel> allLevels;

  const LevelsScreen({super.key, required this.allLevels});

  @override
  State<LevelsScreen> createState() => _LevelsScreenState();
}

class _LevelsScreenState extends State<LevelsScreen> {
  late GameProgressController controller;
  bool isLoading = true;
  bool _gameCompleted = false;

  @override
  void initState() {
    super.initState();
    controller = GameProgressController(levels: widget.allLevels);
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    await controller.loadProgress();
    final completed = await controller.isGameCompleted();
    setState(() {
      isLoading = false;
      _gameCompleted = completed;
    });
  }

  Widget _styledTitle() {
    return const Text(
      'Select Level',
      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
    );
  }

  Widget _orangeDivider() {
    return const Divider(
      color: Colors.orange,
      thickness: 3,
      indent: 50,
      endIndent: 50,
    );
  }

  Widget _levelTile() {
    final currentLevel = controller.currentLevel;
    final currentRound = controller.currentRound;

    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(horizontal: 40),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        children: [
          Text(
            "Level ${currentLevel + 1}",
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            "Round ${currentRound + 1}",
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _gameCompletedTile() {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(horizontal: 40),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: const Column(
        children: [
          Text(
            "🎉 Game Completed!",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
          ),
          SizedBox(height: 10),
          Text(
            "Tap here to go to Home",
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.blue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  _styledTitle(),
                  _orangeDivider(),
                  const SizedBox(height: 40),
                  GestureDetector(
                    onTap: () {
                      if (_gameCompleted) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => Homepage()),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MemorizeGame(
                              controller: controller,
                              allLevels: widget.allLevels,
                            ),
                          ),
                        );
                      }
                    },
                    child: _gameCompleted ? _gameCompletedTile() : _levelTile(),
                  ),
                ],
              ),
            ),
    );
  }
}





// import 'package:flutter/material.dart';
// import 'package:task_1/Gamescreens/memorizeGame/components/views/memory_game.dart';
// import 'package:task_1/Gamescreens/memorizeGame/memorize_game.dart';
// import 'package:task_1/Gamescreens/memorizeGame/controllers/memory_game_controller.dart';
// import 'package:task_1/screens/homepage.dart';
// // import your actual homepage
// //import 'package:task_1/home_page.dart'; // Replace with actual path

// class LevelsScreen extends StatefulWidget {
//   final List<GameLevel> allLevels;

//   const LevelsScreen({super.key, required this.allLevels});

//   @override
//   State<LevelsScreen> createState() => _LevelsScreenState();
// }

// class _LevelsScreenState extends State<LevelsScreen> {
//   late GameProgressController controller;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     controller = GameProgressController(levels: widget.allLevels);
//     _loadProgress();
//   }

//   Future<void> _loadProgress() async {
//     await controller.loadProgress();
//     setState(() {
//       isLoading = false;
//     });
//   }

//   Widget _styledTitle() {
//     return const Text(
//       'Select Level',
//       style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
//     );
//   }

//   Widget _orangeDivider() {
//     return const Divider(
//       color: Colors.orange,
//       thickness: 3,
//       indent: 50,
//       endIndent: 50,
//     );
//   }

//   Widget _levelTile() {
//     final currentLevel = controller.currentLevel;
//     final currentRound = controller.currentRound;

//     return Container(
//       padding: const EdgeInsets.all(20),
//       margin: const EdgeInsets.symmetric(horizontal: 40),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.9),
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: const [
//           BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
//         ],
//       ),
//       child: Column(
//         children: [
//           Text(
//             "Level ${currentLevel + 1}",
//             style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             "Round ${currentRound + 1}",
//             style: const TextStyle(fontSize: 16),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _gameCompletedTile() {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       margin: const EdgeInsets.symmetric(horizontal: 40),
//       decoration: BoxDecoration(
//         color: Colors.green.shade100,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: const [
//           BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
//         ],
//       ),
//       child: const Column(
//         children: [
//           Text(
//             "🎉 Game Completed!",
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
//           ),
//           SizedBox(height: 10),
//           Text(
//             "Tap here to go to Home",
//             style: TextStyle(fontSize: 16),
//           ),
//         ],
//       ),
//     );
//   }

//   bool isGameCompleted() {
//     int lastLevelIndex = widget.allLevels.length - 1;
//     int lastRoundIndex = widget.allLevels[lastLevelIndex].rounds.length - 1;

//     return controller.currentLevel > lastLevelIndex ||
//         (controller.currentLevel == lastLevelIndex &&
//          controller.currentRound > lastRoundIndex);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Container(
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Colors.deepPurple, Colors.blue],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 60),
//                   _styledTitle(),
//                   _orangeDivider(),
//                   const SizedBox(height: 40),
//                   GestureDetector(
//                     onTap: () {
//                       if (isGameCompleted()) {
//                         Navigator.pushReplacement(
//                           context,
//                           MaterialPageRoute(builder: (_) => Homepage()),
//                         );
//                       } else {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => MemorizeGame(
//                               controller: controller,
//                               allLevels: widget.allLevels,
//                             ),
//                           ),
//                         );
//                       }
//                     },
//                     child: isGameCompleted() ? _gameCompletedTile() : _levelTile(),
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }
// }





// import 'package:flutter/material.dart';
// import 'package:task_1/Gamescreens/memorizeGame/components/views/memory_game.dart';
// import 'package:task_1/Gamescreens/memorizeGame/memorize_game.dart';
// //import 'package:task_1/Routes/loader.dart';
// //import 'package:task_1/Routes/route.dart';

// //import 'package:flutter/material.dart';
// import 'package:task_1/Gamescreens/memorizeGame/controllers/memory_game_controller.dart';
//  // adjust path as needed

// class LevelsScreen extends StatefulWidget {
//   final List<GameLevel> allLevels;

//   const LevelsScreen({super.key, required this.allLevels});

//   @override
//   State<LevelsScreen> createState() => _LevelsScreenState();
// }

// class _LevelsScreenState extends State<LevelsScreen> {
//   late GameProgressController controller;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     controller = GameProgressController(levels: widget.allLevels);
//     _loadProgress();
//   }

//   Future<void> _loadProgress() async {
//     await controller.loadProgress();
//     setState(() {
//       isLoading = false;
//     });
//   }

//   Widget _styledTitle() {
//     return const Text(
//       'Select Level',
//       style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
//     );
//   }

//   Widget _orangeDivider() {
//     return const Divider(
//       color: Colors.orange,
//       thickness: 3,
//       indent: 50,
//       endIndent: 50,
//     );
//   }

  
  

//   Widget _levelTile() {
//     final currentLevel = controller.currentLevel;
//     return Container(
//       padding: const EdgeInsets.all(20),
//       margin: const EdgeInsets.symmetric(horizontal: 40),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.9),
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: const [
//           BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
//         ],
//       ),
//       child: Column(
//         children: [
//           Text(
//             "Level ${currentLevel + 1}",
//             style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             "Round ${controller.currentRound+1}",
//             style: const TextStyle(fontSize: 16),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Container(
//               decoration: BoxDecoration(
//       gradient: LinearGradient(
//         colors: [Colors.deepPurple, Colors.blue],
//         begin: Alignment.topLeft,
//         end: Alignment.bottomRight,
//       ),
//     ),
//               child: Column(
//                 children: [
//                   const SizedBox(height: 60),
//                   _styledTitle(),
//                   _orangeDivider(),
//                   const SizedBox(height: 40),
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => MemorizeGame(controller: controller,allLevels: widget.allLevels,),
//                         ),
//                       );
//                     },
//                     child: _levelTile(),
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }
// }