// import 'package:flutter/material.dart';
// import '/Gamescreens/QuizScreen/quiz_service.dart';
// // import 'package:task_1/quizScreen/quiz_service.dart';

// import 'result_screen.dart';

// class QuizScreen extends StatefulWidget {
//   const QuizScreen({super.key});

//   @override
//   State<QuizScreen> createState() => _QuizScreenState();
// }

// class _QuizScreenState extends State<QuizScreen> {
//   final QuizService quizService = QuizService();

//   @override
//   void initState() {
//     super.initState();
//     quizService.loadQuestions().then((_) {
//       setState(() {});
//     });
//   }

//   void handleAnswerSelection(int index) {
//     setState(() {
//       quizService.selectAnswer(index);
//     });
//   }

//   void handleNextOrFinish() {
//     if (!quizService.validateAnswer()) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('Please select an answer')));
//       return;
//     }

//     quizService.submitAnswer();

//     if (quizService.hasNextQuestion()) {
//       setState(() {
//         quizService.nextQuestion();
//       });
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => ResultScreen(quizService: quizService),
//         ),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (quizService.isLoading) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     if (quizService.errorMessage != null) {
//       return Scaffold(body: Center(child: Text(quizService.errorMessage!)));
//     }

//     if (quizService.questions.isEmpty) {
//       return const Scaffold(
//         body: Center(child: Text('No questions available')),
//       );
//     }

//     final currentQuestion =
//         quizService.questions[quizService.currentQuestionIndex];

//     return Scaffold(
//       backgroundColor: Colors.deepPurpleAccent,
//       appBar: AppBar(
//         title: const Text(
//           'Quiz',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 27,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.deepPurpleAccent,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Question ${quizService.currentQuestionIndex + 1} of ${quizService.getTotalQuestions()}',
//               style: const TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//             Text(
//               '-----------------------------',
//               style: TextStyle(
//                 fontSize: 28,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.withOpacity(0.5),
//                     spreadRadius: 2,
//                     blurRadius: 3,
//                   ),
//                 ],
//               ),
//               child: Text(
//                 currentQuestion.question,
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 16),
//             ...currentQuestion.options.asMap().entries.map((entry) {
//               final index = entry.key;
//               final option = entry.value;
//               final isSelected = quizService.selectedAnswerIndex == index;
//               final isCorrect = index == currentQuestion.answer;
//               final isAnswerSelected = quizService.selectedAnswerIndex != null;

//               Color backgroundColor = Colors.white;
//               Color textColor = Colors.black;
//               Widget? trailingIcon;

//               if (isAnswerSelected) {
//                 if (isCorrect) {
//                   backgroundColor = Colors.green[600]!;
//                   textColor = Colors.green[800]!;
//                   trailingIcon = const Icon(
//                     Icons.check_circle,
//                     color: Colors.green,
//                   );
//                 } else if (isSelected) {
//                   backgroundColor = Colors.red[600]!;
//                   textColor = Colors.red[800]!;
//                   trailingIcon = const Icon(Icons.cancel, color: Colors.red);
//                 }
//               }

//               return Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 8.0),
//                 child: ElevatedButton(
//                   onPressed:
//                       isAnswerSelected
//                           ? null
//                           : () => handleAnswerSelection(index),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: backgroundColor,
//                     foregroundColor: textColor,
//                     padding: const EdgeInsets.symmetric(
//                       vertical: 16,
//                       horizontal: 16,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                       side: BorderSide(color: Colors.grey[300]!),
//                     ),
//                     elevation: 2,
//                     minimumSize: const Size(double.infinity, 50),
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Expanded(
//                         child: Text(
//                           option,
//                           style: TextStyle(fontSize: 16, color: textColor),
//                         ),
//                       ),
//                       if (trailingIcon != null) trailingIcon,
//                     ],
//                   ),
//                 ),
//               );
//             }),
//             const Spacer(),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: handleNextOrFinish,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color.fromARGB(255, 121, 171, 6),
//                   padding: const EdgeInsets.symmetric(vertical: 13),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: Text(
//                   quizService.hasNextQuestion() ? 'Next' : 'Finish',
//                   style: const TextStyle(fontSize: 18, color: Colors.white),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
