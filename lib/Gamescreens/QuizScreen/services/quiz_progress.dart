import 'package:shared_preferences/shared_preferences.dart';

class QuizProgress {
  static Future<void> saveProgress(int level, int round, int question, int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('level', level);
    await prefs.setInt('round', round);
    await prefs.setInt('question', question);
    await prefs.setInt('score', score);
  }

  static Future<Map<String, int>> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'level': prefs.getInt('level') ?? 0,
      'round': prefs.getInt('round') ?? 0,
      'question': prefs.getInt('question') ?? 0,
      'score': prefs.getInt('score') ?? 0,
    };
  }

  static Future<void> resetProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
