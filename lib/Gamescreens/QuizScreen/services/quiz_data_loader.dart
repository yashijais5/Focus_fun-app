import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/level.dart';

class QuizDataLoader {
  static Future<List<Level>> loadLevels(String path) async {
    final jsonStr = await rootBundle.loadString(path);
    final data = json.decode(jsonStr) as Map<String, dynamic>;
    return (data['levels'] as List)
        .map((e) => Level.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
