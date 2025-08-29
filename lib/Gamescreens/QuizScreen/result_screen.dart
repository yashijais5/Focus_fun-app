// import 'package:flutter/material.dart';
// import '/Gamescreens/QuizScreen/quiz_service.dart';
// import '/Screens/homepage.dart';
// import 'quiz_screen.dart';

// class ResultScreen extends StatelessWidget {
//   final QuizService quizService;

//   const ResultScreen({super.key, required this.quizService});

//   @override
//   Widget build(BuildContext context) {
//     final int correctAnswers = quizService.getCorrectAnswers();
//     final int totalQuestions = quizService.getTotalQuestions();
//     final int incorrectAnswers = totalQuestions - correctAnswers;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Quiz Result'),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Text(
//                 'Quiz Completed!',
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 'Correct Answers: $correctAnswers',
//                 style: const TextStyle(fontSize: 18, color: Colors.green),
//               ),
//               Text(
//                 'Incorrect Answers: $incorrectAnswers',
//                 style: const TextStyle(fontSize: 18, color: Colors.red),
//               ),
//               const SizedBox(height: 32),
//               ElevatedButton(
//                 onPressed: () {
//                   quizService.resetQuiz();
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(builder: (context) => const QuizScreen()),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blue,
//                   padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: const Text(
//                   'Restart Quiz',
//                   style: TextStyle(fontSize: 18, color: Colors.white),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               ElevatedButton(
//                 onPressed: () {
//                   quizService.resetQuiz();
//                   Navigator.pushAndRemoveUntil(
//                     context,
//                     MaterialPageRoute(builder: (context) => Homepage()),
//                     (route) => false,
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.grey,
//                   padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: const Text(
//                   'Back to Home Page',
//                   style: TextStyle(fontSize: 18, color: Colors.white),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }