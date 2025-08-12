// import 'dart:math';
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flame/game.dart';
// import 'package:flame/input.dart';
// import 'package:flutter/material.dart';
// import 'models/memory_game.dart';
// import '/Gamescreens/memorizeGame/constants.dart';
// import '/Gamescreens/memorizeGame/controllers/memory_game_controller.dart';
// import 'components/card_component.dart';
// //import 'progress_bar.dart';
// import 'components/timer_circle.dart';
// import 'dart:ui' as ui;

// enum GameState { memorizing, guessing, feedback }


// class MemoryGame extends FlameGame with TapDetector {
//   late final BuildContext context;
//   final List<GameLevel> levels;
//   final GameProgressController progressController;
//   final VoidCallback onBackToHome;

//   MemoryGame(this.levels, this.onBackToHome, this.progressController);

//   late int currentLevel;
//   late int currentRound;
//   List<CardComponent> cards = [];
//   SpriteComponent? targetImage;
//   int? targetIndex;
//   GameState state = GameState.memorizing;
//   double timer = 0;
//   bool feedbackShown = false;
//   ProgressBar? progressBar;
//   TimerCircle? timerCircle;
//   late TextComponent titleText;
//   late double memorizeDuration;
//   late GameRound currentGame;
//   late double guessDuration;
//   late List<String> selectedImages;

//   @override
//   void render(Canvas canvas) {
//     final rect = Rect.fromLTWH(0, 0, size.x, size.y);
//     final gradient = ui.Gradient.linear(
//       Offset(0, 0),
//       Offset(0, size.y),
//       [Color(0xFF00204D), Color(0xFF0050AC), Color(0xFF00d4ff)],
//       [0.0, 0.5, 1.0],
//     );
//     final paint = Paint()..shader = gradient;
//     canvas.drawRect(rect, paint);
//     super.render(canvas);
//   }

//   @override
//   Future<void> onLoad() async {
//     await loadCurrentGame();

//     titleText = TextComponent(
//       text: 'MEMORIZE IMAGES',
//       textRenderer: TextPaint(
//         style: TextStyle(
//           color: Colors.white,
//           fontSize: 30,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//       position: Vector2(size.x / 2, 30),
//       anchor: Anchor.topCenter,
//     );
//     add(titleText);
//   }

//   Future<void> loadCurrentGame() async {
//     for (final card in cards) {
//       card.removeFromParent();
//     }
//     cards.clear();

//     currentLevel = progressController.currentLevel;
//     currentRound = progressController.currentRound;

//     if (currentLevel >= levels.length) currentLevel = levels.length - 1;
//     if (currentRound >= levels[currentLevel].rounds.length) {
//       currentRound = 0;
//       progressController.currentRound = 0;
//       await progressController.saveProgress();
//     }

//     currentGame = levels[currentLevel].rounds[currentRound];
//     memorizeDuration = currentGame.memorizeDuration;
//     guessDuration = currentGame.guessDuration;

//     final shuffled = [...currentGame.imagePool]..shuffle();
//     selectedImages = shuffled.take(currentGame.imageCount).toList();
//     final cardBackSprite = await Sprite.load('card_back.jpg');

//     for (int i = 0; i < selectedImages.length; i++) {
//       final row = i ~/ 3;
//       final col = i % 3;
//       final position = Vector2(
//         col * (GameConstants.cardSize + GameConstants.spacing) + 50,
//         row * (GameConstants.cardSize + GameConstants.spacing) + 200,
//       );
//       final card = CardComponent(
//         position: position,
//         index: i,
//         imagePath: selectedImages[i],
//         cardBackSprite: cardBackSprite,
//       );
//       cards.add(card);
//       add(card);
//     }

//     await Future.wait(cards.map((card) => card.onLoad()));

//     timer = memorizeDuration;

//     progressBar?.removeFromParent();
//     progressBar = ProgressBar(
//       position: Vector2(size.x / 2, size.y - 50),
//       duration: memorizeDuration,
//     );
//     add(progressBar!);

//     for (var card in cards) {
//       card.showImage();
//     }

//     state = GameState.memorizing;
//     feedbackShown = false;
//   }



//   void updateTitle() {
//     titleText.text = (state == GameState.memorizing)
//         ? 'MEMORIZE IMAGES'
//         : 'WHERE WAS IT?';
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);

//     if (state == GameState.memorizing) {
//       timer -= dt;
//       progressBar?.progress = timer / memorizeDuration;
//       if (timer <= 0) {
//         progressBar?.removeFromParent();
//         state = GameState.guessing;
//         startGuessingPhase();
//       }
//     } else if (state == GameState.guessing) {
//       timer -= dt;
//       progressBar?.progress = timer / guessDuration;
//       timerCircle?.updateTime(timer);
//       if (timer <= 0 && !feedbackShown) {
//         progressBar?.removeFromParent();
//         showFeedback('times_up');
//       }
//     }
//   }

//   void startGuessingPhase() async {
//     for (var card in cards) {
//       card.removeFromParent();
//     }

//     updateTitle();

//     targetIndex = Random().nextInt(currentGame.imageCount);
//     final targetSprite = await Sprite.load(selectedImages[targetIndex!]);
//     targetImage = SpriteComponent(
//       sprite: targetSprite,
//       position: Vector2(size.x / 2, 150),
//       size: Vector2(GameConstants.cardSize, GameConstants.cardSize),
//       anchor: Anchor.center,
//     );
//     add(targetImage!);

//     // Add 6 guess buttons (2 rows × 3 columns)
//     for (int i = 0; i < currentGame.imageCount; i++) {
//       final row = i ~/ 3;
//       final col = i % 3;
//       final btn = RoundedButtonComponent(
//         position: Vector2(100 + col * 100, 300 + row * 100),
//         text: '${i + 1}',
//         onPressed: () {
//           if (!feedbackShown) {
//             feedbackShown = true;
//             final isCorrect = i == targetIndex;
//             showFeedback(isCorrect ? 'correct' : 'wrong');
//           }
//         },
//       );
//       add(btn);
//     }

//     timer = guessDuration;
//     progressBar?.reset(guessDuration);
//     timerCircle = TimerCircle(
//       position: Vector2(size.x - 50, 50),
//       duration: guessDuration,
//     );
//     add(timerCircle!);
//   }

//   void showFeedback(String type) async {
//     String? spritePath;
//     String? message;
//     VoidCallback? onPrimary;
//     String? primaryLabel;

//     final isGameCompleted =
//         progressController.isLastLevel() && progressController.isLastRound();

//     if (type == 'correct') {
//       spritePath = 'correct.png';
//       if (isGameCompleted) {
//         message = '🎉 Game Completed!';
//         primaryLabel = 'Go to Home';
//         onPrimary = () {
//           print('✅ Game completed, navigating to home');
//           onBackToHome();
//         };
//       } else {
//         message = 'Correct Answer';
//         primaryLabel = 'Next Round';
//         onPrimary = () {
//           print('➡ Advancing to next round');
//           progressController.advanceRound();
//           progressController.saveProgress();
//           resetGame();
//         };
//       }
//     } else if (type == 'wrong') {
//       spritePath = 'wrong.png';
//       message = 'Wrong Answer';
//       primaryLabel = 'Play Again';
//       onPrimary = () {
//         print('🔁 Restarting current round');
//         resetGame();
//       };
//     } else if (type == 'times_up') {
//       spritePath = null;
//       message = 'Time\'s Up!';
//       primaryLabel = 'Play Again';
//       onPrimary = () {
//         print('🔁 Restarting after time up');
//         resetGame();
//       };
//     }

//     add(
//       FeedbackOverlay(
//         size: size,
//         spritePath: spritePath,
//         message: message,
//         primaryLabel: primaryLabel,
//         onPrimary: onPrimary,
//         onBackToHome: () {
//           print('🏠 Going back to home');
//           if (!isGameCompleted) {
//             progressController.advanceRound();
//             progressController.saveProgress();
//           }
//           onBackToHome();
//         },
//       ),
//     );
//   }

//   void resetGame() {
//     state = GameState.memorizing;
//     feedbackShown = false;
//     timer = memorizeDuration;

//     targetImage?.removeFromParent();
//     timerCircle?.removeFromParent();
//     progressBar?.reset(memorizeDuration);

//     for (var card in cards) {
//       card.reset();
//       card.showImage();
//     }
//     loadCurrentGame();
//     print(
//       "➡ Setup: Level ${progressController.currentLevel}, Round ${progressController.currentRound}",
//     );
//   }
// }

// class FeedbackOverlay extends PositionComponent
//     with HasGameRef<FlameGame>, TapCallbacks {
//   final String? spritePath;
//   final String? message;
//   final String? primaryLabel;
//   final VoidCallback? onPrimary;
//   final VoidCallback onBackToHome;

//   late TextComponent msgText;
//   SpriteComponent? icon;
//   late ButtonComponent primaryButton;
//   late ButtonComponent homeButton;

//   FeedbackOverlay({
//     required Vector2 size,
//     this.spritePath,
//     this.message,
//     this.primaryLabel,
//     this.onPrimary,
//     required this.onBackToHome,
//   }) {
//     this.size = size;
//   }

//   @override
//   Future<void> onLoad() async {
//     position = Vector2.zero();

//     add(
//       RectangleComponent(
//         position: Vector2(20, 100),
//         size: size - Vector2(40, 200),
//         paint: Paint()..color = Colors.black.withOpacity(0.75),
//       ),
//     );

//     if (spritePath != null) {
//       icon =
//           SpriteComponent()
//             ..sprite = await Sprite.load(spritePath!)
//             ..size = Vector2(100, 100)
//             ..position = size / 2 - Vector2(50, 250);
//       add(icon!);
//     }

//     if (message != null) {
//       msgText = TextComponent(
//         text: message!,
//         anchor: Anchor.center,
//         position: size / 2 - Vector2(0, 50),
//         textRenderer: TextPaint(
//           style: const TextStyle(
//             color: Colors.white,
//             fontSize: 28,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       );
//       add(msgText);
//     }

//     primaryButton = ButtonComponent(
//       position: size / 2 + Vector2(0, 30),
//       anchor: Anchor.center,
//       onPressed: () {
//         if (onPrimary != null) {
//           onPrimary!();
//         }
//         removeFromParent();
//       },
//       button: RectangleComponent(
//         size: Vector2(200, 55),
//         paint:
//             Paint()
//               ..shader = ui.Gradient.linear(
//                 Offset(0, 0),
//                 Offset(200, 0),
//                 [Colors.green[700]!, Colors.green[400]!],
//                 [0.0, 1.0],
//               )
//               ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 5.0),
//       ),
//       children: [
//         TextComponent(
//           text: primaryLabel,
//           anchor: Anchor.center,
//           position: Vector2(100, 27.5),
//           textRenderer: TextPaint(
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     );
//     add(primaryButton);

//     homeButton = ButtonComponent(
//       position: size / 2 + Vector2(0, 100),
//       anchor: Anchor.center,
//       onPressed: () {
//         onBackToHome();
//         removeFromParent();
//       },
//       button: RectangleComponent(
//         size: Vector2(200, 55),
//         paint:
//             Paint()
//               ..shader = ui.Gradient.linear(
//                 Offset(0, 0),
//                 Offset(200, 0),
//                 [Colors.red[700]!, Colors.red[400]!],
//                 [0.0, 1.0],
//               )
//               ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 5.0),
//       ),
//       children: [
//         TextComponent(
//           text: 'Back to Home',
//           anchor: Anchor.center,
//           position: Vector2(100, 27.5),
//           textRenderer: TextPaint(
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     );
//     add(homeButton);
//   }
// }

// class ProgressBar extends PositionComponent {
//   double progress = 1.0;
//   final double duration;

//   ProgressBar({required Vector2 position, required this.duration})
//     : super(position: position, anchor: Anchor.center);

//   @override
//   void render(Canvas canvas) {
//     final barWidth = GameConstants.progressBarWidth;
//     final barHeight = GameConstants.progressBarHeight;
//     final radius = Radius.circular(barHeight / 2);

//     final bgRect = RRect.fromRectAndRadius(
//       Rect.fromLTWH(-barWidth / 2, -barHeight / 2, barWidth, barHeight),
//       radius,
//     );

//     final fgRect = RRect.fromRectAndRadius(
//       Rect.fromLTWH(
//         -barWidth / 2,
//         -barHeight / 2,
//         barWidth * progress,
//         barHeight,
//       ),
//       radius,
//     );

//     final backgroundPaint = Paint()..color = Color(0xFFE0E0E0);

//     final gradient = ui.Gradient.linear(
//       Offset(-barWidth / 2, 0),
//       Offset(barWidth / 2, 0),
//       [Color(0xFFFFA726), Color(0xFFFFEB3B), Color(0xFF66BB6A)],
//       [0.0, 0.5, 1.0],
//     );
//     final progressPaint = Paint()..shader = gradient;

//     final glowPaint =
//         Paint()
//           ..color = Colors.white.withOpacity(0.4)
//           ..maskFilter = MaskFilter.blur(BlurStyle.normal, 8);

//     final borderPaint =
//         Paint()
//           ..color = Colors.white.withOpacity(0.8)
//           ..style = PaintingStyle.stroke
//           ..strokeWidth = 3;

//     canvas.drawRRect(bgRect, backgroundPaint);
//     canvas.drawRRect(fgRect, glowPaint);
//     canvas.drawRRect(fgRect, progressPaint);
//     canvas.drawRRect(fgRect, borderPaint);
//   }

//   void reset(double newDuration) {
//     progress = 1.0;
//   }
// }



// class ImageSpinnerOverlayComponent extends PositionComponent with HasGameRef {
//   late SpriteComponent spinner;
//   late TextComponent loadingText;
//   double rotation = 0;

//   @override
//   Future<void> onLoad() async {
//     size = gameRef.size;

//     // Dark background
//     final background = RectangleComponent(
//       size: size,
//       paint: Paint()..color = Colors.black.withOpacity(0.7),
//       position: Vector2.zero(),
//     );
//     add(background);

//     // Loading text
//     loadingText = TextComponent(
//       text: 'LOADING...',
//       position: size / 2 + Vector2(0, 60),
//       anchor: Anchor.center,
//       textRenderer: TextPaint(
//         style: const TextStyle(
//           fontSize: 28,
//           fontWeight: FontWeight.bold,
//           color: Colors.white,
//         ),
//       ),
//     );
//     add(loadingText);

//     // Rotating image spinner
//     final sprite = await Sprite.load('images/pineapple.png');
//     spinner = SpriteComponent(
//       sprite: sprite,
//       size: Vector2(60, 60),
//       position: size / 2,
//       anchor: Anchor.center,
//     );
//     add(spinner);
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);
//     rotation += dt * 4; // Adjust speed
//     spinner.angle = rotation;
//   }
// }




// class LoadingOverlayComponent extends PositionComponent with HasGameRef {
//   late TextComponent loadingText;
//   late CircleComponent spinner;
//   double rotation = 0;

//   LoadingOverlayComponent();

//   @override
//   Future<void> onLoad() async {
//     size = gameRef.size;

//     // Dark translucent background
//     final background = RectangleComponent(
//       size: size,
//       paint: Paint()..color = Colors.black.withOpacity(0.7),
//       position: Vector2.zero(),
//     );
//     add(background);

//     // Loading text
//     loadingText = TextComponent(
//       text: 'LOADING...',
//       textRenderer: TextPaint(
//         style: TextStyle(
//           fontSize: 28,
//           fontWeight: FontWeight.bold,
//           color: Colors.white,
//         ),
//       ),
//       anchor: Anchor.center,
//       position: size / 2 + Vector2(0, 40),
//     );
//     add(loadingText);

//     // Spinner circle
//     spinner = CircleComponent(
//       radius: 20,
//       paint: Paint()..color = Colors.white,
//       position: size / 2,
//       anchor: Anchor.center,
//     );
//     add(spinner);
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);
//     // Rotate the spinner for animation effect
//     rotation += dt * 5; // Adjust speed as needed
//     spinner.angle = rotation;
//   }
// }


// class CardBackground extends PositionComponent with HasGameRef {
//   final double margin = 24.0;

//   @override
//   Future<void> onLoad() async {
//     size = gameRef.size; // Get size directly from the game
//     super.onLoad();
//   }

//   @override
//   void render(Canvas canvas) {
//     final rect = RRect.fromRectAndRadius(
//       Rect.fromLTWH(
//         margin,
//         120,
//         size.x - margin * 2,
//         size.y - 240,
//       ),
//       const Radius.circular(24),
//     );

//     final paint = Paint()..color = Colors.white;
//     canvas.drawRRect(rect, paint);
//   }
// }




// class RoundedButtonComponent extends PositionComponent with TapCallbacks {
//   final String text;
//   final double buttonSize;
//   final void Function()? onPressed;

//   RoundedButtonComponent({
//     required Vector2 position,
//     required this.text,
//     this.onPressed,
//     this.buttonSize = 80,
//   }) : super(
//           position: position,
//           size: Vector2(buttonSize, buttonSize),
//           anchor: Anchor.center,
//         );

//   @override
//   void render(Canvas canvas) {
//     final rect = RRect.fromRectAndRadius(
//       Rect.fromLTWH(0, 0, size.x, size.y),
//       const Radius.circular(16),
//     );

//     final paint = Paint()..color = Colors.blue;
//     canvas.drawRRect(rect, paint);

//     final textPainter = TextPainter(
//       text: TextSpan(
//         text: text,
//         style: const TextStyle(
//           fontSize: 28,
//           fontWeight: FontWeight.bold,
//           color: Colors.white,
//         ),
//       ),
//       textAlign: TextAlign.center,
//       textDirection: TextDirection.ltr,
//     );

//     textPainter.layout(
//       minWidth: 0,
//       maxWidth: size.x,
//     );

//     final offset = Offset(
//       (size.x - textPainter.width) / 2,
//       (size.y - textPainter.height) / 2,
//     );
//     textPainter.paint(canvas, offset);
//   }

//   @override
//   void onTapDown(TapDownEvent event) {
//     onPressed?.call();
//   }
// }

import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/components/views/popup_screen.dart';
import 'models/memory_game.dart';
import '/Gamescreens/memorizeGame/constants.dart';
import '/Gamescreens/memorizeGame/controllers/memory_game_controller.dart';
//import 'package:task_1/Gamescreens/memorizeGame/home_screen.dart';
import 'components/card_component.dart';
//import 'feedback_component.dart';
import 'progress_bar.dart';
import 'components/timer_circle.dart';
import 'dart:ui' as ui;

enum GameState { memorizing, guessing, feedback }

class MemoryGame extends FlameGame with TapDetector   {
 BuildContext? _context;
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
    [
      Color(0xFF8A2BE2), // Purple
      Color(0xFFDA70D6), // Orchid
      Color(0xFFBA55D3), // MediumOrchid
    ],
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
  late RoundedContainerComponent imageContainer;
  //late int roundIndex;
  late double memorizeDuration;
  late GameRound currentGame;
  late double guessDuration;
  late List<String> selectedImages;
    late RectangleComponent appBar;
  late SpriteComponent backButton;
  late SpriteComponent resetButton;


    // this will hold the Flutter context

  void setContext(BuildContext context) {
    _context = context;
  }
   
Future<void> loadCurrentGame() async {
  for (final card in cards) {
    card.removeFromParent();
  }
  cards.clear();

  currentLevel = progressController.currentLevel;
  currentRound = progressController.currentRound;
  if (currentLevel >= levels.length) currentLevel = levels.length - 1;
  if (currentRound >= levels[currentLevel].rounds.length) {
    currentRound = 0;
    progressController.currentRound = 0;
    await progressController.saveProgress();
  }

  currentGame = levels[currentLevel].rounds[currentRound];
  memorizeDuration = currentGame.memorizeDuration;
  guessDuration = currentGame.guessDuration;

  final shuffled = [...currentGame.imagePool]..shuffle();
  selectedImages = shuffled.take(currentGame.imageCount).toList();
  final cardBackSprite = await Sprite.load('card_back.jpg');

  // 👉 Add white rounded container
  final containerMargin = 30.0;
  final containerTop = 140.0;
  final containerHeight = size.y * 0.6;
  final containerWidth = size.x - 2 * containerMargin;
  
  final imageContainer = RoundedContainerComponent(
    position: Vector2(containerMargin, containerTop),
    size: Vector2(containerWidth, containerHeight),
    borderRadius: 25.0,
    gradientColors: [Color(0xFFFFFFFF), Color(0xFFF5F5F5)],
    borderWidth: 2.0,
    borderColor: Colors.deepPurple,
    addShadow: true,
    opacity: 0.95,
    onTap: () {
      print("🖱️ Container tapped (optional use)");
    },
  );
  add(imageContainer);

  // 👉 Add cards in 2x3 grid
  final columns = 2;
  final rows = 3;
  final spacing = 20.0;
  final cardSize = GameConstants.cardSize;

  final totalWidth = columns * cardSize + (columns - 1) * spacing;
  final totalHeight = rows * cardSize + (rows - 1) * spacing;

  final startX = (size.x - totalWidth) / 2;
  final startY = containerTop + (containerHeight - totalHeight) / 2+80;

  for (int i = 0; i < selectedImages.length; i++) {
    final row = i ~/ columns;
    final col = i % columns;

    final position = Vector2(
      startX + col * (cardSize + spacing),
      startY + row * (cardSize + spacing),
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

  // Add progress bar at bottom
  progressBar?.removeFromParent();
  progressBar = ProgressBar(
    position: Vector2(size.x / 2, size.y - 90),
    duration: memorizeDuration,
  );
  add(progressBar!);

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
      //final double height = 60;
    //final Vector2 barSize = Vector2( size.x, height);
   

   final textTitleSprite = await loadSprite('memorize_text.png');

// Centered position in the white bar
final centerX = (size.x / 2) - 64; // assuming image width is 128
final centerY = 10.0; // same vertical padding as buttons

final textTitle = SpriteComponent(
  sprite: textTitleSprite,
  position: Vector2(centerX, centerY),
  size: Vector2(128, 50), // adjust this to match your image size
  priority: 2,
);

// Add the title image
add(textTitle);
    // Simulated gradient using two rectangles
    // final backgroundTop = RectangleComponent(
    //   size: barSize,
    //   position: Vector2.zero(),
    //   paint: Paint()..color = const Color(0xFFF9F9F9),
    //   priority: 1,
    // );

    // final bottomShadow = RectangleComponent(
    //   size: Vector2(barSize.x, 4),
    //   position: Vector2(0, height),
    //   paint: Paint()..color = Colors.black.withOpacity(0.1),
    //   priority: 0,
    // );

    // addAll([backgroundTop, bottomShadow]);

    // Load icon sprites
    final backSprite = await loadSprite('arrow_back.png');
    final resetSprite = await loadSprite('reset.png');

    // Back button
   final  backButton = ButtonComponent(
    button: TappableSprite(sprite: backSprite, size:Vector2(32, 32), 
    onPressed: () async{
            print('Back button tapped');
            // Handle navigation (or pause and pop screen externally)
           onBackToHome();
          },
    
    ),
      
      
      position: Vector2(10, 14), // Padding
      priority: 2,
      size: Vector2(32, 32),
          
        );
      
   

    // Reset button
   final resetButton = ButtonComponent(


    button: TappableSprite(sprite: resetSprite, size: Vector2(32, 32),
    onPressed: () async {
    print("Reset button tapped");
     openSettings();
      
    //progressController.resetProgress();
  
    // onBackToHome();
    // await  loadCurrentGame();
    // resetGame();
  },
    
    ),
 
  position: Vector2(size.x - 42, 14),
  size: Vector2(32, 32),
  priority: 2,
  
  
);
 add(backButton);
add(resetButton);
  


    titleText = TextComponent(
      text: 'MEMORIZE IMAGES',
      textRenderer: TextPaint(
        style: TextStyle(
          color: Colors.white,
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
      ),
      position: Vector2(size.x / 2, 70),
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
void closeSetting(){
  progressBar?.resume();
  children.where((c) => c.priority >= 10).toList().forEach((c) {
      c.removeFromParent();
    });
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
      position: Vector2(160, 140),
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

  void openSettings() {
  pauseEngine();
  
  overlays.add('SettingsOverlay');
}
  void showSettingsPopup() {
    showDialog(
      context: _context!,
      barrierDismissible: true, // Allows dismissal by tapping outside
      builder: (_) =>  SettingsPopup(game: this,), // Replace 'null' with actual game instance if needed
    );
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


class RoundedContainerComponent extends PositionComponent with TapCallbacks {
  final double borderRadius;
  final Color? color;
  final double borderWidth;
  final Color? borderColor;
  final bool addShadow;
  final double opacity;
  final List<Color>? gradientColors; // ← NEW: Gradient support
  final VoidCallback? onTap;         // ← NEW: Tap callback

  RoundedContainerComponent({
    required Vector2 position,
    required Vector2 size,
    this.borderRadius = 20.0,
    this.color,
    this.borderWidth = 0,
    this.borderColor,
    this.addShadow = false,
    this.opacity = 1.0,
    this.gradientColors,
    this.onTap,
  }) {
    this.position = position;
    this.size = size;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final rect = Rect.fromLTWH(0, 0, size.x, size.y);
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));

    // Main paint
    final paint = Paint()..style = PaintingStyle.fill;

    if (gradientColors != null && gradientColors!.length >= 2) {
      paint.shader =ui.Gradient.linear(
        rect.topCenter,
        rect.bottomCenter,
        gradientColors!,
      );
    } else if (color != null) {
      paint.color = color!.withOpacity(opacity);
    }

    // Shadow (optional)
    if (addShadow) {
      final shadowPath = Path()..addRRect(rrect.shift(Offset(4, 4)));
      canvas.drawPath(
        shadowPath,
        Paint()..color = Colors.black.withOpacity(0.2),
      );
    }

    // Fill with color/gradient
    canvas.drawRRect(rrect, paint);

    // Border (optional)
    if (borderWidth > 0 && borderColor != null) {
      final borderPaint = Paint()
        ..color = borderColor!.withOpacity(opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderWidth;
      canvas.drawRRect(rrect, borderPaint);
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (onTap != null) {
      onTap!();
    }
  }
}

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

class TappableSprite extends SpriteComponent with TapCallbacks {
   final VoidCallback onPressed;

  TappableSprite({
    required super.sprite,
    
    required super.size,
    
    required this.onPressed,
    super.priority,
    
  });

  @override
  void onTapDown(TapDownEvent event) {
    print('Back button tapped');
    onPressed(); // Trigger your callback
  }
 
}