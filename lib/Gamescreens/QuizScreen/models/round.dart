// import 'question.dart';

// class Round {
//   final int roundNumber;
//   final String complexity;
//   final int roundTime;
//   final List<Question> questions;

//   Round({ required this.roundNumber, required this.complexity, required this.roundTime, required this.questions });

//   factory Round.fromJson(Map<String, dynamic> json) {
//     return Round(
//       roundNumber: json['roundNumber'],
//       complexity: json['complexity'],
//       roundTime: json['roundTime'],
//       questions: (json['questions'] as List)
//           .map((q) => Question.fromJson(q))
//           .toList(),
//     );
//   }
// }
import 'question.dart';

class Round {
  final int roundNumber;
  final String difficulty;
  final int timeLimit;
  final List<Question> questions;

  Round({
    required this.roundNumber,
    required this.difficulty,
    required this.timeLimit,
    required this.questions,
  });

  factory Round.fromJson(Map<String, dynamic> json) {
    return Round(
      roundNumber: json['round'],
      difficulty: json['difficulty'],
      timeLimit: json['timeLimit'] ?? json['resultScreenTimer'] ?? 30,
      questions:
          (json['questions'] as List).map((q) => Question.fromJson(q)).toList(),
    );
  }
}