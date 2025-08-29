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
class Option {
  final String text;
  final String? optionImage;
  final String? optionSound;

  Option({
    required this.text,
    this.optionImage,
    this.optionSound,
  });

  factory Option.fromJson(Map<String, dynamic> json) {
    return Option(
      text: json['text'],
      optionImage: json['optionImage'],
      optionSound: json['optionSound'],
    );
  }

  Map<String, dynamic> toJson() => {
        "text": text,
        "optionImage": optionImage,
        "optionSound": optionSound,
      };
}

class Question {
  final String question;
  final String? questionImage;
  final String? questionSound;
  final List<Option> options;
  final String answer;
  final int questionTimer;

  Question({
    required this.question,
    this.questionImage,
    this.questionSound,
    required this.options,
    required this.answer,
    required this.questionTimer,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      question: json['question'],
      questionImage: json['questionImage'],
      questionSound: json['questionSound'],
      options: (json['options'] as List)
          .map((e) => Option.fromJson(e))
          .toList(),
      answer: json['answer'],
      questionTimer: json['questionTimer'],
    );
  }

  Map<String, dynamic> toJson() => {
        "question": question,
        "questionImage": questionImage,
        "questionSound": questionSound,
        "options": options.map((e) => e.toJson()).toList(),
        "answer": answer,
        "questionTimer": questionTimer,
      };
}
