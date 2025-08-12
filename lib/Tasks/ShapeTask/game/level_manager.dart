import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import '../models/level_model.dart';

class LevelManager {
  static final List<LevelModel> _levels = [];
  static final Set<int> _usedIndices = {};

  static Future<void> loadLevels() async {
  final jsonStr = await rootBundle.loadString('assets/levels/bubble_level.json');
  final Map<String, dynamic> jsonData = json.decode(jsonStr); // decode as Map
  final List<dynamic> levelList = jsonData['levels']; // extract the 'levels' list

  _levels.clear();
  _levels.addAll(levelList.map((e) => LevelModel.fromJson(e)));
}

  static LevelModel getRandomLevel() {
    final available = List.generate(_levels.length, (i) => i)..removeWhere(_usedIndices.contains);
    if (available.isEmpty) _usedIndices.clear();
    final index = available[Random().nextInt(available.length)];
    _usedIndices.add(index);
    return _levels[index];
  }
}
