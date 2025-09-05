// import 'package:flutter/material.dart';
// import 'package:task_1/QuizScreen/models/level.dart';
// //import 'package:task_1/QuizScreen/quiz_screen.dart';
// import 'package:task_1/QuizScreen/controllers/quiz_controller.dart';
// import 'package:task_1/QuizScreen/views/start_screen.dart';

// class ResultScreen extends StatelessWidget {
//   final List<Level> levels;
//   final int score;
//   final QuizController controller;

//   const ResultScreen({
//     super.key,
//     required this.score,
//     required this.levels,
//     required this.controller,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFAF3E0),
//       appBar: AppBar(
//         title: const Text("Quiz Completed"),
//         backgroundColor: Colors.green,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               "Your Score: $score",
//               style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 30),
//             ElevatedButton(
//               onPressed: () async {
//                 if (!controller.isLastRoundInLevel) {
//                   controller.currentRoundIndex++;
//                   controller.currentQuestionIndex = 0;
//                 } else if (!controller.isLastLevel) {
//                   controller.currentLevelIndex++;
//                   controller.currentRoundIndex = 0;
//                   controller.currentQuestionIndex = 0;
//                 } else {
//                   await controller.resetProgress();
//                 }

//                 controller.startRoundTimer();
//                 controller.startQuestionTimer();

//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => StartScreen(),
//                   ),
//                 );
//               },
//               child: const Text("Play Again"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:task_1/QuizScreen/models/level.dart';
// //import 'package:task_1/QuizScreen/quiz_screen.dart';
// import 'package:task_1/QuizScreen/controllers/quiz_controller.dart';
// import 'package:task_1/QuizScreen/views/start_screen.dart';

// class ResultScreen extends StatelessWidget {
//   final List<Level> levels;
//   final int score;
//   final QuizController controller;

//   const ResultScreen({
//     super.key,
//     required this.score,
//     required this.levels,
//     required this.controller,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFAF3E0),
//       appBar: AppBar(
//         title: const Text("Quiz Completed"),
//         backgroundColor: Colors.green,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               "Your Score: $score",
//               style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 30),
//             ElevatedButton(
//               onPressed: () async {
//                 if (!controller.isLastRoundInLevel) {
//                   controller.currentRoundIndex++;
//                   controller.currentQuestionIndex = 0;
//                 } else if (!controller.isLastLevel) {
//                   controller.currentLevelIndex++;
//                   controller.currentRoundIndex = 0;
//                   controller.currentQuestionIndex = 0;
//                 } else {
//                   await controller.resetProgress();
//                 }

//                 controller.startRoundTimer();
//                 controller.startQuestionTimer();

//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => StartScreen(),
//                   ),
//                 );
//               },
//               child: const Text("Play Again"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:task_1/QuizScreen/models/level.dart';
// //import 'package:task_1/QuizScreen/quiz_screen.dart';
// import 'package:task_1/QuizScreen/controllers/quiz_controller.dart';
// import 'package:task_1/QuizScreen/views/start_screen.dart';

// class ResultScreen extends StatelessWidget {
//   final List<Level> levels;
//   final int score;
//   final QuizController controller;

//   const ResultScreen({
//     super.key,
//     required this.score,
//     required this.levels,
//     required this.controller,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFFAF3E0),
//       appBar: AppBar(
//         title: const Text("Quiz Completed"),
//         backgroundColor: Colors.green,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               "Your Score: $score",
//               style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 30),
//             ElevatedButton(
//               onPressed: () async {
//                 if (!controller.isLastRoundInLevel) {
//                   controller.currentRoundIndex++;
//                   controller.currentQuestionIndex = 0;
//                 } else if (!controller.isLastLevel) {
//                   controller.currentLevelIndex++;
//                   controller.currentRoundIndex = 0;
//                   controller.currentQuestionIndex = 0;
//                 } else {
//                   await controller.resetProgress();
//                 }

//                 controller.startRoundTimer();
//                 controller.startQuestionTimer();

//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => StartScreen(),
//                   ),
//                 );
//               },
//               child: const Text("Play Again"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:focus_fun_app/Gamescreens/flagGame/flaggameview.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/components/views/level_screen.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/game_page.dart';
import 'package:focus_fun_app/Tasks/DragTask/seprate_shape_task.dart';
import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_gameview.dart';
import 'package:focus_fun_app/Tasks/TraceTask/trace_game.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:focus_fun_app/Gamescreens/QuizScreen/views/start_screen.dart';
import '../../memorizeGame/models/memory_game.dart';
import '/Gamescreens/QuizScreen/controllers/quiz_controller.dart';
import '/Gamescreens/QuizScreen/models/level.dart';
import '/Gamescreens/QuizScreen/views/quiz_screen.dart';
import '/screens/homepage.dart';
//import 'package:task_1/QuizScreen/services/quiz_progress.dart';
//import 'package:task_1/QuizScreen/views/start_screen.dart';

class ResultScreen extends StatefulWidget {
  final int score;
  final List<Level> levels;
  final QuizController controller;
  final int roundCorrect;
  final int roundIncorrect;
  final int timeTaken;
  final bool isQuizCompleted;
   final List<Map<String, String>> correctAnswers;   // ✅ add this
  final List<Map<String, String>> incorrectAnswers; // ✅ add this
  const ResultScreen({
    Key? key,
    required this.score,
    required this.levels,
    required this.controller,
    required this.roundCorrect,
    required this.roundIncorrect,
    required this.timeTaken,
    required this.isQuizCompleted,
     required this.correctAnswers,   // ✅ add this
    required this.incorrectAnswers, // ✅ add this
  }) : super(key: key);

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final Color lavender = const Color(0xFFBCAEF7);
   List<GameLevel> glevel=[];
  final Color lightPurple = const Color(0xFFEDE5F6);

  final Color red = const Color(0xFFE74C3C);

  final Color green = const Color(0xFF2ECC71);
   Future<void> loadLevelsFromJson() async {
    final jsonStr = await rootBundle.loadString('assets/rounds.json');
    final Map<String, dynamic> jsonMap = json.decode(jsonStr);
    final List<dynamic> levelList = jsonMap['levels'];

    final List<GameLevel> parsedGameLevels =
        levelList.map((e) => GameLevel.fromJson(e)).toList();

    setState(() {
      glevel = parsedGameLevels;
    });
  }

    List<Map<String, dynamic>> get games => [
  {
    'title': 'Memorize Game',
    'image': 'assets/images/memory_thumbnail.png',
    'screen': (BuildContext context) =>  LevelsScreen(allLevels: glevel),
  },
  {
    'title': 'Drag Task',
    'image': 'assets/images/drag_task.png',
    'screen': (BuildContext context) =>  SeparateShapesVisualPage(),
  },
  {
    'title': 'Connect Puzzel',
    'image': 'assets/images/match_task.png',
    'screen': (BuildContext context) => const GamePage(),
  },
  {
    'title': 'Trace Games',
    'image': 'assets/images/trace_thumbnail.png',
    'screen': (BuildContext context) => const KidsGameCategoryPage(),
  },
  {
    'title': 'Bubble Game',
    'image': 'assets/images/bubble_thumbnail.png',
    'screen': (BuildContext context) => BubbleGameview(),
  },
  {
    'title': 'Flag Game',
    'image': 'assets/images/flaggame_thumbnail.png',
    'screen': (BuildContext context) => Flaggameview(),
  },
];

// Function to get 3 random games
List<Map<String, dynamic>> getRandomGames() {
  final random = Random();
  final shuffled = List<Map<String, dynamic>>.from(games)..shuffle(random);
  return shuffled.take(3).toList();
}

  @override
  Widget build(BuildContext context) {
    final randomGames = getRandomGames();
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: lightPurple,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(vertical: height * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Buttons
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.replay, color: Colors.black),
                      tooltip: 'Restart Quiz',
                      onPressed: () {
                        widget.controller.resetProgress();
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => StartScreen(levels: widget.levels),
                          ),
                        );
                      },
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const Homepage()),
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.05,
                          vertical: height * 0.008,
                        ),
                      ),
                      child: const Text(
                        'Skip',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.02),

              // Quiz Completion or Feedback
              Center(
                child: widget.isQuizCompleted
                    ? Column(
                        children: [
                          Text(
                            "🎉 You've completed all levels!",
                            style: GoogleFonts.bubblegumSans(
                              fontSize: width * 0.06,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: height * 0.03),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFB555CB),
                              foregroundColor: Colors.white,
                              minimumSize: Size(width * 0.8, height * 0.06),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            onPressed: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const Homepage()),
                                (route) => false,
                              );
                            },
                            child: const Text(
                              'Back to Home',
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          Image.asset(
                            'assets/images/quiz_cat.png',
                            height: height * 0.12,
                          ),
                          SizedBox(height: height * 0.015),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                            child: Text(
                              '🚀 Keep up the fantastic work, little genius!',
                              style: GoogleFonts.comicNeue(
                                fontWeight: FontWeight.bold,
                                fontSize: width * 0.045,
                                color: Colors.black87,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          SizedBox(height: height * 0.025),

                          // Score Card
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                            child: Container(
                              padding: EdgeInsets.all(width * 0.04),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    'You have earned ${widget.score} Stars out of 30',
                                    style: TextStyle(
                                      fontSize: width * 0.045,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.008),
                                  Text(
                                    'Time taken: ${widget.timeTaken} seconds',
                                    style: TextStyle(
                                      fontSize: width * 0.035,
                                      color: Colors.black54,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.015),
                                  // Progress Bar
                                  LayoutBuilder(
                                    builder: (context, constraints) {
                                      return Stack(
                                        children: [
                                          Container(
                                            width: constraints.maxWidth,
                                            height: height * 0.015,
                                            decoration: BoxDecoration(
                                              color: Colors.grey[300],
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                          ),
                                          Container(
                                            width: constraints.maxWidth * (widget.score / 30),
                                            height: height * 0.015,
                                            decoration: BoxDecoration(
                                              color: green,
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                  SizedBox(height: height * 0.008),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: Icon(
                                      Icons.star,
                                      color: Colors.orange,
                                      size: width * 0.06,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
              SizedBox(height: height * 0.03),

              // Correct / Incorrect Cards
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Row(
                  children: [
                    // Correct Card
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(width * 0.04),
                        decoration: BoxDecoration(
                          color: green,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Correct Answers',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: width * 0.045,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: height * 0.008),
                            Text(
                              '${widget.roundCorrect}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: width * 0.04,
                              ),
                            ),
                            SizedBox(height: height * 0.008),
                            ElevatedButton(
                              onPressed: () {
                                 Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AnswerListScreen(
          title: "Correct Answers",
          answers: widget.correctAnswers,
          color: Colors.green,
        ),
      ),
    );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: green,
                                minimumSize: Size(width * 0.3, height * 0.045),
                              ),
                              child: Text(
                                "View all",
                                style: TextStyle(fontSize: width * 0.035),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.03),
                    // Incorrect Card
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.all(width * 0.04),
                        decoration: BoxDecoration(
                          color: red,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Incorrect Answers',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: width * 0.045,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: height * 0.008),
                            Text(
                              '${widget.roundIncorrect}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: width * 0.04,
                              ),
                            ),
                            SizedBox(height: height * 0.008),
                            ElevatedButton(
                              onPressed: () {
                                 Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AnswerListScreen(
          title: "Correct Answers",
          answers: widget.incorrectAnswers,
          color: Colors.green,
        ),
      ),
    );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: red,
                                minimumSize: Size(width * 0.3, height * 0.045),
                              ),
                              child: Text(
                                "View all",
                                style: TextStyle(fontSize: width * 0.035),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.03),

              // Action Buttons
              Padding(
  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
  child: Column(
    children: [
      widget.isQuizCompleted
          ? Container(
              padding: EdgeInsets.all(height * 0.02),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: const Text(
                "🎉 All Levels Completed! 🎉",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            )
          : ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB555CB),
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, height * 0.065),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: () {
                final newController = QuizController(widget.levels);
                newController.currentLevelIndex =
                    widget.controller.currentLevelIndex;
                newController.currentRoundIndex =
                    widget.controller.currentRoundIndex;

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuizScreen(
                      controller: newController,
                      levels: widget.levels,
                    ),
                  ),
                );
              },
              child: const Text(
                'Continue Quiz',
                style: TextStyle(fontSize: 18),
              ),
            ),
      SizedBox(height: height * 0.015),
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey,
          foregroundColor: Colors.white,
          minimumSize: Size(double.infinity, height * 0.065),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const Homepage()),
          );
        },
        child: const Text(
          'Back to Home',
          style: TextStyle(fontSize: 18),
        ),
      ),
    ],
  ),
),
              SizedBox(height: height * 0.03),

              // Topics Section
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Text(
                  "Games",
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: width * 0.055,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
                 SizedBox(height: height * 0.015),

            // Render the random 3 games
            ...randomGames.map((game) => Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => game['screen'](context),
                          ),
                        );
                      },
                      child: topicCard(
                        game['title']!,
                        game['image']!,
                        width,
                        height,
                      ),
                    ),
                    SizedBox(height: height * 0.012),]))
            ],
          ),
        ),
      ),
    );
  }

  Widget topicCard(String title, String imagePath, double width, double height) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.05),
      padding: EdgeInsets.all(width * 0.035),
      decoration: BoxDecoration(
        color: lavender,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Image.asset(imagePath, height: height * 0.05),
          SizedBox(width: width * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: height * 0.005),
                const Text(
                  "Progress - 0%",
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: height * 0.005),
                const LinearProgressIndicator(
                  value: 0.0,
                  backgroundColor: Colors.white24,
                  color: Colors.white,
                  minHeight: 6,
                ),
              ],
            ),
          ),
          SizedBox(width: width * 0.02),
          const Text("0/30⭐", style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}

class AnswerListScreen extends StatelessWidget {
  final String title;
  final List<Map<String, String>> answers;
  final Color color;

  const AnswerListScreen({
    Key? key,
    required this.title,
    required this.answers,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // So appBar overlays the background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          title,
          style: GoogleFonts.fredoka(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/quiz_back.jpg"), // your background
            fit: BoxFit.cover,
          ),
        ),
        child: answers.isEmpty
            ? Center(
                child: Text(
                  "No answers yet",
                  style: GoogleFonts.fredoka(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.only(top: 80, bottom: 20),
                itemCount: answers.length,
                itemBuilder: (context, index) {
                  final ans = answers[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    color: Colors.white.withOpacity(0.9),
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ans["question"] ?? "",
                            style: GoogleFonts.fredoka(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Your Answer: ${ans["yourAnswer"] ?? ""}",
                            style: GoogleFonts.fredoka(
                              fontSize: 16,
                              color: Colors.blueGrey[800],
                            ),
                          ),
                          Text(
                            "Correct Answer: ${ans["correctAnswer"] ?? ""}",
                            style: GoogleFonts.fredoka(
                              fontSize: 16,
                              color: Colors.green[800],
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}