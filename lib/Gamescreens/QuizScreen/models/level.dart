// // import 'question.dart';

// // class Level {
// //   final int level;
// //   final String category; // ✅ renamed from title
// //   final int roundTime;   // ✅ mapped from timeLimit
// //   final List<Question> questions;

// //   Level({
// //     required this.level,
// //     required this.category,
// //     required this.roundTime,
// //     required this.questions,
// //   });

// //   factory Level.fromJson(Map<String, dynamic> json) {
// //     return Level(
// //       level: json['level'],
// //       category: json['category'], // ✅ correct key
// //       roundTime: json['timeLimit'] ?? 60, // ✅ correct key
// //       questions: (json['questions'] as List)
// //           .map((q) => Question.fromJson(q))
// //           .toList(),
// //     );
// //   }
// // }
// import 'round.dart';

// class Level {
//   final int level;
//   final List<Round> rounds;

//   Level({ required this.level, required this.rounds });

//   factory Level.fromJson(Map<String, dynamic> json) {
//     return Level(
//       level: json['level'],
//       rounds: (json['rounds'] as List)
//           .map((r) => Round.fromJson(r))
//           .toList(),
//     );
//   }
// }

import 'round.dart';

class Level {
  final int levelNumber;
  final String quizName;
  final List<Round> rounds;

  Level({
    required this.levelNumber,
    required this.quizName,
    required this.rounds,
  });

  factory Level.fromJson(Map<String, dynamic> json) {
    return Level(
      levelNumber: json['level'],
      quizName: json['QuizName'] ?? json['title'] ?? '',
      rounds:
          (json['rounds'] as List).map((r) => Round.fromJson(r)).toList(),
    );
  }
}
