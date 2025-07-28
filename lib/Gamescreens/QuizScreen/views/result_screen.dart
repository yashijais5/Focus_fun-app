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
    return Scaffold(
      backgroundColor: lightPurple,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/quiz_back.jpg"),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: IconButton(
                      icon:  Icon(Icons.replay, color: Colors.black),
                      tooltip: 'Restart Quiz',
                      onPressed: () {
                        controller.resetProgress();
                        Navigator.push(context, MaterialPageRoute(builder: (context) => StartScreen(
                         
                          levels: levels,
                        )));
                      },
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: ElevatedButton(
                      onPressed: ()  {
                        
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Homepage(),
                          ),
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 23,
                          vertical: 5,
                        ),
                      ),
                      child: const Text(
                        'Skip',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child:
                      isQuizCompleted
                          ? Column(
                            children: [
                              const Text(
                                "You've completed all levels!",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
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
                                onPressed: ()  {
                                 
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const Homepage(),
                                    ),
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
                                height: 100,
                              ),
                              const SizedBox(height: 10),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  '🚀 Keep up the fantastic work, little genius!',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'You have earned $score Stars out of 30',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      'You took $timeTaken seconds to complete the quiz',
                                      style: const TextStyle(
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    LayoutBuilder(
                                      builder: (context, constraints) {
                                        return Stack(
                                          children: [
                                            Container(
                                              width: constraints.maxWidth,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color: Colors.grey[300],
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),
                                            Container(
                                              width:
                                                  constraints.maxWidth *
                                                  (score / 30),
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color: green,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 5),
                                    const Align(
                                      alignment: Alignment.centerRight,
                                      child: Icon(
                                        Icons.star,
                                        color: Colors.orange,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                ),
                if (!isQuizCompleted) ...[
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 120,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: green,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'Correct Answers',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Correct: $roundCorrect',
                                  style: const TextStyle(color: Colors.white),
                                ),
                                const SizedBox(height: 5),
                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: green,
                                  ),
                                  child: const Text("View all"),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Container(
                            height: 120,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: red,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'Incorrect Answers',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Incorrect: $roundIncorrect',
                                  style: const TextStyle(color: Colors.white),
                                ),
                                const SizedBox(height: 5),
                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: red,
                                  ),
                                  child: const Text("View all"),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 34),
                  Center(
                    child: ElevatedButton(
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
                            builder:
                                (context) => QuizScreen(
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
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: ()   {
                        
                         Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>  Homepage(),
                          ),
                          
                        );
                      },
                      child: const Text(
                        'Back to Home',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "Topics",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  topicCard('Football', 'assets/images/quiz_sport.png'),
                  const SizedBox(height: 10),
                  topicCard('Hockey', 'assets/images/quiz_sport.png'),
                ],
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget topicCard(String title, String imagePath) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: lavender,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Image.asset(imagePath, height: 40),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 18),
                ),
                const SizedBox(height: 5),
                const Text(
                  "Progress - 0%",
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 5),
                const LinearProgressIndicator(
                  value: 0.0,
                  backgroundColor: Colors.white24,
                  color: Colors.white,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          const Text("0/30⭐", style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
