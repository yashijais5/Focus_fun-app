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

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:focus_fun_app/Gamescreens/QuizScreen/views/start_screen.dart';
import '/Gamescreens/QuizScreen/controllers/quiz_controller.dart';
import '/Gamescreens/QuizScreen/models/level.dart';
import '/Gamescreens/QuizScreen/views/quiz_screen.dart';
import '/screens/homepage.dart';
//import 'package:task_1/QuizScreen/services/quiz_progress.dart';
//import 'package:task_1/QuizScreen/views/start_screen.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final List<Level> levels;
  final QuizController controller;
  final int roundCorrect;
  final int roundIncorrect;
  final int timeTaken;
  final bool isQuizCompleted;

  const ResultScreen({
    Key? key,
    required this.score,
    required this.levels,
    required this.controller,
    required this.roundCorrect,
    required this.roundIncorrect,
    required this.timeTaken,
    required this.isQuizCompleted,
  }) : super(key: key);

  final Color lavender = const Color(0xFFBCAEF7);
  final Color lightPurple = const Color(0xFFEDE5F6);
  final Color red = const Color(0xFFE74C3C);
  final Color green = const Color(0xFF2ECC71);

  @override
  Widget build(BuildContext context) {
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
                        controller.resetProgress();
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => StartScreen(levels: levels),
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
                child: isQuizCompleted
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
                                    'You have earned $score Stars out of 30',
                                    style: TextStyle(
                                      fontSize: width * 0.045,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.008),
                                  Text(
                                    'Time taken: $timeTaken seconds',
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
                                            width: constraints.maxWidth * (score / 30),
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
                              '$roundCorrect',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: width * 0.04,
                              ),
                            ),
                            SizedBox(height: height * 0.008),
                            ElevatedButton(
                              onPressed: () {},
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
                              '$roundIncorrect',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: width * 0.04,
                              ),
                            ),
                            SizedBox(height: height * 0.008),
                            ElevatedButton(
                              onPressed: () {},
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
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFB555CB),
                        foregroundColor: Colors.white,
                        minimumSize: Size(double.infinity, height * 0.065),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => QuizScreen(
                              controller: controller,
                              levels: levels,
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
                  "Topics",
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: width * 0.055,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: height * 0.015),
              topicCard('Football', 'assets/images/quiz_sport.png', width, height),
              SizedBox(height: height * 0.012),
              topicCard('Hockey', 'assets/images/quiz_sport.png', width, height),
              SizedBox(height: height * 0.03),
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