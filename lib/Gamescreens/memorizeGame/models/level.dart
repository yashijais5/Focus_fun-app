import 'package:task_1/Gamescreens/memorizeGame/models/round.dart';

class GameData {
  final List<LevelModel> levels;

  GameData({required this.levels});

  factory GameData.fromJson(Map<String, dynamic> json) {
    return GameData(
      levels: (json['levels'] as List)
          .map((e) => LevelModel.fromJson(e))
          .toList(),
    );
  }
}

class LevelModel {
  final int level;
  final List<RoundModel> rounds;

  LevelModel({required this.level, required this.rounds});

  factory LevelModel.fromJson(Map<String, dynamic> json) {
    return LevelModel(
      level: json['level'],
      rounds: (json['rounds'] as List)
          .map((e) => RoundModel.fromJson(e))
          .toList(),
    );
  }
}


