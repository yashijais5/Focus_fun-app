import 'dart:math';

class LevelModel {
  final String instruction;
  final String rule;
  final int? value;
  final int? min;
  final int? max;
  final List<int>? values;

  LevelModel({
    required this.instruction,
    required this.rule,
    this.value,
    this.min,
    this.max,
    this.values,
  });

  factory LevelModel.fromJson(Map<String, dynamic> json) {
    return LevelModel(
      instruction: json['instruction'],
      rule: json['rule'],
      value: json['value'],
      min: json['min'],
      max: json['max'],
      values: json['values'] != null ? List<int>.from(json['values']) : null,
    );
  }

  bool checkAnswer(int number) {
    switch (rule) {
      case 'even':
        return number % 2 == 0;
      case 'odd':
        return number % 2 != 0;
      case 'multiple':
        return value != null && number % value! == 0;
      case 'greater_than':
        return value != null && number > value!;
      case 'less_than':
        return value != null && number < value!;
      case 'prime':
        return _isPrime(number);
      case 'range':
        return min != null && max != null && number >= min! && number <= max!;
      case 'not_multiple_of':
        return values != null && values!.every((v) => number % v != 0);
      case 'perfect_square':
        final root = sqrt(number).toInt();
        return root * root == number;
      case 'ends_with':
        return value != null && number % 10 == value!;
      case 'custom_list':
        return values != null && values!.contains(number);
      case 'multiple_of_all':
        return values != null && values!.every((v) => number % v == 0);
      default:
        return false;
    }
  }

  bool _isPrime(int n) {
    if (n < 2) return false;
    for (int i = 2; i <= sqrt(n).toInt(); i++) {
      if (n % i == 0) return false;
    }
    return true;
  }
}
