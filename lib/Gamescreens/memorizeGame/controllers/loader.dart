import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:task_1/Gamescreens/memorizeGame/components/views/memory_game.dart';

Future<List<GameLevel>> loadLevelsFromJson() async {
  final jsonStr = await rootBundle.loadString('assets/rounds.json');
  final Map<String, dynamic> jsonMap = json.decode(jsonStr);

  final levels = (jsonMap['levels'] as List)
      .map((lvl) => GameLevel.fromJson(lvl))
      .toList();

  return levels;
}
