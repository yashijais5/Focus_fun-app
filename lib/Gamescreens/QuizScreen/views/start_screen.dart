// // start_screen.dart
// import 'package:flutter/material.dart';
// import 'package:focus_fun_app/QuizScreen/controllers/quiz_controller.dart';
// import 'package:focus_fun_app/QuizScreen/models/level.dart';
// import 'package:focus_fun_app/QuizScreen/services/quiz_progress.dart';
// import 'quiz_screen.dart';

// class StartScreen extends StatefulWidget {
//   final List<Level> levels;

//   const StartScreen({Key? key, required this.levels}) : super(key: key);

//   @override
//   State<StartScreen> createState() => _StartScreenState();
// }

// class _StartScreenState extends State<StartScreen> {
//   int level = 0;
//   int round = 0;
//   int question = 0;
//   int score = 0;
//   late QuizController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _loadProgress();
//   }

//   Future<void> _loadProgress() async {
//     final progress = await QuizProgress.loadProgress();
//     setState(() {
//       level = progress['level']!;
//       round = progress['round']!;
//       question = progress['question']!;
//       score = progress['score']!;
//     });

//     _controller = QuizController(widget.levels);
//     _controller.currentLevelIndex = level;
//     _controller.currentRoundIndex = round;
//     _controller.currentQuestionIndex = question;
//     _controller.score = score;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Quiz Start')),
//       body: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: level < widget.levels.length
//             ? Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     'Continue from:\nLevel ${level + 1}, Round ${round + 1}',
//                     style: TextStyle(fontSize: 22),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 32),
//                   ElevatedButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => QuizScreen(controller: _controller,levels: _controller.levels,),
//                         ),
//                       );
//                     },
//                     child: Text("Start Quiz"),
//                   ),
//                 ],
//               )
//             : Center(
//                 child: Text(
//                   "You've completed all levels!",
//                   style: TextStyle(fontSize: 20),
//                 ),
//               ),
//       ),
//     );
//   }
// }

// // // start_screen.dart
// import 'package:flutter/material.dart';
// import 'package:task_1/QuizScreen/controllers/quiz_controller.dart';
// import 'package:task_1/QuizScreen/models/level.dart';
// import 'package:task_1/QuizScreen/services/quiz_progress.dart';
// import 'quiz_screen.dart';

// class StartScreen extends StatefulWidget {
//   final List<Level> levels;

//   const StartScreen({Key? key, required this.levels}) : super(key: key);

//   @override
//   State<StartScreen> createState() => _StartScreenState();
// }

// class _StartScreenState extends State<StartScreen> {
//   int level = 0;
//   int round = 0;
//   int question = 0;
//   int score = 0;
//   late QuizController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _loadProgress();
//   }

//   Future<void> _loadProgress() async {
//     final progress = await QuizProgress.loadProgress();
//     setState(() {
//       level = progress['level']!;
//       round = progress['round']!;
//       question = progress['question']!;
//       score = progress['score']!;
//     });

//     _controller = QuizController(widget.levels);
//     _controller.currentLevelIndex = level;
//     _controller.currentRoundIndex = round;
//     _controller.currentQuestionIndex = question;
//     _controller.score = score;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Quiz Start')),
//       body: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: level < widget.levels.length
//             ? Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     'Continue from:\nLevel ${level + 1}, Round ${round + 1}',
//                     style: TextStyle(fontSize: 22),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 32),
//                   ElevatedButton(
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => QuizScreen(controller: _controller,levels: _controller.levels,),
//                         ),
//                       );
//                     },
//                     child: Text("Start Quiz"),
//                   ),
//                 ],
//               )
//             : Center(
//                 child: Text(
//                   "You've completed all levels!",
//                   style: TextStyle(fontSize: 20),
//                 ),
//               ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '/Gamescreens/QuizScreen/controllers/quiz_controller.dart';
import '/Gamescreens/QuizScreen/models/level.dart';
import '/Gamescreens/QuizScreen/services/quiz_progress.dart';
import 'quiz_screen.dart';

class StartScreen extends StatefulWidget {
  final List<Level> levels;

  const StartScreen({Key? key, required this.levels}) : super(key: key);

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  late QuizController _controller;
  bool isLoading = true;

  int currentLevel = 0; // unlocked till this level
  int round = 0;
  int question = 0;
  int score = 0;

  // Predefined positions for each level on the background path
  final List<Offset> levelPositions = const [
    Offset(100, 620), // Level 1
    Offset(220, 550), // Level 2
    Offset(120, 470), // Level 3
    Offset(240, 400), // Level 4
    Offset(160, 330), // Level 5
    Offset(260, 260), // Level 6
    Offset(180, 190), // Level 7
    Offset(280, 120), // Level 8
    Offset(200, 60),  // Level 9
    Offset(300, 10),  // Level 10
  ];

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progress = await QuizProgress.loadProgress();

    setState(() {
      currentLevel = progress['level']!;
      round = progress['round']!;
      question = progress['question']!;
      score = progress['score']!;
      isLoading = false;
    });

    _controller = QuizController(widget.levels);
    _controller.currentLevelIndex = currentLevel;
    _controller.currentRoundIndex = round;
    _controller.currentQuestionIndex = question;
    _controller.score = score;
  }

  void _startLevel(int levelIndex) {
    _controller.currentLevelIndex = levelIndex;
    _controller.currentRoundIndex = 0;
    _controller.currentQuestionIndex = 0;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuizScreen(
          controller: _controller,
          levels: _controller.levels,
        ),
      ),
    ).then((_) async {
      // reload progress when coming back
      await _loadProgress();
    });
  }

  
@override
Widget build(BuildContext context) {
  if (isLoading) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }

  return Scaffold(
    body: Stack(
      children: [
        // 🟢 Background path image
        Positioned.fill(
          child: Image.asset(
            "assets/images/journey_path.png",
            fit: BoxFit.cover,
          ),
        ),

        // 🔙 Back Arrow Icon
        Positioned(
          top: 40,
          left: 16,
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 32),
            onPressed: () {
              Navigator.pop(context); // or Navigator.pushReplacement to Homepage
            },
          ),
        ),

        // 🏆 Title + Subtitle
        Positioned(
          top: 40,
          left: 0,
          right: 0,
          child: Column(
            children: [
              Text(
                "Quiz Game",
                style: GoogleFonts.bangers(
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  foreground: Paint()
                    ..shader = LinearGradient(
                      colors: [
                        Colors.orange,
                        Colors.red,
                        const Color.fromARGB(255, 201, 214, 21)
                      ],
                    ).createShader(const Rect.fromLTWH(0, 0, 200, 70)),
                  shadows: [
                    Shadow(
                      blurRadius: 6,
                      color: Colors.black.withOpacity(0.4),
                      offset: const Offset(3, 3),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "Choose Your Level!",
                style: GoogleFonts.fredoka(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  shadows: [
                    Shadow(
                      blurRadius: 4,
                      color: Colors.black.withOpacity(0.5),
                      offset: const Offset(2, 2),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // ⭐ Place each level button
        ...List.generate(widget.levels.length, (index) {
          final levelNum = index + 1;
          final isUnlocked = index <= currentLevel;
          final isCompleted = index < currentLevel;

          return Positioned(
            left: levelPositions[index].dx,
            top: levelPositions[index].dy,
            child: GestureDetector(
              onTap: isUnlocked ? () => _startLevel(index) : null,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Circle background
                  Container(
                    width: 65,
                    height: 65,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isUnlocked ? Colors.blue : Colors.grey,
                      border: Border.all(
                        color: Colors.white,
                        width: 3,
                      ),
                      boxShadow: [
                        if (!isCompleted && isUnlocked)
                          BoxShadow(
                            color: Colors.yellow.withOpacity(0.8),
                            blurRadius: 15,
                            spreadRadius: 4,
                          ),
                      ],
                    ),
                  ),

                  // Level number
                  Text(
                    "$levelNum",
                    style: GoogleFonts.fredoka(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // ⭐ Completed star
                  if (isCompleted)
                    Positioned(
                      bottom: -5,
                      child: Icon(
                        Icons.star,
                        color: Colors.yellow.shade700,
                        size: 28,
                      ),
                    ),

                  // 🔒 Locked level
                  if (!isUnlocked)
                    const Icon(
                      Icons.lock,
                      color: Colors.black54,
                      size: 26,
                    ),
                ],
              ),
            ),
          );
        }),
      ],
    ),
  );
}
}







// class StartScreen extends StatefulWidget {
//   final List<Level> levels;

//   const StartScreen({Key? key, required this.levels}) : super(key: key);

//   @override
//   State<StartScreen> createState() => _StartScreenState();
// }

// class _StartScreenState extends State<StartScreen> {
//   late QuizController _controller;
//   bool isLoading = true;
//   bool quizCompleted = false;

//   int level = 0;
//   int round = 0;
//   int question = 0;
//   int score = 0;

//   @override
//   void initState() {
//     super.initState();
//     _loadProgress();
//   }

//   Future<void> _loadProgress() async {
//     final progress = await QuizProgress.loadProgress();

//     level = progress['level']!;
//     round = progress['round']!;
//     question = progress['question']!;
//     score = progress['score']!;

//     if (level >= widget.levels.length) {
//       quizCompleted = true;
//       _showResetDialog();
//     }

//     // ✅ Create controller only after loading progress
//     _controller = QuizController(widget.levels);
//     _controller.currentLevelIndex = level;
//     _controller.currentRoundIndex = round;
//     _controller.currentQuestionIndex = question;
//     _controller.score = score;

//     // 🟩 Debug log
//     print("📦 Loaded Progress: Level=$level, Round=$round, Question=$question, Score=$score");

//     setState(() {
//       isLoading = false;
//     });
//   }

//   Future<void> _showResetDialog() async {
//     await Future.delayed(const Duration(seconds: 3));
//     if (!mounted) return;
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Quiz Completed'),
//         content: const Text(
//           'You have completed all levels! Would you like to reset and start over?',
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () async {
//               await QuizProgress.resetProgress();
//               setState(() {
//                 level = 0;
//                 round = 0;
//                 question = 0;
//                 score = 0;
//                 quizCompleted = false;
//                 isLoading = true;
//               });
//               _loadProgress();
//               Navigator.pop(context);
//             },
//             child: const Text('Reset'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Quiz Start'),
//         backgroundColor: const Color(0xFF87CEEB),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: quizCompleted
//             ? const Center(
//                 child: Text(
//                   "You've completed all levels!",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//               )
//             : Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     'Continue from:\nLevel ${level + 1}, Round ${round + 1}',
//                     style: const TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//                   const SizedBox(height: 32),
//                   ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFFB555CB),
//                       foregroundColor: Colors.white,
//                       minimumSize: const Size(double.infinity, 50),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                     ),
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => QuizScreen(
//                             controller: _controller,
//                             levels: _controller.levels,
//                           ),
//                         ),
//                       );
//                     },
//                     child: const Text(
//                       "Start Quiz",
//                       style: TextStyle(fontSize: 18),
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// //import 'package:your_app/quiz_controller.dart'; // replace with actual import
// //import 'package:your_app/quiz_screen.dart';
// import 'package:task_1/QuizScreen/controllers/quiz_controller.dart';
// import 'package:task_1/QuizScreen/models/level.dart';
// import 'package:task_1/QuizScreen/views/quiz_screen.dart';
// class StartScreen extends StatelessWidget {
//   final QuizController controller;
//   final List<Level> levels;
//   const StartScreen({super.key, required this.controller,required this.levels});

//   @override
//   Widget build(BuildContext context) {
//     final int currentLevel = controller.currentLevelIndex + 1;
//     final int currentRound = controller.currentRoundIndex + 1;

//     return Scaffold(
//       appBar: AppBar(title: const Text("Quiz Start")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("Current Level: $currentLevel"),
//             const SizedBox(height: 8),
//             Text("Current Round: $currentRound"),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () {
//                 controller.startRoundTimer();
//                 controller.startQuestionTimer();

//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => QuizScreen(controller: controller,levels: levels,),
//                   ),
//                 );
//               },
//               child: const Text("Start Quiz"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
