import 'package:shared_preferences/shared_preferences.dart';

class GameProgress {
  static const String _levelKey = 'level';
  static const String _roundKey = 'round';

  /// Load level and round progress
  static Future<Map<String, int>> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'level': prefs.getInt(_levelKey) ?? 0,
      'round': prefs.getInt(_roundKey) ?? 0,
    };
  }

  /// Save level and round progress
  static Future<void> saveProgress(int level, int round) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_levelKey, level);
    await prefs.setInt(_roundKey, round);
  }

  /// Reset progress to start from 0
  static Future<void> resetProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_levelKey, 0);
    await prefs.setInt(_roundKey, 0);
  }
}

