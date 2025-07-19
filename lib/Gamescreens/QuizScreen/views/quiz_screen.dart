import 'package:flutter/material.dart';
import 'package:task_1/QuizScreen/controllers/quiz_controller.dart';
import 'package:task_1/QuizScreen/models/level.dart';
import 'package:task_1/QuizScreen/models/question.dart';
import 'package:task_1/QuizScreen/services/quiz_progress.dart';
//import 'package:task_1/QuizScreen/services/quiz_progress.dart';
import 'package:task_1/QuizScreen/services/timer_progress_widget.dart';
import 'result_screen.dart';


class QuizScreen extends StatefulWidget {
  final QuizController controller;
  final List<Level> levels;

  const QuizScreen({Key? key, required this.controller, required this.levels}) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with SingleTickerProviderStateMixin {
  late QuizController controller;
  String? selectedAnswer;
  int roundCorrect = 0;
  int roundIncorrect = 0;
  bool showCorrectAnswer = false;
  bool isTimeUp = false;
  bool reviewingIncorrect = false;
  int incorrectIndex = 0;
  bool isQuizCompleted = false;

  List<Question> allRoundQuestions = [];
  List<Question> correctQuestions = [];
  List<Question> incorrectQuestions = [];

  late AnimationController _animController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    controller = widget.controller;

    allRoundQuestions = List.from(controller.currentRound.questions);

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 1.1)
        .chain(CurveTween(curve: Curves.elasticInOut))
        .animate(_animController);

    controller.onRoundTick = (_) => setState(() {});
    controller.onQuestionTick = (_) => setState(() {});

    controller.onQuestionTimeUp = () {
      setState(() {
        isTimeUp = true;
        showCorrectAnswer = true;
      });

      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted && controller.remainingRoundTime > 0) {
          onNextStep();
        }
      });
    };

    controller.onRoundComplete = () => onQuizComplete();
    controller.onQuizComplete = onQuizComplete;

    controller.startRoundTimer();
    controller.startQuestionTimer();
  }

  void submitAnswer(String answer) {
    if (selectedAnswer != null || isTimeUp) return;

    setState(() {
      selectedAnswer = answer;
      controller.submitAnswer(answer);
      showCorrectAnswer = true;
      isTimeUp = true;
    });

    _animController.forward(from: 0.0);

    final isCorrect = answer == controller.currentQuestion.answer;
    if (isCorrect) {
      correctQuestions.add(controller.currentQuestion);
      roundCorrect++;
    } else {
      incorrectQuestions.add(controller.currentQuestion);
      roundIncorrect++;
    }

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted && controller.remainingRoundTime > 0) {
        onNextStep();
      }
    });
  }

  void onNextStep() {
    if (isQuizCompleted) return;

    setState(() {
      selectedAnswer = null;
      showCorrectAnswer = false;
      isTimeUp = false;

      if (controller.remainingRoundTime <= 0) {
        onQuizComplete();
        return;
      }

      if (!reviewingIncorrect) {
        if (controller.hasNextQuestion()) {
          controller.next();
        } else {
          if (controller.remainingRoundTime > 0 && incorrectQuestions.isNotEmpty) {
            reviewingIncorrect = true;
            incorrectIndex = 0;
          } else {
            onQuizComplete();
          }
        }
      } else {
        if (controller.remainingRoundTime <= 0) {
          onQuizComplete();
          return;
        }

        if (incorrectIndex < incorrectQuestions.length - 1) {
          incorrectIndex++;
        } else {
          onQuizComplete();
        }
      }
    });
  }


void onQuizComplete() {
  if (isQuizCompleted) return;
  isQuizCompleted = true;

  controller.stopAllTimers();

  // ✅ Handle round and level progression
  if (controller.currentRoundIndex + 1 < controller.levels[controller.currentLevelIndex].rounds.length) {
    // Move to next round in current level
    controller.currentRoundIndex++;
    controller.currentQuestionIndex = 0;
  } else {
    // All rounds finished in current level
    controller.currentLevelIndex++;
    controller.currentRoundIndex = 0;
    controller.currentQuestionIndex = 0;
  }

  // ✅ Save updated progress
  QuizProgress.saveProgress(
    controller.currentLevelIndex,
    controller.currentRoundIndex,
    controller.currentQuestionIndex,
    controller.score,
  );

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => ResultScreen(
        score: controller.score,
        levels: controller.levels,
        controller: controller,
        roundCorrect: roundCorrect,
        roundIncorrect: roundIncorrect,
        timeTaken: controller.elapsedRoundTime,
        isQuizCompleted: controller.currentLevelIndex >= controller.levels.length,
      ),
    ),
  );
}

  // void onQuizComplete() {
  //   if (isQuizCompleted) return;
  //   isQuizCompleted = true;
    

    
  //   controller.stopAllTimers();
  //    QuizProgress.saveProgress(
  //     currentLevelIndex,
  //     currentRoundIndex,
  //     currentQuestionIndex,
  //     score,
  //   );


  //   Navigator.pushReplacement(
  //     context,
  //     MaterialPageRoute(
  //       builder: (_) => ResultScreen(
  //         score: controller.score,
  //         levels: controller.levels,
  //         controller: controller,
  //         roundCorrect: roundCorrect,
  //         roundIncorrect: roundIncorrect,
  //         timeTaken: controller.elapsedRoundTime,
  //         isQuizCompleted: controller.currentLevelIndex >= controller.levels.length,
  //       ),
  //     ),
  //   );
  // }

  @override
  void dispose() {
    controller.stopAllTimers();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = reviewingIncorrect
        ? incorrectQuestions[incorrectIndex]
        : controller.currentQuestion;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Level ${controller.currentLevelIndex + 1} - Round ${controller.currentRoundIndex + 1}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF87CEEB),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TimerProgressWidget(
              remainingTime: controller.remainingQuestionTime,
              totalDuration: question.timeLimit,
              isStopped: isTimeUp || selectedAnswer != null,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.yellow[100],
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.orange.withOpacity(0.3), blurRadius: 8),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    reviewingIncorrect
                        ? 'Review Question ${incorrectIndex + 1} of ${incorrectQuestions.length}'
                        : 'Question ${controller.currentQuestionIndex + 1} of ${controller.currentRound.questions.length}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    question.question,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ...question.options.map((option) {
              final isSelected = selectedAnswer == option;
              final isCorrect = option == question.answer;
              final shouldZoom = (isSelected || isCorrect) && showCorrectAnswer;

              final bgColor = !showCorrectAnswer
                  ? Colors.blue
                  : isCorrect
                      ? Colors.green
                      : isSelected
                          ? Colors.red
                          : Colors.grey;
              final textColor = !showCorrectAnswer
                  ? Colors.white
                  : isCorrect || isSelected
                      ? Colors.white
                      : Colors.black;

              return ScaleTransition(
                scale: shouldZoom ? _scaleAnim : const AlwaysStoppedAnimation(1.0),
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: bgColor,
                      foregroundColor: textColor,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: selectedAnswer == null && !isTimeUp
                        ? () => submitAnswer(option)
                        : null,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(option, style: TextStyle(fontSize: 18, color: textColor)),
                        ),
                        if (showCorrectAnswer && (isSelected || isCorrect))
                          Icon(isCorrect ? Icons.check : Icons.close, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
            const Spacer(),
            if (isTimeUp && selectedAnswer == null)
              const Padding(
                padding: EdgeInsets.only(bottom: 100),
                child: Text("Time's up!", style: TextStyle(fontSize: 18, color: Colors.red)),
              ),
          ],
        ),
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

