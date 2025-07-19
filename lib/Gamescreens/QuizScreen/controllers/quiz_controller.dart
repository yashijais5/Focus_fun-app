// import 'dart:async';
import 'package:task_1/QuizScreen/models/level.dart';
import 'package:task_1/QuizScreen/models/question.dart';
import 'package:task_1/QuizScreen/models/round.dart';
import 'package:task_1/QuizScreen/services/quiz_progress.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:async';

class QuizController {
  final List<Level> levels;

  int currentLevelIndex = 0;
  int currentRoundIndex = 0;
  int currentQuestionIndex = 0;
  int score = 0;
  //te CountdownTimer _roundTimer;
  // Timer? _roundTimer;
  // Timer? _questionTimer;

  CountdownTimer? _roundTimer;
  CountdownTimer? _questionTimer;

  int remainingRoundTime = 0;
  int remainingQuestionTime = 0;

  Map<int, Map<int, int>> roundTimes = {};
  Function(int)? onRoundTick;
  Function(int)? onQuestionTick;
  Function()? onRoundComplete;
  Function()? onQuestionTimeUp;
  Function()? onQuizComplete;

  QuizController(this.levels);
  List<Question> incorrectQuestions = [];
List<Question> correctQuestions = [];
List<Question> allQuestionsThisRound = [];
bool reviewingIncorrect = false; // set to true after all questions done
  Level get currentLevel => levels[currentLevelIndex];
  Round get currentRound => currentLevel.rounds[currentRoundIndex];
  Question get currentQuestion => currentRound.questions[currentQuestionIndex];
  int get elapsedRoundTime => _roundTimer?.elapsedTime ?? 0;
  bool get isLastQuestionInRound =>
      currentQuestionIndex >= currentRound.questions.length - 1;

  bool get isLastRoundInLevel =>
      currentRoundIndex >= currentLevel.rounds.length - 1;

  bool get isLastLevel => currentLevelIndex >= levels.length - 1;

  Map<int, Map<int, int>> roundScores = {};
  Map<int, int> levelScores = {};
  int totalScore = 0;
  void startRoundTimer() {
    _roundTimer?.cancel();
    _roundTimer = CountdownTimer(
      duration: currentRound.timeLimit,
      onTick: (time) {
        remainingRoundTime = time;
        onRoundTick?.call(time);
      },
      onComplete: () {
        onRoundComplete?.call();
        int timeTaken = _roundTimer?.elapsedTime ?? 0;
        roundTimes[currentLevelIndex] ??= {};
        roundTimes[currentLevelIndex]![currentRoundIndex] = timeTaken;

        onRoundComplete?.call();
      },
    );
    remainingRoundTime = currentRound.timeLimit;
    _roundTimer!.start();
  }

  void startQuestionTimer() {
    _questionTimer?.cancel();
    _questionTimer = CountdownTimer(
      duration: currentQuestion.timeLimit,
      onTick: (time) {
        remainingQuestionTime = time;
        onQuestionTick?.call(time);
      },
      onComplete: () {
        onQuestionTimeUp?.call();
      },
    );
    remainingQuestionTime = currentQuestion.timeLimit;
    _questionTimer!.start();
  }

  void stopRoundTimer() => _roundTimer?.cancel();
  void stopQuestionTimer() => _questionTimer?.cancel();
  void selectOptionTime() => _questionTimer?._selectoptionTime;
  void stopAllTimers() {
    stopRoundTimer();
    stopQuestionTimer();
  }

  // void stopRoundTimer() => _roundTimer?.cancel();
  // void stopQuestionTimer() => _questionTimer?.cancel();
  // void stopAllTimers() {
  //   stopRoundTimer();
  //   stopQuestionTimer();
  // }

  // void submitAnswer(String selected) {
  //   // if (selected == currentQuestion.answer) {
  //   //   score++;
  //   // }

  //   if (selected == currentQuestion.answer) {
  //     score++;
  //     totalScore++;

  //     roundScores.putIfAbsent(currentLevelIndex, () => {});
  //     roundScores[currentLevelIndex]!.putIfAbsent(currentRoundIndex, () => 0);
  //     roundScores[currentLevelIndex]![currentRoundIndex] =
  //         roundScores[currentLevelIndex]![currentRoundIndex]! + 1;

  //     levelScores[currentLevelIndex] =
  //         (levelScores[currentLevelIndex] ?? 0) + 1;
  //   }

  //   stopQuestionTimer();
  // }
void submitAnswer(String selected) {
  if (selected == currentQuestion.answer) {
    score++;
    totalScore++;
    correctQuestions.add(currentQuestion);

    roundScores.putIfAbsent(currentLevelIndex, () => {});
    roundScores[currentLevelIndex]!.putIfAbsent(currentRoundIndex, () => 0);
    roundScores[currentLevelIndex]![currentRoundIndex] =
        roundScores[currentLevelIndex]![currentRoundIndex]! + 1;

    levelScores[currentLevelIndex] =
        (levelScores[currentLevelIndex] ?? 0) + 1;
  } else {
    incorrectQuestions.add(currentQuestion);
  }

  stopQuestionTimer();
    QuizProgress.saveProgress(
      currentLevelIndex,
      currentRoundIndex,
      currentQuestionIndex,
      score,
    );
}

// void next() {
//   currentQuestionIndex++;

//   if (currentQuestionIndex < currentRound.questions.length) {
//     startQuestionTimer(); // ✅ still more questions in the same round
//     return;
//   }

//   // All questions in current round are completed
//   currentQuestionIndex = 0;
//   currentRoundIndex++;

//   if (currentRoundIndex >= currentLevel.rounds.length) {
//     currentRoundIndex = 0;
//     currentLevelIndex++;

//     if (currentLevelIndex >= levels.length) {
//       // ✅ Final question of final level — complete the quiz
//       onQuizComplete?.call();
//       return;
//     }
//   }

//   // ✅ If we’re here, we are starting a new round (but not ending the quiz)
//   QuizProgress.saveProgress(
//     currentLevelIndex,
//     currentRoundIndex,
//     currentQuestionIndex,
//     score,
//   );

//   startRoundTimer();
//   startQuestionTimer(); 
// }
// void next() {
//   currentQuestionIndex++;

//   // 👇 If reviewing incorrect questions
//   if (reviewingIncorrect) {
//     if (currentQuestionIndex < incorrectQuestions.length) {
//       return; // just move to next incorrect question
//     }

//     // Done reviewing incorrects
//     stopAllTimers();
//     reviewingIncorrect = false;
//     onRoundComplete?.call(); // or navigate/exit
//     return;
//   }

//   // 👇 If still in main quiz round
//   if (currentQuestionIndex < currentRound.questions.length) {
//     startQuestionTimer();
//     return;
//   }

//   // ✅ Main questions done
//   if (remainingRoundTime > 0 && incorrectQuestions.isNotEmpty) {
//     reviewingIncorrect = true;
//     currentQuestionIndex = 0;
//     print("🧐 Starting incorrect review...");
//     return;
//   }

//   // ✅ If timer expired or no incorrects left, move to next round/level
//   moveToNextRoundOrLevel();
// }
 void next() {
    currentQuestionIndex++;

    if (reviewingIncorrect) {
      if (currentQuestionIndex < incorrectQuestions.length) {
        // still reviewing
        return;
      }
      stopAllTimers();
      reviewingIncorrect = false;
      onRoundComplete?.call();
      return;
    }

    if (currentQuestionIndex < currentRound.questions.length) {
      // ✅ Save progress before going to next question
      QuizProgress.saveProgress(
        currentLevelIndex,
        currentRoundIndex,
        currentQuestionIndex,
        score,
      );

      startQuestionTimer();
      return;
    }

    // ✅ Main round questions complete
    if (remainingRoundTime > 0 && incorrectQuestions.isNotEmpty) {
      reviewingIncorrect = true;
      currentQuestionIndex = 0;
      print("🧐 Starting incorrect review...");
      return;
    }

    moveToNextRoundOrLevel();
  }
// void moveToNextRoundOrLevel() {
//   stopAllTimers();

//   currentQuestionIndex = 0;
//   incorrectQuestions.clear();
//   correctQuestions.clear();

//   currentRoundIndex++;

//   if (currentRoundIndex >= currentLevel.rounds.length) {
//     currentRoundIndex = 0;
//     currentLevelIndex++;

//     if (currentLevelIndex >= levels.length) {
//       print("🎉 Quiz Finished!");
//       onQuizComplete?.call();
//       return;
//     }
//   }

//   QuizProgress.saveProgress(
//     currentLevelIndex,
//     currentRoundIndex,
//     currentQuestionIndex,
//     score,
//   );

//   startRoundTimer();
//   startQuestionTimer();
// }

void moveToNextRoundOrLevel() {
    stopAllTimers();

    currentQuestionIndex = 0;
    incorrectQuestions.clear();
    correctQuestions.clear();

    currentRoundIndex++;

    if (currentRoundIndex >= currentLevel.rounds.length) {
      currentRoundIndex = 0;
      currentLevelIndex++;

      if (currentLevelIndex >= levels.length) {
        print("🎉 Quiz Finished!");
        onQuizComplete?.call();
        return;
      }
    }

    // ✅ Save progress before next round/level starts
    QuizProgress.saveProgress(
      currentLevelIndex,
      currentRoundIndex,
      currentQuestionIndex,
      score,
    );

    startRoundTimer();
    startQuestionTimer();
  }
  // void _finishQuiz() {
  //   stopAllTimers();
  //   onQuizComplete?.call();
  // }

  // Future<void> _saveProgress() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setInt('level', currentLevelIndex);
  //   await prefs.setInt('round', currentRoundIndex);
  //   await prefs.setInt('question', currentQuestionIndex);
  //   await prefs.setInt('score', score);
  // }

  Future<void> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    currentLevelIndex = prefs.getInt('level') ?? 0;
    currentRoundIndex = prefs.getInt('round') ?? 0;
    currentQuestionIndex = prefs.getInt('question') ?? 0;
    score = prefs.getInt('score') ?? 0;
  }

  Future<void> resetProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    currentLevelIndex = 0;
    currentRoundIndex = 0;
    currentQuestionIndex = 0;
    score = 0;
  }
  bool hasNextQuestion() {
  return currentQuestionIndex < currentRound.questions.length - 1;
}
  Future<void> saveAllScores() async {
    final prefs = await SharedPreferences.getInstance();

    for (var levelEntry in roundScores.entries) {
      for (var roundEntry in levelEntry.value.entries) {
        await prefs.setInt(
          'score_l${levelEntry.key}_r${roundEntry.key}',
          roundEntry.value,
        );
      }
    }

    for (var levelEntry in levelScores.entries) {
      await prefs.setInt('levelScore_${levelEntry.key}', levelEntry.value);
    }

    await prefs.setInt('totalScore', score);
  }

  Future<void> loadAllScores() async {
    final prefs = await SharedPreferences.getInstance();
    score = prefs.getInt('totalScore') ?? 0;

    // Assuming you know number of levels and rounds
    for (int l = 0; l < levels.length; l++) {
      levelScores[l] = prefs.getInt('levelScore_$l') ?? 0;
      roundScores[l] = {};

      for (int r = 0; r < levels[l].rounds.length; r++) {
        roundScores[l]![r] = prefs.getInt('score_l${l}_r${r}') ?? 0;
      }
    }
  }
}

class CountdownTimer {
  late int _remainingTime;
  late int _selectoptionTime;
  late int _Duration;
  Timer? _timer;
  final int duration;
  final void Function(int remaining)? onTick;
  final void Function()? onComplete;
  int get elapsedTime => _Duration - _remainingTime;
  CountdownTimer({required this.duration, this.onTick, this.onComplete});

  void start() {
    _Duration = duration;
    _remainingTime = duration;
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      _remainingTime--;
      onTick?.call(_remainingTime);

      if (_remainingTime <= 0) {
        cancel();
        onComplete?.call();
      }
    });
  }

  void cancel() {
    _timer?.cancel();
  }

  bool get isRunning => _timer?.isActive ?? false;
}
