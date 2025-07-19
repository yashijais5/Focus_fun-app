

//import 'dart:convert';
// import 'dart:math';
// import 'package:flame/components.dart';
// import 'package:flame/effects.dart';
// import 'package:flame/events.dart';
// import 'package:flame/game.dart';
// import 'package:flame/input.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:task_1/Gamescreens/memorizeGame/components/feedback_components.dart';
//import 'package:task_1/Gamescreens/memorizeGame/components/target_image_component.dart';
//import 'package:task_1/Gamescreens/memorizeGame/components/views/card_components.dart';
//import 'package:task_1/Gamescreens/memorizeGame/constants.dart';
//import 'package:task_1/Gamescreens/memorizeGame/progress_bar.dart';

class GameLevel {
  final int level;
  final List<GameRound> rounds;

  GameLevel({required this.level, required this.rounds});

  factory GameLevel.fromJson(Map<String, dynamic> json) {
    return GameLevel(
      level: json['level'] ?? 0,
      rounds: (json['rounds'] as List<dynamic>? ?? [])
          .map((r) => GameRound.fromJson(r as Map<String, dynamic>))
          .toList(),
    );
  }
}

class GameRound {
  final double memorizeDuration;
  final double guessDuration;
  final List<String> imagePool;
  final int imageCount;
  final int round;

  GameRound({
    required this.round,
    required this.memorizeDuration,
    required this.guessDuration,
    required this.imagePool,
    required this.imageCount,
  });

  factory GameRound.fromJson(Map<String, dynamic> json) {
    return GameRound(
      round: json['round'] ?? 0,
      memorizeDuration: (json['memorizeDuration'] ?? 5).toDouble(),
      guessDuration: (json['guessDuration'] ?? 10).toDouble(),
      imagePool: List<String>.from(json['imagePool'] ?? []),
      imageCount: json['imageCount'] ?? 6,
    );
  }
}



// class MemoryGame extends FlameGame with TapCallbacks, HasCollisionDetection {
//   final List<GameRound> rounds;
//   final Function(int roundIndex) onRoundCompleted;

//   late int roundIndex;
//   //late String targetImage;
//   SpriteComponent? targetImage;
//   //late ProgressBar progressBar;
//   late double progressBarWidth;
//   late double _totalTime;
//   int? targetIndex;
//   late TimerComponent timerComponent;
//   bool isGuessing = false;

//   late List<String> selectedImages;
//   late int memorizeDuration;
//   late int guessDuration;

//   MemoryGame({
//     required this.rounds,
//     required this.onRoundCompleted,
//   });

//   @override
//   Future<void> onLoad() async {
//     roundIndex = 0;
//     progressBarWidth = size.x - 40;
//      timerComponent = TimerComponent(period: 1, onTick: () {});
//     startRound();
//   }




//   void startRound() async {
//   removeAll(children);
//   final currentRound = rounds[roundIndex];

//   memorizeDuration = currentRound.memorizeDuration;
//   guessDuration = currentRound.guessDuration;

//   final shuffled = [...currentRound.imagePool]..shuffle();
//   selectedImages = shuffled.take(currentRound.imageCount).toList();

//   // ✅ Choose target image string before creating cards
//   final String targetImagePath = (List.of(selectedImages)..shuffle()).first;

//   // ✅ Load target sprite
//   final targetSprite = await Sprite.load(targetImagePath);
//   targetImage = SpriteComponent(
//     sprite: targetSprite,
//     position: Vector2(size.x / 2 - 50, 40),
//     size: Vector2(100, 100),
//     anchor: Anchor.topLeft,
//     scale: Vector2.zero(), // For animation
//   );
//   add(targetImage!);

//   // ✅ Animate target image appearing
//   targetImage!.add(
//     ScaleEffect.to(
//       Vector2.all(1.0),
//       EffectController(duration: 0.5, curve: Curves.easeOut),
//     ),
//   );

//   final int columns = sqrt(currentRound.imageCount).ceil();
//   final int rows = (currentRound.imageCount / columns).ceil();
//   const double spacing = 10;
//   final double cardSize = min(
//     (size.x - (columns + 1) * spacing) / columns,
//     (size.y - 200 - (rows + 1) * spacing) / rows,
//   );

//   for (int i = 0; i < selectedImages.length; i++) {
//     final x = (i % columns) * (cardSize + spacing) + spacing;
//     final y = (i ~/ columns) * (cardSize + spacing) + spacing + 140;

//     final isTarget = selectedImages[i] == targetImagePath;

//     add(CardComponent(
//       imagePath: selectedImages[i],
//       size: Vector2(cardSize, cardSize),
//       position: Vector2(x, y),
//       isTarget: isTarget,
//       onTap: onCardTapped,
//     ));
//   }

//   add(TextComponent(
//     text: 'Round ${roundIndex + 1}',
//     textRenderer: TextPaint(
//       style: const TextStyle(
//         color: Colors.white,
//         fontSize: 30,
//         fontWeight: FontWeight.bold,
//       ),
//     ),
//   ));

//   // progressBar = ProgressBar(
//   //   position: Vector2(20, 100),
//   //   size: Vector2(progressBarWidth, 20),
//   // );
//   // add(progressBar);

//   startMemorizeTimer();
// }


//   void startMemorizeTimer() {
//     _totalTime = memorizeDuration.toDouble();
//     timerComponent = TimerComponent(
//       period: _totalTime,
//       removeOnFinish: true,
//       onTick: () {
//         hideCards();
//         startGuessTimer();
//       },
//     );
//     add(timerComponent);
//   }

//   void startGuessTimer() {
//   _totalTime = guessDuration.toDouble();
//   isGuessing = true;

//   timerComponent = TimerComponent(
//     period: _totalTime,
//     removeOnFinish: true,
//     onTick: () => showFeedback(false),
//   );
//   add(timerComponent);
// }

//   void hideCards() {
//     for (final c in children.whereType<CardComponent>()) {
//       c.hide();
//     }
//   }

//   void onCardTapped(CardComponent card) {
//     if (!isGuessing) return;
//     isGuessing = false;
//     showFeedback(card.isTarget);
//   }

//   void showFeedback(bool isCorrect) {
//     add(FeedbackOverlayComponent(
//       isCorrect: isCorrect,
//       //  targetImage: targetImage ?? SpriteComponent(),
//       onNext: () {
//         removeAll(children);
//         roundIndex++;
//         if (roundIndex < rounds.length) {
//           startRound();
//         } else {
//           onRoundCompleted(roundIndex);
//         }
//       },
//     ));
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);

//     if (timerComponent.isMounted && progressBar.isMounted) {
//       final remaining = timerComponent.timer.current;
//       final progress = 1.0 - (remaining / _totalTime);

//       progressBar.size.x = progressBarWidth * progress;

//       if (progress < 0.3) {
//         progressBar.paint.color = const Color(0xFFFF0000);
//       } else if (progress < 0.6) {
//         progressBar.paint.color = const Color(0xFFFFFF00);
//       } else {
//         progressBar.paint.color = const Color(0xFF00FF00);
//       }
//     }
//   }
// }


// // class ProgressBar extends RectangleComponent {
// //   ProgressBar({
// //     required Vector2 position,
// //     required Vector2 size,
// //   }) : super(
// //           position: position,
// //           size: size,
// //           paint: Paint()..color = Colors.green,
// //         );
// // }



// // import 'dart:convert';
// // import 'package:flame/game.dart';
// // import 'package:flame/components.dart';
// // import 'package:flutter/services.dart';
// // import 'package:flutter/widgets.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:task_1/Gamescreens/memorizeGame/components/views/card_components.dart';

// // class MemoryGame extends FlameGame with HasGameRef {
// //   final int level;
// //   final void Function(bool, String) onFeedback;

// //   late List<LevelData> levels;
// //   late RoundData currentRound;
// //   int roundIndex = 0;

// //   late TimerComponent timerComponent;

// //   late List<CardComponent> cards;
// //   late String targetImage;

// //   double memorizeTime = 0;
// //   double guessTime = 0;
// //   bool isGuessing = false;

// //   late RectangleComponent progressBar;
// //   final double progressBarWidth = 300;
// //   final double progressBarHeight = 10;

// //   MemoryGame({required this.level, required this.onFeedback});

// //   @override
// //   Future<void> onLoad() async {
// //     await _loadJsonData();
// //     await _loadProgress();
// //     startRound();
// //   }

// //   Future<void> _loadJsonData() async {
// //     final String jsonStr = await rootBundle.loadString('assets/rounds.json');
// //     final data = jsonDecode(jsonStr);
// //     levels = (data['levels'] as List)
// //         .map((lvl) => LevelData.fromJson(lvl))
// //         .toList();
// //   }

// //   Future<void> _loadProgress() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     roundIndex = prefs.getInt('level_$level') ?? 0;
// //   }

// //   Future<void> _saveProgress() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     prefs.setInt('level_$level', roundIndex);
// //   }

// //   void startRound() {
// //     if (roundIndex >= levels[level - 1].rounds.length) {
// //       return; // No more rounds
// //     }

// //     currentRound = levels[level - 1].rounds[roundIndex];
// //     memorizeTime = currentRound.memorizeDuration;
// //     guessTime = currentRound.guessDuration;

// //     final List<String> shuffled = List.of(currentRound.imagePool)..shuffle();
// //     final List<String> selected = shuffled.take(currentRound.imageCount).toList();
// //     targetImage = (List.of(selected)..shuffle()).first;

// //     cards = [];
// //     final double spacingX = 90.0;
// //     final double spacingY = 120.0;
// //     final int columns = 4;

// //     for (int i = 0; i < selected.length; i++) {
// //       final int row = i ~/ columns;
// //       final int col = i % columns;

// //       final card = CardComponent(
// //         imagePath: selected[i],
// //         cardId: i,
// //         index: i,
// //         isTarget: selected[i] == targetImage,
// //         onTap: onCardTapped,
// //         position: Vector2(80.0 * (i % 4), 100.0 * (i ~/ 4))
// //       );

// //       card.position = Vector2(
// //         20 + spacingX * col,
// //         100 + spacingY * row,
// //       );

// //       cards.add(card);
// //       add(card);
// //     }

// //     isGuessing = false;
// //     addProgressBar();
// //     startMemorizeTimer();
// //   }

// //   void startMemorizeTimer() {
// //     timerComponent = TimerComponent(
// //       period: memorizeTime,
// //       removeOnFinish: true,
// //       onTick: () {
// //         hideCards();
// //         startGuessTimer();
// //       },
// //     );
// //     add(timerComponent);
// //   }

// //   void startGuessTimer() {
// //     isGuessing = true;
// //     timerComponent = TimerComponent(
// //       period: guessTime,
// //       removeOnFinish: true,
// //       onTick: () => onFeedback(false, targetImage),
// //     );
// //     add(timerComponent);
// //   }

// //   void hideCards() {
// //     for (final card in cards) {
// //       card.cover();
// //     }
// //   }

// //   void addProgressBar() {
// //     progressBar = RectangleComponent(
// //       position: Vector2((size.x - progressBarWidth) / 2, 20),
// //       size: Vector2(progressBarWidth, progressBarHeight),
// //       paint: Paint()..color = const Color(0xFF00FF00),
// //     );
// //     add(progressBar);
// //   }

// //   @override
// //   void update(double dt) {
// //     super.update(dt);
// //     if (timerComponent.isMounted && progressBar.isMounted) {
// //       final double total = timerComponent.timer.progress;
// //       final double remaining = timerComponent.timer.current;
// //       final double progress = 1.0 - (remaining / total);

// //       progressBar.size.x = progressBarWidth * progress;

// //       if (progress < 0.3) {
// //         progressBar.paint.color = const Color(0xFFFF0000); // Red
// //       } else if (progress < 0.6) {
// //         progressBar.paint.color = const Color(0xFFFFFF00); // Yellow
// //       } else {
// //         progressBar.paint.color = const Color(0xFF00FF00); // Green
// //       }
// //     }
// //   }

// //   void onCardTapped(CardComponent card) {
// //     if (!isGuessing) return;
// //     isGuessing = false;

// //     if (card.isTarget) {
// //       onFeedback(true, targetImage);
// //       roundIndex++;
// //       _saveProgress();
// //     } else {
// //       onFeedback(false, targetImage);
// //     }
// //   }

// //   void reset() {
// //     removeAll(children); // Remove cards, timer, progress bar
// //     startRound();
// //   }
// // }









// class LevelData {
//   final int level;
//   final List<RoundData> rounds;

//   LevelData({required this.level, required this.rounds});

//   factory LevelData.fromJson(Map<String, dynamic> json) {
//     return LevelData(
//       level: json['level'],
//       rounds: (json['rounds'] as List)
//           .map((r) => RoundData.fromJson(r))
//           .toList(),
//     );
//   }
// }

// class RoundData {
//   final double memorizeDuration;
//   final double guessDuration;
//   final int imageCount;
//   final List<String> imagePool;

//   RoundData({required this.memorizeDuration, required this.guessDuration, required this.imageCount, required this.imagePool});

//   factory RoundData.fromJson(Map<String, dynamic> json) {
//     return RoundData(
//       memorizeDuration: json['memorizeDuration'].toDouble(),
//       guessDuration: json['guessDuration'].toDouble(),
//       imageCount: json['imageCount'],
//       imagePool: List<String>.from(json['imagePool']),
//     );
//   }
// }
