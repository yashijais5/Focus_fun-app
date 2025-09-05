import 'package:flutter/material.dart';
import '/Gamescreens/QuizScreen/controllers/quiz_controller.dart';
import '/Gamescreens/QuizScreen/models/level.dart';
//import '/Gamescreens/QuizScreen/models/question.dart';
//import '/Gamescreens/QuizScreen/services/quiz_progress.dart';
//import 'package:task_1/QuizScreen/services/quiz_progress.dart';
//import '/Gamescreens/QuizScreen/services/timer_progress_widget.dart';
import 'result_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:audioplayers/audioplayers.dart';

class QuizScreen extends StatefulWidget {
  final QuizController controller;
  final List<Level> levels;

  const QuizScreen({
    Key? key,
    required this.controller,
    required this.levels,
  }) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen>
    with TickerProviderStateMixin {
  late QuizController controller;
  String? selectedAnswer;
  bool showCorrectAnswer = false;
  bool isQuizCompleted = false;
  bool showConfetti = false;
  bool confettiCorrect = true;

  final AudioPlayer _audioPlayer = AudioPlayer();
  late AnimationController _scaleController;
  late Animation<double> _scaleAnim;

  // Track answers
  final List<Map<String, String>> correctAnswers = [];
  final List<Map<String, String>> incorrectAnswers = [];

  @override
  void initState() {
    super.initState();
    controller = widget.controller;

    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 1.1)
        .chain(CurveTween(curve: Curves.elasticInOut))
        .animate(_scaleController);

    controller.onQuestionTimeUp = () {
      if (mounted) {
       final question = controller.currentQuestion;
           incorrectAnswers.add({
      "question": question.question,
      "yourAnswer": "No Answer",
      "correctAnswer": question.answer,
    });
        setState(() => showCorrectAnswer = true);
        _goNextAfterDelay();
      }
    };

    controller.onQuizComplete = onQuizComplete;
    controller.startQuestionTimer();
  }

  Future<void> _playSound(String path) async {
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource(path));
  }

  void submitAnswer(String optionText, {String? sound}) {
    if (selectedAnswer != null) return;

    if (sound != null && sound.isNotEmpty) _playSound(sound);

    final question = controller.currentQuestion;
    setState(() {
      selectedAnswer = optionText;
      controller.submitAnswer(optionText);
      showCorrectAnswer = true;
    });

    _scaleController.forward(from: 0.0);

    final isCorrect = optionText == question.answer;
    if (isCorrect) {
      _playSound("audio/correct.mp3");
      correctAnswers.add({
        "question": question.question,
        "yourAnswer": optionText,
        "correctAnswer": question.answer,
      });
    } else {
      _playSound("audio/click.mp3");
      incorrectAnswers.add({
        "question": question.question,
        "yourAnswer": optionText,
        "correctAnswer": question.answer,
      });
    }

    setState(() {
      showConfetti = true;
      confettiCorrect = isCorrect;
    });

    _goNextAfterDelay();
  }

  void _goNextAfterDelay() {
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      setState(() {
        showConfetti = false;
        selectedAnswer = null;
        showCorrectAnswer = false;
      });

      if (controller.hasNextQuestion()) {
        controller.next();
      } else {
        onQuizComplete();
      }
    });
  }

  void onQuizComplete() {
    if (isQuizCompleted) return;
    isQuizCompleted = true;
    controller.stopAllTimers();
    controller.moveToNextRoundOrLevel();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          controller: controller,
          score: controller.score,
          levels: controller.levels,
          roundCorrect: controller.score,
          roundIncorrect:
              controller.currentRound.questions.length - controller.score,
          timeTaken: controller.elapsedRoundTime,
          isQuizCompleted:
              controller.isLastLevel && controller.isLastRoundInLevel,
          correctAnswers: correctAnswers,
          incorrectAnswers: incorrectAnswers,
        ),
      ),
    );
  }

  void _openSettings() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Settings"),
        content: const Text("Here you can put sound, theme, or other options."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Close"),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    controller.stopAllTimers();
    _scaleController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = controller.currentQuestion;

    return Scaffold(
      body: Stack(
        children: [
          // background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.pinkAccent, Colors.orangeAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // header row with back + settings
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Colors.white, size: 24),
                        onPressed: () => Navigator.pop(context),
                      ),
                      AnimatedTextKit(
                        repeatForever: true,
                        animatedTexts: [
                          ColorizeAnimatedText(
                            '${controller.currentLevel.quizName}',
                            textStyle: GoogleFonts.bubblegumSans(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                            colors: [
                              const Color.fromARGB(255, 26, 148, 22),
                              Colors.blue,
                              Colors.green,
                              Colors.orange,
                            ],
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.settings,
                            color: Colors.white, size: 20),
                        onPressed: _openSettings,
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // timer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 60,
                        width: 60,
                        child: Lottie.asset("assets/lottie/timer.json"),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "${controller.remainingQuestionTime}s",
                        style: GoogleFonts.fredoka(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // question card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          "Q${controller.currentQuestionIndex + 1}",
                          style: GoogleFonts.comicNeue(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (question.questionImage != null &&
                            question.questionImage!.isNotEmpty)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.asset(
                              question.questionImage!,
                              height: 140,
                            ),
                          ),
                        const SizedBox(height: 12),
                        Text(
                          question.question,
                          style: GoogleFonts.fredoka(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // options
                  Expanded(
                    child: ListView(
                      children: question.options.map((option) {
                        final isSelected = selectedAnswer == option.text;
                        final isCorrect = option.text == question.answer;
                        final shouldZoom =
                            (isSelected || isCorrect) && showCorrectAnswer;

                        final bgColor = !showCorrectAnswer
                            ? Colors.blueAccent
                            : isCorrect
                                ? Colors.green
                                : isSelected
                                    ? Colors.red
                                    : Colors.grey;

                        return ScaleTransition(
                          scale: shouldZoom
                              ? _scaleAnim
                              : const AlwaysStoppedAnimation(1.0),
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: bgColor,
                                minimumSize: const Size(double.infinity, 70),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                              ),
                              onPressed: selectedAnswer == null
                                  ? () => submitAnswer(option.text,
                                      sound: option.optionSound)
                                  : null,
                              child: Row(
                                children: [
                                  if (option.optionImage != null &&
                                      option.optionImage!.isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(right: 12),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image.asset(
                                          option.optionImage!,
                                          height: 50,
                                          width: 50,
                                        ),
                                      ),
                                    ),
                                  Expanded(
                                    child: Text(
                                      option.text,
                                      style: GoogleFonts.fredoka(
                                        fontSize: 20,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // confetti
          if (showConfetti)
            Center(
              child: Lottie.asset(
                confettiCorrect
                    ? "assets/lottie/confetti.json"
                    : "assets/lottie/wrong.json",
                width: 200,
                height: 200,
                repeat: false,
              ),
            ),
        ],
      ),
    );
  }
}



// class QuizScreen extends StatefulWidget {
//   final QuizController controller;
//   final List<Level> levels;

//   const QuizScreen({Key? key, required this.controller, required this.levels}) : super(key: key);

//   @override
//   State<QuizScreen> createState() => _QuizScreenState();
// }

// class _QuizScreenState extends State<QuizScreen> with SingleTickerProviderStateMixin {
//   late QuizController controller;
//   String? selectedAnswer;
//   int roundCorrect = 0;
//   int roundIncorrect = 0;
//   bool showCorrectAnswer = false;
//   bool isTimeUp = false;
//   List<Question> incorrectQuestions = [];
//   bool reviewingIncorrect = false;
//   int incorrectIndex = 0;
//   bool isQuizCompleted = false;

//   late AnimationController _animController;
//   late Animation<double> _scaleAnim;

//   @override
//   void initState() {
//     super.initState();
//     controller = widget.controller;

//     _animController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 400),
//     );
//     _scaleAnim = Tween<double>(begin: 1.0, end: 1.1)
//         .chain(CurveTween(curve: Curves.elasticInOut))
//         .animate(_animController);

//     controller.onRoundTick = (_) => setState(() {});
//     controller.onQuestionTick = (_) => setState(() {});

//     controller.onQuestionTimeUp = () {
//       setState(() {
//         isTimeUp = true;
//         showCorrectAnswer = true;
//       });

//       Future.delayed(const Duration(milliseconds: 1500), () {
//         if (mounted && controller.remainingRoundTime > 0) {
//           onNextStep();
//         }
//       });
//     };

//     controller.onRoundComplete = () {
//       if (!isQuizCompleted) {
//         onQuizComplete();
//       }
//     };

//     controller.startRoundTimer();
//     controller.startQuestionTimer();
//   }

//   void submitAnswer(String answer) {
//     if (selectedAnswer != null || isTimeUp) return;

//     setState(() {
//       selectedAnswer = answer;
//       controller.submitAnswer(answer);
//       showCorrectAnswer = true;
//       isTimeUp = true;
//     });

//     _animController.forward(from: 0.0);

//     final isCorrect = answer == controller.currentQuestion.answer;
//     if (isCorrect) {
//       roundCorrect++;
//     } else {
//       roundIncorrect++;
//       incorrectQuestions.add(controller.currentQuestion);
//     }

//     Future.delayed(const Duration(milliseconds: 1500), () {
//       if (mounted && controller.remainingRoundTime > 0) {
//         onNextStep();
//       }
//     });
//   }

//   void onNextStep() {
//     if (isQuizCompleted) return;

//     setState(() {
//       selectedAnswer = null;
//       showCorrectAnswer = false;
//       isTimeUp = false;

//       // Round time over: End quiz no matter what
//       if (controller.remainingRoundTime <= 0) {
//         onQuizComplete();
//         return;
//       }

//       if (!reviewingIncorrect) {
//         // Go to next question
//         if (controller.hasNextQuestion()) {
//           controller.next();
//           print(controller.currentRound);
//         } else {
//           // All questions completed; now review incorrect if time left
//           if (incorrectQuestions.isNotEmpty) {
//             reviewingIncorrect = true;
//             incorrectIndex = 0;
//           } else {
//             onQuizComplete();
//           }
//         }
//       } else {
//         // If still reviewing, check round time again
//         if (controller.remainingRoundTime <= 0) {
//           onQuizComplete();
//         } else if (incorrectIndex < incorrectQuestions.length - 1) {
//           incorrectIndex++;
//         } else {
//           onQuizComplete();
//         }
//       }
//     });
//   }

//   void onQuizComplete() {
//     if (isQuizCompleted) return;
//     isQuizCompleted = true;

//     controller.stopAllTimers();

//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (_) => ResultScreen(
//           score: controller.score,
//           levels: controller.levels,
//           controller: controller,
//           roundCorrect: roundCorrect,
//           roundIncorrect: roundIncorrect,
//           timeTaken: controller.elapsedRoundTime,
//           isQuizCompleted: controller.currentLevelIndex >= controller.levels.length,
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     controller.stopAllTimers();
//     _animController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final question = reviewingIncorrect
//         ? incorrectQuestions[incorrectIndex]
//         : controller.currentQuestion;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Level ${controller.currentLevelIndex + 1} - Round ${controller.currentRoundIndex + 1}',
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         backgroundColor: const Color(0xFF87CEEB),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TimerProgressWidget(
//               remainingTime: controller.remainingQuestionTime,
//               totalDuration: question.timeLimit,
//               isStopped: isTimeUp || selectedAnswer != null,
//             ),
//             const SizedBox(height: 16),
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.yellow[100],
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(color: Colors.orange.withOpacity(0.3), blurRadius: 8),
//                 ],
//               ),
//               child: Column(
//                 children: [
//                   Text(
//                     reviewingIncorrect
//                         ? 'Review Question ${incorrectIndex + 1} of ${incorrectQuestions.length}'
//                         : 'Question ${controller.currentQuestionIndex + 1} of ${controller.currentRound.questions.length}',
//                     style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     question.question,
//                     style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                     textAlign: TextAlign.center,
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),
//             ...question.options.map((option) {
//               final isSelected = selectedAnswer == option;
//               final isCorrect = option == question.answer;
//               final shouldZoom = (isSelected || isCorrect) && showCorrectAnswer;

//               final bgColor = !showCorrectAnswer
//                   ? Colors.blue
//                   : isCorrect
//                       ? Colors.green
//                       : isSelected
//                           ? Colors.red
//                           : Colors.grey;

//               final textColor = !showCorrectAnswer
//                   ? Colors.white
//                   : isCorrect || isSelected
//                       ? Colors.white
//                       : Colors.black;

//               return ScaleTransition(
//                 scale: shouldZoom ? _scaleAnim : const AlwaysStoppedAnimation(1.0),
//                 child: Container(
//                   margin: const EdgeInsets.symmetric(vertical: 6),
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: bgColor,
//                       foregroundColor: textColor,
//                       minimumSize: const Size(double.infinity, 50),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                     ),
//                     onPressed: selectedAnswer == null ? () => submitAnswer(option) : null,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Text(option, style: TextStyle(fontSize: 18, color: textColor)),
//                         ),
//                         if (showCorrectAnswer && (isSelected || isCorrect))
//                           Icon(isCorrect ? Icons.check : Icons.close, color: Colors.white),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             }).toList(),
//             const Spacer(),
//             if (isTimeUp && selectedAnswer == null)
//               const Padding(
//                 padding: EdgeInsets.only(bottom: 100),
//                 child: Text(
//                   "Time's up!",
//                   style: TextStyle(fontSize: 20, color: Colors.red),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class QuizScreen extends StatefulWidget {
//   final QuizController controller;
//   final List<Level> levels;

//   const QuizScreen({Key? key, required this.controller, required this.levels}) : super(key: key);

//   @override
//   State<QuizScreen> createState() => _QuizScreenState();
// }

// class _QuizScreenState extends State<QuizScreen> with SingleTickerProviderStateMixin {
//   late QuizController controller;
//   String? selectedAnswer;
//   int roundCorrect = 0;
//   int roundIncorrect = 0;
//   bool showCorrectAnswer = false;
//   bool isTimeUp = false;
//   List<Question> incorrectQuestions = [];
//   bool reviewingIncorrect = false;
//   int incorrectIndex = 0;
//    bool isQuizCompleted = false;
//   late AnimationController _animController;
//   late Animation<double> _scaleAnim;
//  int t=0;
//   @override
//   void initState() {
//     super.initState();
//     controller = widget.controller;

//     _animController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 400),
//     );
//     _scaleAnim = Tween<double>(begin: 1.0, end: 1.1)
//         .chain(CurveTween(curve: Curves.elasticInOut))
//         .animate(_animController);

//     controller.onRoundTick = (_) {
//       setState(() {});
//     };

//     controller.onQuestionTick = (_) {
//       setState(() {});
//     };

//     controller.onQuestionTimeUp = () {
//       setState(() {
//         isTimeUp = true;
//         showCorrectAnswer = true;
//       });

//       Future.delayed(const Duration(milliseconds: 1500), () {
//         if (mounted && controller.remainingRoundTime > 0) {
//           onNextStep();
//         }
//       });
//     };

//     controller.onRoundComplete = () {

//       debugPrint("⏳❌ Round Timer Completed — Forcing exit");
//       onQuizComplete();
//     };

//     controller.onQuizComplete = onQuizComplete;

//     controller.startRoundTimer();
//     controller.startQuestionTimer();
//   }

//   void submitAnswer(String answer) {
//      if (selectedAnswer != null || isTimeUp) return;

//     setState(() {
//       selectedAnswer = answer;
//       controller.submitAnswer(answer);
//       showCorrectAnswer = true;
//       isTimeUp = true;
//     });

//     _animController.forward(from: 0.0);

//     final isCorrect = answer == controller.currentQuestion.answer;
//     if (isCorrect) {

      

      
     
//       roundCorrect++;
//     } else {
//       roundIncorrect++;
//       incorrectQuestions.add(controller.currentQuestion);
//     }

//     Future.delayed(const Duration(milliseconds: 1500), () {
//       if (mounted && controller.remainingRoundTime > 0) {
//         onNextStep();
//       }
//     });
//   }

//   void onNextStep() {
//     if (isQuizCompleted) return;

//     setState(() {
//       selectedAnswer = null;
//       showCorrectAnswer = false;
//       isTimeUp = false;

//       if (controller.remainingRoundTime <= 0) {
//         debugPrint("⏳⛔ Round timer finished — exiting now");
//         onQuizComplete();
//         return;
//       }

//       if (!reviewingIncorrect) {
//         if (controller.hasNextQuestion()) {
//           controller.next();
//         } else {
//           if (incorrectQuestions.isNotEmpty) {
//             reviewingIncorrect = true;
//             incorrectIndex = 0;
//             debugPrint("🔁 Starting review of ${incorrectQuestions.length} incorrect questions");
//           } else {
//             onQuizComplete();
//           }


//   //          if (incorrectQuestions.isNotEmpty && incorrectIndex < incorrectQuestions.length - 1) {
//   //   incorrectIndex++;
//   // } else if (incorrectQuestions.isNotEmpty && incorrectIndex == incorrectQuestions.length - 1) {
//   //   // ✅ Show last question if just one left
//   //   incorrectIndex++;
//   // } else {
//   //   onQuizComplete();
//   // }
//         }
//       } else {
//         if (controller.remainingRoundTime <= 0) {
//           onQuizComplete();
//           return;
//         }

//         if (incorrectIndex < incorrectQuestions.length - 1) {
//           incorrectIndex++;
//         } else {
//           onQuizComplete();
//         }
//       }
//     });
//   }

//   void onQuizComplete() {
//     if (isQuizCompleted) return;
//     isQuizCompleted = true;

//     controller.stopAllTimers();
//     // QuizProgress.saveProgress(
//     //   controller.currentLevelIndex,
//     //   controller.currentRoundIndex,
//     //   controller.currentQuestionIndex,
//     //   controller.score,
      
//     // );

//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (_) => ResultScreen(
//           score: controller.score,
//           levels: controller.levels,
//           controller: controller,
//           roundCorrect: roundCorrect,
//           roundIncorrect: roundIncorrect,
//           timeTaken: controller.elapsedRoundTime,
//           isQuizCompleted: controller.currentLevelIndex >= controller.levels.length,
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     controller.stopAllTimers();
//     _animController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final question = reviewingIncorrect
//         ? incorrectQuestions[incorrectIndex]
//         : controller.currentQuestion;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Level ${controller.currentLevelIndex + 1} - Round ${controller.currentRoundIndex + 1}',
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         backgroundColor: const Color(0xFF87CEEB),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TimerProgressWidget(
//               remainingTime: controller.remainingQuestionTime,
//               totalDuration: question.timeLimit,
//               isStopped: isTimeUp || selectedAnswer != null,
//             ),
//             const SizedBox(height: 16),
//             Container(
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 color: Colors.yellow[100],
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(color: Colors.orange.withOpacity(0.3), blurRadius: 8),
//                 ],
//               ),
//               child: Column(
//                 children: [
//                   Text(
//                     reviewingIncorrect
//                         ? 'Review Question ${incorrectIndex + 1} of ${incorrectQuestions.length}'
//                         : 'Question ${controller.currentQuestionIndex + 1} of ${controller.currentRound.questions.length}',
//                     style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     question.question,
//                     style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                     textAlign: TextAlign.center,
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 20),
//             ...question.options.map((option) {
//               final isSelected = selectedAnswer == option;
//               final isCorrect = option == question.answer;
//               final shouldZoom = (isSelected || isCorrect) && showCorrectAnswer;

//               final bgColor = !showCorrectAnswer
//                   ? Colors.blue
//                   : isCorrect
//                       ? Colors.green
//                       : isSelected
//                           ? Colors.red
//                           : Colors.grey;
//               final textColor = !showCorrectAnswer
//                   ? Colors.white
//                   : isCorrect || isSelected
//                       ? Colors.white
//                       : Colors.black;

//               return ScaleTransition(
//                 scale: shouldZoom ? _scaleAnim : const AlwaysStoppedAnimation(1.0),
//                 child: Container(
//                   margin: const EdgeInsets.symmetric(vertical: 6),
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: bgColor,
//                       foregroundColor: textColor,
//                       minimumSize: const Size(double.infinity, 50),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                     ),
//                     onPressed: selectedAnswer == null ? () => submitAnswer(option) : null,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Text(option, style: TextStyle(fontSize: 18, color: textColor)),
//                         ),
//                         if (showCorrectAnswer && (isSelected || isCorrect))
//                           Icon(isCorrect ? Icons.check : Icons.close, color: Colors.white),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             }).toList(),
//             const Spacer(),
//             if (isTimeUp && selectedAnswer == null)
//               const Padding(
//                 padding: EdgeInsets.only(bottom: 100),
//                 child: Text(
//                   "Time's up!",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

