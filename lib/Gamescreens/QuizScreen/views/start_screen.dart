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
import 'package:task_1/QuizScreen/controllers/quiz_controller.dart';
import 'package:task_1/QuizScreen/models/level.dart';
import 'package:task_1/QuizScreen/services/quiz_progress.dart';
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
  bool quizCompleted = false;

  int level = 0;
  int round = 0;
  int question = 0;
  int score = 0;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progress = await QuizProgress.loadProgress();

    setState(() {
      level = progress['level']!;
      round = progress['round']!;
      question = progress['question']!;
      score = progress['score']!;
    });

    print("📦 Loaded Progress: Level=$level, Round=$round, Question=$question, Score=$score");

    if (level >= widget.levels.length) {
      quizCompleted = true;
      _showResetDialog();
    }

    _controller = QuizController(widget.levels);
    _controller.currentLevelIndex = level;
    _controller.currentRoundIndex = round;
    _controller.currentQuestionIndex = question;
    _controller.score = score;

    setState(() {
      isLoading = false;
    });
  }

  Future<void> _showResetDialog() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Completed'),
        content: const Text(
          'You have completed all levels! Would you like to reset and start over?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await QuizProgress.resetProgress();
              await Future.delayed(const Duration(milliseconds: 100)); // important
              setState(() {
                level = 0;
                round = 0;
                question = 0;
                score = 0;
                quizCompleted = false;
                isLoading = true;
              });
              await _loadProgress();
              Navigator.pop(context);
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  Future<void> _debugPrintPrefs() async {
    final progress = await QuizProgress.loadProgress();
    print("🛠 DEBUG: Level=${progress['level']}, Round=${progress['round']}, Question=${progress['question']}, Score=${progress['score']}");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('DEBUG: Check console logs for progress state')),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Start'),
        backgroundColor: const Color(0xFF87CEEB),
        actions: [
          IconButton(
            icon: const Icon(Icons.bug_report),
            onPressed: _debugPrintPrefs,
            tooltip: 'Debug Progress',
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: quizCompleted
            ? const Center(
                child: Text(
                  "You've completed all levels!",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Continue from:\nLevel ${level + 1}, Round ${round + 1}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFB555CB),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QuizScreen(
                            controller: _controller,
                            levels: _controller.levels,
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      "Start Quiz",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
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
