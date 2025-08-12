import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../models/memory_game.dart';
import '/Gamescreens/memorizeGame/controllers/memory_game_controller.dart';
import '/Gamescreens/memorizeGame/memorize_game.dart';
//import '/screens/homepage.dart';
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
    return  Image.asset('assets/images/memorize_text.png',height: 200,);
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
          : Stack(
              children: [
                // Background water
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/background_water1.png',
                    fit: BoxFit.cover,
                  ),
                ),

                // Animated bubbles
                ...List.generate(10, (index) {
                  final left = Random().nextDouble() * MediaQuery.of(context).size.width;
                  final delay = Random().nextDouble() * 2;
                  final size = Random().nextDouble() * 30 + 10;
                  return Positioned(
                    bottom: -20,
                    left: left,
                    child: Image.asset(
                      'assets/images/bubble.png',
                      width: size,
                      height: size,
                    ).animate(
                      onPlay: (controller) => controller.repeat(),
                    ).moveY(
                      begin: 0,
                      end: -MediaQuery.of(context).size.height,
                      duration: 6.seconds,
                      delay: delay.seconds,
                      curve: Curves.easeOut,
                    ).fadeIn(duration: 1.seconds),
                  );
                }),

                // Animated fish
                ...List.generate(3, (index) {
                  final top = Random().nextDouble() * MediaQuery.of(context).size.height * 0.6;
                  final delay = Random().nextDouble() * 4;
                  return Positioned(
                    top: top,
                    left: -100,
                    child: Image.asset(
                      'assets/images/fishs${index + 1}.png',
                      width: 80,
                    ).animate(
                      onPlay: (controller) => controller.repeat(),
                    ).moveX(
                      begin: 0,
                      end: MediaQuery.of(context).size.width + 200,
                      duration: (10 + index * 2).seconds,
                      delay: delay.seconds,
                      curve: Curves.linear,
                    ),
                  );
                }),

                // Foreground content
                Positioned.fill(
                  child: Column(
                    children: [
                      const SizedBox(height: 2),
                       _styledTitle(),
                      // _orangeDivider(),s
                     
                      const SizedBox(height: 20),
                      Expanded(
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          itemCount: widget.allLevels.length,
                          itemBuilder: (context, index) {
                            final level = widget.allLevels[index];
                            final isUnlocked = controller.isUnlocked(index);
                            final isCompleted = controller.isCompleted(index);

                            // Random top margin for non-linear effect
                            final randomTop = 30.0 + Random(index).nextInt(70);

                            return GestureDetector(
                              onTap: () {
                                if (isUnlocked) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => MemorizeGame(
                                        controller: controller,
                                        allLevels:widget.allLevels,
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: Container(
                                margin: EdgeInsets.only(
                                  left: 20,
                                  right: 20,
                                  top: randomTop,
                                  bottom: 40,
                                ),
                                width: 150,
                                child: Stack(
                                  alignment: Alignment.topCenter,
                                  children: [
                                    // Stone platform with shine animation
Image.asset('assets/images/platform1.png')
  .animate(
    delay: (index * 100).ms,
  )
  .shimmer(
    duration: 1.seconds,
    color: Colors.white.withOpacity(0.3),
  )
  .scale(
    duration: 1.seconds,
    begin: Offset(1.0, 1.0),
    end: Offset(1.05, 1.05),
    curve: Curves.easeInOut,
    // repeats the animation back and forth
    // use `builder` to repeat using AnimateEffect
  ).then()
  .scale(
    duration: 0.5.seconds,
    begin: Offset(1.05, 1.05),
    end: Offset(1.0, 1.0),
    curve: Curves.easeInOut,
  )
  .animate(
    onComplete: (controller) => controller.repeat()
  ),


                                    // Level details
                                    Positioned(
                                      top: -5,
                                      child: Column(
                                        children: [
                                          Text(
                                            'Level ${index + 1}',
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                              shadows: [
                                                Shadow(
                                                  blurRadius: 2,
                                                  color: Colors.black,
                                                )
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          if (isCompleted)
                                            const Icon(Icons.check_circle, color: Colors.green)
                                          else if (isUnlocked)
                                            const Icon(Icons.lock_open, color: Colors.orange)
                                          else
                                            const Icon(Icons.lock, color: Colors.grey),
                                        ],
                                      ).animate().flipH(duration: 800.ms),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  //   return Scaffold(
  //     body: isLoading
  //         ? const Center(child: CircularProgressIndicator())
  //         : Container(
  //             decoration: const BoxDecoration(
  //               gradient: LinearGradient(
  //                 colors: [Colors.deepPurple, Colors.blue],
  //                 begin: Alignment.topLeft,
  //                 end: Alignment.bottomRight,
  //               ),
  //             ),
  //             child: Column(
  //               children: [
  //                 const SizedBox(height: 60),
  //                 _styledTitle(),
  //                 _orangeDivider(),
  //                 const SizedBox(height: 40),
  //                 GestureDetector(
  //                   onTap: () {
  //                     if (_gameCompleted) {
  //                       Navigator.pushReplacement(
  //                         context,
  //                         MaterialPageRoute(builder: (_) => Homepage()),
  //                       );
  //                     } else {
  //                       Navigator.push(
  //                         context,
  //                         MaterialPageRoute(
  //                           builder: (_) => MemorizeGame(
  //                             controller: controller,
  //                             allLevels: widget.allLevels,
  //                           ),
  //                         ),
  //                       );
  //                     }
  //                   },
  //                   child: _gameCompleted ? _gameCompletedTile() : _levelTile(),
  //                 ),
  //               ],
  //             ),
  //           ),
  //   );
  // }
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