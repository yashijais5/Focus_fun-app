import 'package:shared_preferences/shared_preferences.dart';
import '../models/memory_game.dart';

class GameProgressController {
  static const _levelKey = 'currentLevel';
  static const _roundKey = 'currentRound';
  static const _gameCompletedKey = 'gameCompleted'; // ✅ NEW

  final List<GameLevel> levels;

  GameProgressController({required this.levels});

  int currentLevel = 0;
  int currentRound = 0;

  Future<void> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    currentLevel = prefs.getInt(_levelKey) ?? 0;
    currentRound = prefs.getInt(_roundKey) ?? 0;
  }
 bool isLastLevel() {
  return currentLevel == levels.length - 1;
}

bool isLastRound() {
  final currentLevel1 = levels[currentLevel];
  return currentRound == currentLevel1.rounds.length - 1;
}
  Future<void> saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_levelKey, currentLevel);
    await prefs.setInt(_roundKey, currentRound);
  }

  Future<void> markGameCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_gameCompletedKey, true);
  }

  Future<bool> isGameCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_gameCompletedKey) ?? false;
  }

  bool advanceRound()  {
    if (currentRound + 1 < levels[currentLevel].rounds.length) {
      currentRound++;
      saveProgress();
      return true;
    } else if (currentLevel + 1 < levels.length) {
      currentLevel++;
      currentRound = 0;
       saveProgress();
      return true;
    } else {
      // All levels and rounds finished
     markGameCompleted();
      return false;
    }
  }

  void resetProgress() async {
    final prefs = await SharedPreferences.getInstance();
    currentLevel = 0;
    currentRound = 0;
    await prefs.setInt(_levelKey, currentLevel);
    await prefs.setInt(_roundKey, currentRound);
    await prefs.setBool(_gameCompletedKey, false); // reset completion
  }


  bool isUnlocked(int index) {
    return index <= currentLevel;
  }

  bool isCompleted(int index) {
    return index < currentLevel;
  }
}





// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:task_1/Gamescreens/memorizeGame/components/views/memory_game.dart';

// class GameProgressController {
//   static const _levelKey = 'currentLevel';
//   static const _roundKey = 'currentRound';
//    final List<GameLevel> levels;
//    GameProgressController({required this.levels});
//   int currentLevel = 0;
//   int currentRound = 0;

//   Future<void> loadProgress() async {
//     final prefs = await SharedPreferences.getInstance();
//     currentLevel = prefs.getInt(_levelKey) ?? 0;
//     currentRound = prefs.getInt(_roundKey) ?? 0;

//     if (currentLevel >= levels.length) {
//     currentLevel = levels.length - 1;
//   }

//   if (currentRound >= levels[currentLevel].rounds.length) {
//     currentRound = 0;
//   }
//   }

//   Future<void> saveProgress() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setInt(_levelKey, currentLevel);
//     await prefs.setInt(_roundKey, currentRound);
//   }

//    bool advanceRound() {
//   if (currentRound + 1 < levels[currentLevel].rounds.length) {
//     currentRound++;
//     return true;
//   } else if (currentLevel + 1 < levels.length) {
//     currentLevel++;
//     currentRound = 0;
//     return true;
//   } else {
//     // At last level and round
//     return false;
//   }
// }

// bool isFinished(List<GameLevel> levels) {
//   return currentLevel >= levels.length;
// }
// void resetProgress() {
//     currentLevel = 0;
//     currentRound = 0;
//   }
// } 