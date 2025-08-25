import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import '../models/level_model.dart';

class LevelManager {
  static final List<LevelModel> _levels = [];
  static final Set<int> _usedIndices = {};
  static bool _isLoaded = false;

  /// Load levels once from JSON
  static Future<void> loadLevels() async {
    if (_isLoaded) return; // avoid reloading
    
    try {
      final jsonStr = await rootBundle.loadString('assets/levels/bubble_level.json');
      final Map<String, dynamic> jsonData = json.decode(jsonStr);

      if (jsonData.containsKey('levels') && jsonData['levels'] is List) {
        final List<dynamic> levelList = jsonData['levels'];
        _levels
          ..clear()
          ..addAll(levelList.map((e) => LevelModel.fromJson(e)));
        _isLoaded = true;
      } else {
        throw Exception("Invalid JSON: 'levels' key not found or not a List.");
      }
    } catch (e) {
      print("Error loading levels: $e");
      rethrow;
    }
  }

  /// Get a random level without repetition until all are used
  static LevelModel getRandomLevel() {
    if (_levels.isEmpty) {
      throw Exception("Levels not loaded. Call loadLevels() first.");
    }

    final available = List.generate(_levels.length, (i) => i)
      ..removeWhere(_usedIndices.contains);

    if (available.isEmpty) {
      _usedIndices.clear(); // reset when all levels used
      available.addAll(List.generate(_levels.length, (i) => i));
    }

    final index = available[Random().nextInt(available.length)];
    _usedIndices.add(index);
    return _levels[index];
  }

  /// Reset used levels
  static void reset() {
    _usedIndices.clear();
  }
}

