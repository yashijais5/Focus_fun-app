// class Question {
//   final String question;
//   final List<String> options;
//   final String answer;
//   final int timer;

//   Question({
//     required this.question,
//     required this.options,
//     required this.answer,
//     required this.timer,
//   });

//   factory Question.fromJson(Map<String, dynamic> json) {
//     return Question(
//       question: json['question'],
//       options: List<String>.from(json['options']),
//       answer: json['answer'],
//       timer: json['questionTimer'] ?? json['timeLimit'] ?? 15,
//     );
//   }
// }
class Question {
  final String question;
  final List<String> options;
  final String answer;
  final int timeLimit;

  Question({
    required this.question,
    required this.options,
    required this.answer,
    required this.timeLimit,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      question: json['question'],
      options: List<String>.from(json['options']),
      answer: json['answer'],
      timeLimit: json['questionTimer']?? json['timeLimit']   ?? 10,
    );
  }
}