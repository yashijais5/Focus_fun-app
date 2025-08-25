import 'dart:math';

class LevelModel {
  final String instruction;
  final String rule;
  final String type; // "number" or "image"
  final int? value;
  final List<String>? images;
  final String? hint; // 👈 added hint

  LevelModel({
    required this.instruction,
    required this.rule,
    required this.type,
    this.value,
    this.images,
    this.hint, // 👈 include hint in constructor
  });

  factory LevelModel.fromJson(Map<String, dynamic> json) {
    return LevelModel(
      instruction: json['instruction'],
      rule: json['rule'],
      type: json['type'],
      value: json['value'],
      images: json['images'] != null ? List<String>.from(json['images']) : null,
      hint: json['hint'], // 👈 map hint from JSON
    );
  }

  bool checkAnswer(int candidate) {
    if (type == "number") {
      switch (rule) {
        case "even":
          return candidate % 2 == 0;
        case "odd":
          return candidate % 2 != 0;
        case "prime":
          return _isPrime(candidate);
        case "multiple":
          return value != null && candidate % value! == 0;
        case "square":
          return (sqrt(candidate) % 1 == 0);
        case "greater_than":
          return value != null && candidate > value!;
        case "less_than":
          return value != null && candidate < value!;
      }
    }
    return false; // handled differently for images
  }

  bool checkImage(String candidate) {
    if (type == "image" && images != null && value != null) {
      return candidate == images![value!];
    }
    return false;
  }

  bool _isPrime(int n) {
    if (n < 2) return false;
    for (int i = 2; i <= sqrt(n).floor(); i++) {
      if (n % i == 0) return false;
    }
    return true;
  }
}


