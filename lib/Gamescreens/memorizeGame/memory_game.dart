import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import 'package:task_1/Gamescreens/memorizeGame/components/views/memory_game.dart';
import 'package:task_1/Gamescreens/memorizeGame/constants.dart';
import 'package:task_1/Gamescreens/memorizeGame/controllers/memory_game_controller.dart';
//import 'package:task_1/Gamescreens/memorizeGame/home_screen.dart';
import 'card_component.dart';
//import 'feedback_component.dart';
import 'progress_bar.dart';
import 'timer_circle.dart';
import 'dart:ui' as ui;

enum GameState { memorizing, guessing, feedback }

class MemoryGame extends FlameGame with TapDetector   {
   late final BuildContext context;
   //final List<GameRound> rounds;
    final List<GameLevel> levels;
   final GameProgressController progressController;
    final VoidCallback onBackToHome;
  MemoryGame( this.levels,   this.onBackToHome,this. progressController);
  @override
  void render(Canvas canvas) {
    final rect = Rect.fromLTWH(0, 0, size.x, size.y);
    final gradient = ui.Gradient.linear(
      Offset(0, 0),
      Offset(0, size.y),
      [Color(0xFF00204D), Color(0xFF0050AC), Color(0xFF00d4ff)],
      [0.0, 0.5, 1.0],
    );
    final paint = Paint()..shader = gradient;
    canvas.drawRect(rect, paint);

    super.render(canvas);
  }
    late int currentLevel;
  late int currentRound;
  List<CardComponent> cards = [];
  SpriteComponent? targetImage;
  int? targetIndex;
  GameState state = GameState.memorizing;
  double timer = 0;
  bool feedbackShown = false;
   ProgressBar? progressBar;
  TimerCircle? timerCircle;
  late TextComponent titleText;
  //late int roundIndex;
  late double memorizeDuration;
  late GameRound currentGame;
  late double guessDuration;
  late List<String> selectedImages;

   
  Future<void> loadCurrentGame() async {
  // Clear previous cards
  for (final card in cards) {
    card.removeFromParent();
  }
  cards.clear();

  // Load updated level/round
  currentLevel = progressController.currentLevel;
  currentRound = progressController.currentRound;
  if (currentLevel >= levels.length) {
    currentLevel = levels.length - 1;
  }

  if (currentRound >= levels[currentLevel].rounds.length) {
    print("⚠️ currentRound (${currentRound}) out of bounds for currentLevel (${currentLevel}). Resetting to 0.");
    currentRound = 0;
    progressController.currentRound = 0;
    await progressController.saveProgress();
        // ✅ Save corrected value
  }


  currentGame = levels[currentLevel].rounds[currentRound];

  memorizeDuration = currentGame.memorizeDuration;
  guessDuration = currentGame.guessDuration;

  final shuffled = [...currentGame.imagePool]..shuffle();
  selectedImages = shuffled.take(currentGame.imageCount).toList();

  final cardBackSprite = await Sprite.load('card_back.jpg');

  for (int i = 0; i < selectedImages.length; i++) {
    final row = i ~/ 3;
    final col = i % 3;
    final position = Vector2(
      col * (GameConstants.cardSize + GameConstants.spacing) + 50,
      row * (GameConstants.cardSize + GameConstants.spacing) + 200,
    );
    final card = CardComponent(
      position: position,
      index: i,
      imagePath: selectedImages[i],
      cardBackSprite: cardBackSprite,
    );
    cards.add(card);
    add(card);
  }

  await Future.wait(cards.map((card) => card.onLoad()));
  timer = memorizeDuration;

  // Reset and show progress bar again
  progressBar?.removeFromParent(); // remove previous one if exists
  progressBar = ProgressBar(
    position: Vector2(size.x / 2, size.y - 50),
    duration: memorizeDuration,
  );
  add(progressBar!);

  // Show all card images
  for (var card in cards) {
    card.showImage();
  }

  state = GameState.memorizing;
  feedbackShown = false;
  print("➡️ Loaded Level ${currentLevel + 1}, Round ${currentRound + 1}");
}

  @override
  Future<void> onLoad() async {
   await loadCurrentGame();
    titleText = TextComponent(
      text: 'MEMORIZE IMAGES',
      textRenderer: TextPaint(
        style: TextStyle(
          color: Colors.white,
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
      ),
      position: Vector2(size.x / 2, 30),
      anchor: Anchor.topCenter,
    );
    add(titleText);
    
  }

  @override
  void update(double dt,) {
    super.update(dt);
   if (state == GameState.memorizing) {
  timer -= dt;
  progressBar?.progress = timer / memorizeDuration;
  if (timer <= 0) {
   
    progressBar?.removeFromParent();

    state = GameState.guessing;
    startGuessingPhase();
  }
} else if (state == GameState.guessing) {
  timer -= dt;
  progressBar?.progress = timer / guessDuration;
  timerCircle?.updateTime(timer);

  if (timer <= 0 && !feedbackShown) {
    
    progressBar?.removeFromParent();

    showFeedback('times_up');
  }
}
  }

void startNextRound()  {
  final advanced = progressController.advanceRound();
  if (!advanced) {
    // Game over — show completion overlay
    overlays.add('gameComplete');
    return;
  }

  // Reset game state
  cards.clear();
  removeAll(children); // Clean up UI

  // Load next round info
  currentLevel = progressController.currentLevel;
  currentRound = progressController.currentRound;
  currentGame = levels[currentLevel].rounds[currentRound];
  memorizeDuration = currentGame.memorizeDuration;
  guessDuration = currentGame.guessDuration;

  final shuffled = [...currentGame.imagePool]..shuffle();
  selectedImages = shuffled.take(currentGame.imageCount).toList();

  // Restart next round
   
}


  void startGuessingPhase() async {
    // Hide all cards with animation
    for (var card in cards) {
      card.hideImage();
    }

    // Choose random target image
    targetIndex = Random().nextInt(currentGame.imageCount);
    final targetSprite = await Sprite.load(
      selectedImages[targetIndex!],
      // GameConstants.imagePaths[targetIndex!],
    );
    targetImage = SpriteComponent(
      sprite: targetSprite,
      position: Vector2(150, 70),
      size: Vector2(GameConstants.cardSize, GameConstants.cardSize),
    );
    add(targetImage!);

    // Reset progress bar for guessing phase
    progressBar?.reset(guessDuration);

    // Add timer circle
    timerCircle = TimerCircle(
      position: Vector2(size.x - 50, 50),
      duration: guessDuration,
    );
    add(timerCircle!);

    timer = guessDuration;
  }

  @override
  void onTapDown(TapDownInfo info,) {
    if (state != GameState.guessing || feedbackShown) return;
     

    for (var card in cards) {
      if (card.containsPoint(info.eventPosition.global)) {
        feedbackShown = true;
        card.flipToShow(); // Show the selected card
        final isCorrect = card.index == targetIndex;
        //showFeedback(isCorrect ? 'correct' : 'wrong');
        if (isCorrect) {
       
     
}
       showFeedback(isCorrect ? 'correct' : 'wrong');
     
        break;
      }
    }
    
  }
  void playCurrentRoundAgain()  {
  // Clear previous UI and game components
  overlays.remove('feedback');
  //removeAll(cards + [if (targetImage != null) targetImage!, progressBar]);
  cards.clear();

  // Re-fetch current level and round from progressController
  currentLevel = progressController.currentLevel;
  currentRound = progressController.currentRound;
  currentGame = levels[currentLevel].rounds[currentRound];
  memorizeDuration = currentGame.memorizeDuration;
  guessDuration = currentGame.guessDuration;

  // Shuffle the images again if needed
  final shuffled = [...currentGame.imagePool]..shuffle();
  selectedImages = shuffled.take(currentGame.imageCount).toList();

  // Call your game UI re-setup logic
  startNextRound();
}

  

  void showFeedback(String type) async {
  String? spritePath;
  String? message;
  VoidCallback? onPrimary;
  String? primaryLabel;

  final isGameCompleted = progressController.isLastLevel() && progressController.isLastRound();

  if (type == 'correct') {
    spritePath = 'correct.png';
    //final isGameCompleted = progressController.isLastLevel() && progressController.isLastRound();
    if (isGameCompleted) {
      message = '🎉 Game Completed!';
      primaryLabel = 'Go to Home';
      onPrimary = () {
        print('✅ Game completed, navigating to home');
        onBackToHome(); // Don’t advance anymore
      };
    } else {
      message = 'Correct Answer';
      primaryLabel = 'Next Round';
      onPrimary = () {
        print('➡️ Advancing to next round');
        progressController.advanceRound();
        progressController.saveProgress();
        resetGame();
      };
    }
  } else if (type == 'wrong') {
    spritePath = 'wrong.png';
    message = 'Wrong Answer';
    primaryLabel = 'Play Again';
    onPrimary = () {
      print('🔁 Restarting current round');
      resetGame();
    };
  } else if (type == 'times_up') {
    spritePath = null;
    message = 'Time\'s Up!';
    primaryLabel = 'Play Again';
    onPrimary = () {
      print('🔁 Restarting after time up');
      resetGame();
    };
  }

  add(
    FeedbackOverlay(
      size: size,
      spritePath: spritePath,
      message: message,
      primaryLabel: primaryLabel,
      onPrimary: onPrimary,
      onBackToHome: () {
        //final isGameCompleted = progressController.isLastLevel() && progressController.isLastRound();
        print('🏠 Going back to home');
        if (!isGameCompleted) {
          progressController.advanceRound();
          progressController.saveProgress();
        }
        onBackToHome();
      },
    ),
  );
}



  // void resetGame() {
  //   // Reset for next round
  
  //     progressController.saveProgress(); 
  //   state = GameState.memorizing;
  //   feedbackShown = false;
  //   timer = memorizeDuration;
  //   targetImage?.removeFromParent();
  //   timerCircle?.removeFromParent();
  //   progressBar.reset(memorizeDuration);
  //   for (var card in cards) {
  //     card.reset();
  //     card.showImage();
  //   }
    
  //     progressController.saveProgress(); 
    
  // }

  void resetGame() {
  // bool hasNext = progressController.advanceRound();

  // if (!hasNext) {
  //   print("🎉 Game completed");

 

    // add(
    //   FeedbackOverlay(
    //     size: size,
    //     spritePath: 'car.png',
    //     message: 'Game Completed!',
    //     onPlayAgain: () {
    //       progressController.resetProgress();
    //       resetGame(); // Start over
    //     },
    //     onBackToHome: onBackToHome,
    //   ),
    // );
    //return;
  

  //progressController.saveProgress();

  state = GameState.memorizing;
  feedbackShown = false;
  timer = memorizeDuration;

  targetImage?.removeFromParent();
  timerCircle?.removeFromParent();
  progressBar?.reset(memorizeDuration);

  for (var card in cards) {
    card.reset();
    card.showImage();
  }
    loadCurrentGame();
  print("➡️ Setup: Level ${progressController.currentLevel}, Round ${progressController.currentRound}");
 

}

}
// class FeedbackOverlay extends PositionComponent with HasGameRef<FlameGame>, TapCallbacks {
//   final String? spritePath;
//   final String? message;
//   final VoidCallback onPlayAgain;
//   final VoidCallback onBackToHome;

//   FeedbackOverlay({
//     required Vector2 size,
//     this.spritePath,
//     this.message,
//     required this.onPlayAgain,
//     required this.onBackToHome,
//   }) : super(size: size, anchor: Anchor.topLeft);

//   @override
//   Future<void> onLoad() async {
//     // Background
//     final bg = RectangleComponent(
//       size: size,
//       paint: Paint()..color = Colors.black.withOpacity(0.6),
//     );
//     add(bg);

//     // Show image if spritePath is given
//     if (spritePath != null && spritePath!.isNotEmpty) {
//       final sprite = await Sprite.load(spritePath!);
//       final image = SpriteComponent(
//         sprite: sprite,
//         size: Vector2(120, 120),
//         position: Vector2(size.x / 2, size.y / 2 - 100),
//         anchor: Anchor.center,
//       );
//       add(image);
//     }

   
//     if (message != null && message!.isNotEmpty) {
//       add(TextComponent(
//         text: message!,
//         position: Vector2(size.x / 2, size.y / 2 - 100),
//         anchor: Anchor.center,
//         textRenderer: TextPaint(
//           style: TextStyle(fontSize: 40, color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//       ));
//     }

//     // Buttons
//     add(_buildButton("Play Again", Vector2(size.x / 2, size.y / 2 + 40), onPlayAgain));
//     add(_buildButton("Back to Home", Vector2(size.x / 2, size.y / 2 + 100), onBackToHome));
//   }

//   // Helper to build button
//   ButtonComponent _buildButton(String text, Vector2 pos, VoidCallback callback) {
//     return ButtonComponent(
//       text: text,
//       position: pos,
//       anchor: Anchor.center,
//       textRenderer: TextPaint(
//         style: TextStyle(fontSize: 28, color: Colors.white, backgroundColor: Colors.blueAccent),
//       ),
//       onPressed: callback,
//     );
//   }
// }

// // ✅ Custom ButtonComponent using TapCallbacks
// class ButtonComponent extends TextComponent with TapCallbacks {
//   final VoidCallback onPressed;

//   ButtonComponent({
//     required super.text,
//     required super.position,
//     required super.anchor,
//     required super.textRenderer,
//     required this.onPressed,
//   });

//   @override
//   void onTapUp(TapUpEvent event) {
//     removeFromParent(); 
//     onPressed();
//   }
// }

class FeedbackOverlay extends PositionComponent
    with HasGameRef<FlameGame>, TapCallbacks {
  final String? spritePath;
  final String? message;
  final String? primaryLabel;
  final VoidCallback? onPrimary;
  final VoidCallback onBackToHome;

  late TextComponent msgText;
  SpriteComponent? icon;
  late ButtonComponent primaryButton;
  late ButtonComponent homeButton;

  FeedbackOverlay({
    required Vector2 size,
    this.spritePath,
    this.message,
    this.primaryLabel,
     this.onPrimary,
    required this.onBackToHome,
  }) {
    this.size = size;
  }

  @override
  Future<void> onLoad() async {
    position = Vector2.zero();

    // Semi-transparent background box
    add(
      RectangleComponent(
        position: Vector2(20, 100),
        size: size - Vector2(40, 200),
        paint: Paint()..color = Colors.black.withOpacity(0.75),
      ),
    );

    // Optional icon
    if (spritePath != null) {
      icon = SpriteComponent()
        ..sprite = await Sprite.load(spritePath!)
        ..size = Vector2(100, 100)
        ..position = size / 2 - Vector2(50, 250); // Above message
      add(icon!);
    }

    if (message != null) {
      msgText = TextComponent(
        text: message!,
        anchor: Anchor.center,
        position: size / 2 - Vector2(0, 50),
        textRenderer: TextPaint(
          style: const TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
      add(msgText);
    }

    // Primary Button: Either Play Again or Next Round
    primaryButton = ButtonComponent(
      position: size / 2 + Vector2(0, 30),
      anchor: Anchor.center,
      onPressed: () {
         if (onPrimary != null) {
    onPrimary!();
  }
        removeFromParent();
      },
      button: RectangleComponent(
        size: Vector2(200, 55),
        paint: Paint()
          ..shader = ui.Gradient.linear(
            Offset(0, 0),
            Offset(200, 0),
            [Colors.green[700]!, Colors.green[400]!],
            [0.0, 1.0],
          )
          ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 5.0),
      ),
      children: [
        TextComponent(
          text: primaryLabel,
          anchor: Anchor.center,
          position: Vector2(100, 27.5),
          textRenderer: TextPaint(
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
    add(primaryButton);

    // Back to Home Button
    homeButton = ButtonComponent(
      position: size / 2 + Vector2(0, 100),
      anchor: Anchor.center,
      onPressed: () {
        onBackToHome();
        removeFromParent();
      },
      button: RectangleComponent(
        size: Vector2(200, 55),
        paint: Paint()
          ..shader = ui.Gradient.linear(
            Offset(0, 0),
            Offset(200, 0),
            [Colors.red[700]!, Colors.red[400]!],
            [0.0, 1.0],
          )
          ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 5.0),
      ),
      children: [
        TextComponent(
          text: 'Back to Home',
          anchor: Anchor.center,
          position: Vector2(100, 27.5),
          textRenderer: TextPaint(
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
    add(homeButton);
  }
}