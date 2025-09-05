

import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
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

// class MemoryGame extends FlameGame with TapDetector   {
//  BuildContext? _context;
//    //final List<GameRound> rounds;
//     final List<GameLevel> levels;
//    final GameProgressController progressController;
//     final VoidCallback onBackToHome;
//   MemoryGame( this.levels,   this.onBackToHome,this. progressController);
//  @override
// void render(Canvas canvas) {
//   final rect = Rect.fromLTWH(0, 0, size.x, size.y);
//   final gradient = ui.Gradient.linear(
//     Offset(0, 0),
//     Offset(0, size.y),
//     [
//       Color(0xFF8A2BE2), // Purple
//       Color(0xFFDA70D6), // Orchid
//       Color(0xFFBA55D3), // MediumOrchid
//     ],
//     [0.0, 0.5, 1.0],
//   );
//   final paint = Paint()..shader = gradient;
//   canvas.drawRect(rect, paint);

//   super.render(canvas);
// }

//     late int currentLevel;
//   late int currentRound;
//   List<CardComponent> cards = [];
//   SpriteComponent? targetImage;
//   int? targetIndex;
//   GameState state = GameState.memorizing;
//   double timer = 0;
//   bool feedbackShown = false;
//    ProgressBar? progressBar;
//   TimerCircle? timerCircle;
//   late TextComponent titleText;
//   late RoundedContainerComponent imageContainer;
//   //late int roundIndex;
//   late double memorizeDuration;
//   late GameRound currentGame;
//   late double guessDuration;
//   late List<String> selectedImages;
//     late RectangleComponent appBar;
//   late SpriteComponent backButton;
//   late SpriteComponent resetButton;
//   int currentTargetIndex = 0; // index of current target in the round
// List<int> targetOrder = []; 

//     // this will hold the Flutter context

//   void setContext(BuildContext context) {
//     _context = context;
//   }
   
// Future<void> loadCurrentGame() async {
//   for (final card in cards) {
//     card.removeFromParent();
//   }
//   cards.clear();

//   currentLevel = progressController.currentLevel;
//   currentRound = progressController.currentRound;
//   if (currentLevel >= levels.length) currentLevel = levels.length - 1;
//   if (currentRound >= levels[currentLevel].rounds.length) {
//     currentRound = 0;
//     progressController.currentRound = 0;
//     await progressController.saveProgress();
//   }

//   currentGame = levels[currentLevel].rounds[currentRound];
//   memorizeDuration = currentGame.memorizeDuration;
//   guessDuration = currentGame.guessDuration;

//   final shuffled = [...currentGame.imagePool]..shuffle();
//   selectedImages = shuffled.take(currentGame.imageCount).toList();
//   final cardBackSprite = await Sprite.load('card_back.jpg');

//   // 👉 Add white rounded container
//   final containerMargin = 30.0;
//   final containerTop = 140.0;
//   final containerHeight = size.y * 0.6;
//   final containerWidth = size.x - 2 * containerMargin;
  
//   final imageContainer = RoundedContainerComponent(
//     position: Vector2(containerMargin, containerTop),
//     size: Vector2(containerWidth, containerHeight),
//     borderRadius: 25.0,
//     gradientColors: [Color(0xFFFFFFFF), Color(0xFFF5F5F5)],
//     borderWidth: 2.0,
//     borderColor: Colors.deepPurple,
//     addShadow: true,
//     opacity: 0.95,
//     onTap: () {
//       print("🖱️ Container tapped (optional use)");
//     },
//   );
//   add(imageContainer);

  
//   final columns = 2;
//   final rows = 3;
//   final spacing = 20.0;
//   final cardSize = GameConstants.cardSize;

//   final totalWidth = columns * cardSize + (columns - 1) * spacing;
//   final totalHeight = rows * cardSize + (rows - 1) * spacing;

//   final startX = (size.x - totalWidth) / 2;
//   final startY = containerTop + (containerHeight - totalHeight) / 2+80;

//   for (int i = 0; i < selectedImages.length; i++) {
//     final row = i ~/ columns;
//     final col = i % columns;

//     final position = Vector2(
//       startX + col * (cardSize + spacing),
//       startY + row * (cardSize + spacing),
//     );

//     final card = CardComponent(
//       position: position,
//       index: i,
//       imagePath: selectedImages[i],
//       cardBackSprite: cardBackSprite,
//     );

//     cards.add(card);
//     add(card);
//   }

//   await Future.wait(cards.map((card) => card.onLoad()));
//   timer = memorizeDuration;

//   // Add progress bar at bottom
//   progressBar?.removeFromParent();
//   progressBar = ProgressBar(
//     position: Vector2(size.x / 2, size.y - 90),
//     duration: memorizeDuration,
//   );
//   add(progressBar!);

//   for (var card in cards) {
//     card.showImage();
//   }

//   state = GameState.memorizing;
//   feedbackShown = false;
//   print("➡️ Loaded Level ${currentLevel + 1}, Round ${currentRound + 1}");
// }


//   @override
//   Future<void> onLoad() async {
//    await loadCurrentGame();
//       //final double height = 60;
//     //final Vector2 barSize = Vector2( size.x, height);
   

//    final textTitleSprite = await loadSprite('memorize_text.png');

// // Centered position in the white bar
// final desiredWidth = size.x * 0.4;
// final aspectRatio = textTitleSprite.srcSize.y / textTitleSprite.srcSize.x;
// final desiredHeight = desiredWidth * aspectRatio;

// final textTitle = SpriteComponent(
//   sprite: textTitleSprite,
//   size: Vector2(desiredWidth, desiredHeight),
//   anchor: Anchor.center, // Important for perfect centering
//   position: Vector2(
//     size.x / 2, // center horizontally
//     60,     // center vertically in a 60px navbar
//   ),
//   priority: 2,
// );
// add(textTitle);
   
//     // Load icon sprites
//     final backSprite = await loadSprite('arrow_back.png');
//     final resetSprite = await loadSprite('reset.png');

//     // Back button
//    final  backButton = ButtonComponent(
//     button: TappableSprite(sprite: backSprite, size:Vector2(32, 32), 
//     onPressed: () async{
//             print('Back button tapped');
//             // Handle navigation (or pause and pop screen externally)
//            onBackToHome();
//           },
    
//     ),
      
      
//       position: Vector2(10, 14), // Padding
//       priority: 2,
//       size: Vector2(32, 32),
          
//         );
      
   

//     // Reset button
//    final resetButton = ButtonComponent(


//     button: TappableSprite(sprite: resetSprite, size: Vector2(32, 32),
//     onPressed: () async {
//     print("Reset button tapped");
//      openSettings();
      
   
//   },
    
//     ),
 
//   position: Vector2(size.x - 42, 14),
//   size: Vector2(32, 32),
//   priority: 2,
  
  
// );
//  add(backButton);
// add(resetButton);
  


  
    
//   }

//   @override
//   void update(double dt,) {
//     super.update(dt);
//    if (state == GameState.memorizing) {
//   timer -= dt;
//   progressBar?.progress = timer / memorizeDuration;
//   if (timer <= 0) {
   
//     progressBar?.removeFromParent();

//     state = GameState.guessing;
//     startGuessingPhase();
//   }
// } else if (state == GameState.guessing) {
//   timer -= dt;
//   progressBar?.progress = timer / guessDuration;
//   timerCircle?.updateTime(timer);

//   if (timer <= 0 && !feedbackShown) {
    
//     progressBar?.removeFromParent();

//     openTimesUp();
//   }
// }
//   }
// void closeSetting(){
//   progressBar?.resume();
//   children.where((c) => c.priority >= 10).toList().forEach((c) {
//       c.removeFromParent();
//     });
// }
// void startNextRound()  {
//   final advanced = progressController.advanceRound();
//   if (!advanced) {
//     // Game over — show completion overlay
//     overlays.add('gameComplete');
//     return;
//   }

//   // Reset game state
//   cards.clear();
//   removeAll(children); // Clean up UI

//   // Load next round info
//   currentLevel = progressController.currentLevel;
//   currentRound = progressController.currentRound;
//   currentGame = levels[currentLevel].rounds[currentRound];
//   memorizeDuration = currentGame.memorizeDuration;
//   guessDuration = currentGame.guessDuration;

//   final shuffled = [...currentGame.imagePool]..shuffle();
//   selectedImages = shuffled.take(currentGame.imageCount).toList();

//   // Restart next round
   
// }


//   void startGuessingPhase() async {
//     // Hide all cards with animation
//     for (var card in cards) {
//       card.hideImage();
//     }

//     // Choose random target image
//     // targetIndex = Random().nextInt(currentGame.imageCount);
//     // final targetSprite = await Sprite.load(
//     //   selectedImages[targetIndex!],
//     //   // GameConstants.imagePaths[targetIndex!],
//     // );
    

//     // targetImage = SpriteComponent(
//     //   sprite: targetSprite,
//     //   position: Vector2(160, 140),
//     //   size: Vector2(GameConstants.cardSize, GameConstants.cardSize),
//     // );
//     // add(targetImage!);
//      targetOrder = List.generate(currentGame.imageCount, (i) => i)..shuffle();
//   currentTargetIndex = 0;

//   await showNextTarget();
//     // Reset progress bar for guessing phase
//     progressBar?.reset(guessDuration);

//     // Add timer circle
//     timerCircle = TimerCircle(
//       position: Vector2(size.x - 50, 90),
//       duration: guessDuration,
//     );
//     add(timerCircle!);

//     timer = guessDuration;
//   }

//   @override
//   void onTapDown(TapDownInfo info,) {
//     if (state != GameState.guessing || feedbackShown) return;
     

//      for (var card in cards) {
//     if (card.containsPoint(info.eventPosition.global)) {
//       feedbackShown = true;
//       card.flipToShow();

//       final expectedIndex = targetOrder[currentTargetIndex];
//       final isCorrect = card.index == expectedIndex;

//      if (isCorrect){
//       openRightAnswere();
//      }
//      else{
//       openWrongAnswere();
//      }
      

//       // After short delay → move to next target
//       // Future.delayed(Duration(seconds: 1), () {
//       //   feedbackShown = false;
//       //   currentTargetIndex++;
//       //   showNextTarget();
//       // });

//       break;
//     }
//   }
    
//   }
  
//  Future<void> showNextTarget() async {
//   if (targetImage != null) {
//     targetImage!.removeFromParent();
//   }

//   if (currentTargetIndex >= targetOrder.length) {
//     // all targets done → show final feedback
//      openFeedBack();
//     return;
//   }

//   final index = targetOrder[currentTargetIndex];
//   final targetSprite = await Sprite.load(selectedImages[index]);

//   targetImage = SpriteComponent(
//     sprite: targetSprite,
//     position: Vector2(160, 140),
//     size: Vector2(GameConstants.cardSize, GameConstants.cardSize),
//   );
//   add(targetImage!);
// }


//   void openSettings() {
//   pauseEngine();
  
//   overlays.add('SettingsOverlay');
// }


// void openRightAnswere() {
//   pauseEngine();
  
//   overlays.add('RightAnswerOverlay');
// }
// void openFeedBack() {
//   pauseEngine();
  
//   overlays.add('FeedbackOverlay');
// }
// void openWrongAnswere() {
//   pauseEngine();
  
//   overlays.add('WrongAnswerOverlay');
// }
// void openTimesUp() {
//   pauseEngine();
  
//   overlays.add('TimesUpOverlay');
// }

//   void showSettingsPopup() {
//     showDialog(
//       context: _context!,
//       barrierDismissible: true, // Allows dismissal by tapping outside
//       builder: (_) =>  SettingsPopup(game: this,), // Replace 'null' with actual game instance if needed
//     );
//   }
//   void playCurrentRoundAgain()  {
//   // Clear previous UI and game components
//   overlays.remove('feedback');
//   //removeAll(cards + [if (targetImage != null) targetImage!, progressBar]);
//   cards.clear();

//   // Re-fetch current level and round from progressController
//   currentLevel = progressController.currentLevel;
//   currentRound = progressController.currentRound;
//   currentGame = levels[currentLevel].rounds[currentRound];
//   memorizeDuration = currentGame.memorizeDuration;
//   guessDuration = currentGame.guessDuration;

//   // Shuffle the images again if needed
//   final shuffled = [...currentGame.imagePool]..shuffle();
//   selectedImages = shuffled.take(currentGame.imageCount).toList();

//   // Call your game UI re-setup logic
//   startNextRound();
// }

  

// //   void showFeedback(String type) async {
// //   // 🎯 Step 1: Check if this is the very last level+round
// //   final isGameCompleted =
// //       progressController.isLastLevel() && progressController.isLastRound();

// //   // 🎯 Step 2: Variables for UI
// //   String? spritePath;
// //   String message = "";
// //   String primaryLabel = "";
// //   VoidCallback? onPrimary;

// //   // 🎯 Step 3: Define behavior based on feedback type
// //   switch (type) {
// //     case 'correct':
// //       spritePath = 'correct.png';
// //       if (isGameCompleted) {
// //         message = '🎉 Game Completed!';
// //         primaryLabel = 'Go to Home';
// //         onPrimary = () {
// //           print('✅ Game completed, navigating to home');
// //           onBackToHome();
// //         };
// //       } else {
// //         message = '✅ Correct Answer';
// //         primaryLabel = 'Next Round';
// //         onPrimary = () {
// //           print('➡️ Advancing to next round');
// //           progressController.advanceRound();
// //           progressController.saveProgress();
// //           resetGame();
// //         };
// //       }
// //       break;

// //     case 'wrong':
// //       spritePath = 'wrong.png';
// //       message = '❌ Wrong Answer';
// //       primaryLabel = 'Play Again';
// //       onPrimary = () {
// //         print('🔁 Restarting current round');
// //         resetGame();
// //       };
// //       break;

// //     case 'times_up':
// //       spritePath = null;
// //       message = '⏰ Time\'s Up!';
// //       primaryLabel = 'Play Again';
// //       onPrimary = () {
// //         print('🔁 Restarting after time up');
// //         resetGame();
// //       };
// //       break;

// //     default:
// //       print("⚠️ Unknown feedback type: $type");
// //       return;
// //   }

// //   // 🎯 Step 4: Add Overlay component
// //   add(
// //     FeedbackOverlay(
// //       size: size,
// //       spritePath: spritePath,
// //       message: message,
// //       primaryLabel: primaryLabel,
// //       onPrimary: onPrimary,
// //       onBackToHome: () {
// //         print('🏠 Going back to home');
// //         if (!isGameCompleted) {
// //           progressController.advanceRound();
// //           progressController.saveProgress();
// //         }
// //         onBackToHome();
// //       },
// //     ),
// //   );
// // }




//   void resetGame() {
  

//   state = GameState.memorizing;
//   feedbackShown = false;
//   timer = memorizeDuration;

//   targetImage?.removeFromParent();
//   timerCircle?.removeFromParent();
//   progressBar?.reset(memorizeDuration);

//   for (var card in cards) {
//     card.reset();
//     card.showImage();
//   }
//     loadCurrentGame();
//   print("➡️ Setup: Level ${progressController.currentLevel}, Round ${progressController.currentRound}");
 

// }

// }
// Assumed custom components/types you already have
// - CardComponent (with: index, showImage(), hideImage(), flipToShow())
// - ProgressBar (with: reset(double), progress: double, resume())
// - TimerCircle (with: updateTime(double))
// - RoundedContainerComponent
// - GameLevel, GameRound, GameProgressController
// - GameConstants.cardSize
// - enum GameState { memorizing, guessing }

class MemoryGame extends FlameGame with TapDetector {
  MemoryGame(this.levels, this.onBackToHome, this.progressController,this.onLevelComplete);
  final Function(int correct, int wrong)? onLevelComplete;
  final List<GameLevel> levels;
  final GameProgressController progressController;
  final VoidCallback onBackToHome;

  BuildContext? _context; // optional: for showDialog if needed
  void setContext(BuildContext context) => _context = context;

  // --- UI / Render ---
  @override
  void render(Canvas canvas) {
    final rect = Rect.fromLTWH(0, 0, size.x, size.y);
    final gradient = ui.Gradient.linear(
      const Offset(0, 0),
      Offset(0, size.y),
      const [
        Color(0xFF8A2BE2), // Purple
        Color(0xFFDA70D6), // Orchid
        Color(0xFFBA55D3), // MediumOrchid
      ],
      const [0.0, 0.5, 1.0],
    );
    final paint = Paint()..shader = gradient;
    canvas.drawRect(rect, paint);
    super.render(canvas);
  }

  // --- Game State ---
  late int currentLevel;
  late int currentRound;
  late GameRound currentGame;

  GameState state = GameState.memorizing;

  List<CardComponent> cards = [];
  late List<String> selectedImages;

  SpriteComponent? targetImage; // currently displayed target sprite
  List<int> targetOrder = [];   // shuffled order of image indices
  int currentTargetIndex = 0;   // pointer in targetOrder

  double timer = 0;            // counts down (memorize OR per-target guess)
  late double memorizeDuration;
  late double guessDuration;

  bool feedbackShown = false;  // guards against double-open of overlays

  // UI helpers
  ProgressBar? progressBar;
  TimerCircle? timerCircle;
  late RoundedContainerComponent imageContainer;

  // Top bar
  late SpriteComponent backButton;
  late SpriteComponent resetButton;

  // Scoring (for summary)
  int correctCount = 0;
  int wrongCount = 0;

  // Overlay manager (ensure only one visible at a time)
  String? _activeOverlay;
  void _showOverlay(String name) {
    if (_activeOverlay == name) return;
    if (_activeOverlay != null) {
      overlays.remove(_activeOverlay!);
    }
    pauseEngine();
    overlays.add(name);
    _activeOverlay = name;
  }

  void _hideOverlay() {
    if (_activeOverlay != null) {
      overlays.remove(_activeOverlay!);
      _activeOverlay = null;
    }
    resumeEngine();
  }

  // ----------------- Lifecycle -----------------

  @override
  Future<void> onLoad() async {
    await _loadCurrentGame();

    // Title image
    final textTitleSprite = await loadSprite('memorize_text.png');
    final desiredWidth = size.x * 0.4;
    final aspectRatio = textTitleSprite.srcSize.y / textTitleSprite.srcSize.x;
    final desiredHeight = desiredWidth * aspectRatio;

    final textTitle = SpriteComponent(
      sprite: textTitleSprite,
      size: Vector2(desiredWidth, desiredHeight),
      anchor: Anchor.center,
      position: Vector2(size.x / 2, 60),
      priority: 2,
    );
    add(textTitle);

    // Top bar buttons
    final backSprite = await loadSprite('arrow_back.png');
    final resetSprite = await loadSprite('setting.png');

    final backButton = ButtonComponent(
      button: TappableSprite(
        sprite: backSprite,
        size: Vector2(32, 32),
        onPressed: () async {
          onBackToHome();
        },
      ),
      position: Vector2(10, 14),
      priority: 2,
      size: Vector2(32, 32),
    );

    final resetButton = ButtonComponent(
      button: TappableSprite(
        sprite: resetSprite,
        size: Vector2(32, 32),
      onPressed: () {
       
  if (overlays.isActive('SettingsOverlay')) {
    
    overlays.remove('SettingsOverlay');
    resumeEngine();
  } else {
    // If not open, show it
    pauseEngine();
    overlays.add('SettingsOverlay');
  }
}
      ),
      position: Vector2(size.x - 42, 14),
      size: Vector2(32, 32),
      priority: 2,
    );

    add(backButton);
    add(resetButton);
  }
  int _calculateCols(int count) {
  if (count <= 4) return 2;   // 2x2
  if (count <= 6) return 3;   // 3x2
  if (count <= 9) return 3;   // 3x3
  if (count <= 12) return 4;  // 4x3
  return (sqrt(count)).ceil();
}


Future<void> _loadCurrentGame() async {
  // --- 🔄 Clear old state
  for (final c in cards) {
    c.removeFromParent();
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

  // --- 🎲 Pick images
  final shuffled = [...currentGame.imagePool]..shuffle();
  selectedImages = shuffled.take(currentGame.imagePool.length).toList();

  final cardBackSprite = await Sprite.load('card_back.jpg');

  // --- 🎨 Rounded board container
  const containerMargin = 24.0;
  const containerTop = 140.0;
  final containerHeight = size.y * 0.6;
  final containerWidth = size.x - 2 * containerMargin;

  final container = RoundedContainerComponent(
    position: Vector2(containerMargin, containerTop),
    size: Vector2(containerWidth, containerHeight),
    borderRadius: 35.0,
    gradientColors: const [
      Color(0xFFFFFDE7),
      Color(0xFFFFF59D),
    ],
    borderWidth: 4.0,
    borderColor: Colors.orangeAccent,
    addShadow: true,
    opacity: 0.98,
    onTap: () {},
  )..anchor = Anchor.topLeft; // ✅ ensure proper positioning
  add(container);
  imageContainer = container;

  // --- 📐 Dynamic grid (auto-center inside container)
  final cardCount = selectedImages.length;
  final cols = _calculateCols(cardCount);
  final rows = (cardCount / cols).ceil();
  const spacing = 20.0;
  final cardSize = GameConstants.cardSize;

  final totalWidth = cols * cardSize + (cols - 1) * spacing;
  final totalHeight = rows * cardSize + (rows - 1) * spacing;

  final startX = container.position.x + (container.size.x - totalWidth) / 2;
  final startY = container.position.y + (container.size.y - totalHeight) / 2;

  // --- 🃏 Add cards + frames
  for (int i = 0; i < selectedImages.length; i++) {
    final row = i ~/ cols;
    final col = i % cols;

    final cellPos = Vector2(
      startX + col * (cardSize + spacing),
      startY + row * (cardSize + spacing),
    );

    final parentContainer = PositionComponent(
      position: cellPos,
      size: Vector2(cardSize, cardSize),
      anchor: Anchor.topLeft,
    );

    // Frame
    final frame = RoundedContainerComponent(
      position: Vector2.zero(),
      size: Vector2(cardSize+5, cardSize+5),
      borderRadius: 16.0,
      gradientColors: const [Color(0xFFFFFFFF), Color(0xFFF0F0F0)],
      borderWidth: 3.0,
      borderColor: Colors.deepPurpleAccent,
      addShadow: true,
      opacity: 1.0,
    )..anchor = Anchor.topLeft;

    // Card
    final card = CardComponent(
      index: i,
      imagePath: selectedImages[i],
      cardBackSprite: cardBackSprite,
      position: Vector2.zero(), // ✅ not (cardSize, cardSize)!
    )
      ..size = Vector2(cardSize, cardSize)
      ..anchor = Anchor.topLeft;

    parentContainer.add(frame);
    parentContainer.add(card);
    add(parentContainer);

    // Bounce animation
    parentContainer.scale = Vector2.zero();
    parentContainer.add(
      ScaleEffect.to(
        Vector2.all(1.0),
        EffectController(
          duration: 0.5,
          curve: Curves.elasticOut,
          startDelay: i * 0.05,
        ),
      ),
    );

    cards.add(card);
  }

  await Future.wait(cards.map((c) => c.onLoad()));

  // --- Progress bar
  progressBar?.removeFromParent();
  progressBar = ProgressBar(
    position: Vector2(size.x / 2, size.y - 90),
    duration: memorizeDuration,
  );
  add(progressBar!);

  // --- Show images with pulse
  for (var card in cards) {
    card.showImage();
    card.add(
      SequenceEffect([
        ScaleEffect.to(
          Vector2.all(1.1),
          EffectController(duration: 0.3, curve: Curves.easeInOut),
        ),
        ScaleEffect.to(
          Vector2.all(1.0),
          EffectController(duration: 0.3, curve: Curves.easeInOut),
        ),
      ]),
    );
  }

  // --- 🧮 State reset
  state = GameState.memorizing;
  feedbackShown = false;
  correctCount = 0;
  wrongCount = 0;
  timer = memorizeDuration;

  targetImage?..removeFromParent();
  targetImage = null;

  timerCircle?..removeFromParent();
  timerCircle = null;

  _hideOverlay();

  print("➡️ Loaded Level ${currentLevel + 1}, Round ${currentRound + 1}");
}




  // ----------------- Update Loop -----------------

  @override
  void update(double dt) {
    super.update(dt);
      if (overlays.isActive('TimesUpOverlay')) {
    return;
  }

  // If SettingsOverlay is active → we might still want pause
  if (overlays.isActive('SettingsOverlay')) {
    return;
  }
    if (state == GameState.memorizing) {
      timer -= dt;
      progressBar?.progress = timer / memorizeDuration;

      if (timer <= 0) {
        // Hide progress bar for memorize
        progressBar?.removeFromParent();
        state = GameState.guessing;
        startGuessingPhase();
      }
    } else if (state == GameState.guessing) {
      timer -= dt;
      progressBar?.progress = timer / guessDuration;
      timerCircle?.updateTime(timer);

      // Times up per target
      if (timer <= 0 && !feedbackShown) {
        feedbackShown = true;

        _onTimesUp();
      }
    }
  }

  // ----------------- Guessing Flow -----------------
  
void _addTargetImage(Sprite sprite) {

  final rows = 3;
//final cols = 4;

// spacing between cards
const cardSpacing = 20.0;

// total grid dimensions
//final gridWidth = cols * GameConstants.cardSize + (cols - 1) * cardSpacing;
final gridHeight = rows * GameConstants.cardSize + (rows - 1) * cardSpacing;

// offsets to center the grid
//final gridStartX = (size.x - gridWidth) / 2;
final gridStartY = (size.y - gridHeight) / 2;
  // Remove old if exists
  targetImage?.removeFromParent();

  // Compute dynamic position
  final double spacing = 40; // vertical gap between target and grid

  targetImage = SpriteComponent(
    sprite: sprite,
    size: Vector2.all(GameConstants.cardSize),
    anchor: Anchor.center,
      position: Vector2(size.x / 2, gridStartY - GameConstants.cardSize * 0.8),
  );

  // Center horizontally, place above grid
  final double centerX = size.x / 2;
  final double gridTopY = gridStartY - spacing;

  targetImage!.position = Vector2(centerX, gridTopY);

  add(targetImage!);
}



  Future<void> startGuessingPhase() async {
  // hide all cards (including target!)
  for (var card in cards) {
    card.hideImage();   // <-- ensures all are covered again
  }

  // Prepare order and index
  targetOrder = List.generate(currentGame.imageCount, (i) => i)..shuffle();
  currentTargetIndex = 0;

  await showNextTarget();
}

Future<void> showNextTarget() async {
  if (currentTargetIndex >= targetOrder.length) {
    _openFeedbackSummary();
    return;
  }

  // Remove previous target sprite
  targetImage?..removeFromParent();

  final index = targetOrder[currentTargetIndex];
  final sprite = await Sprite.load(selectedImages[index]);

   _addTargetImage(sprite);
   

   
  // Just to be safe, ensure the card at "index" is hidden (covered)
  cards[index].hideImage(animate:false);

  // Reset per-target timer
  timer = guessDuration;

  progressBar?.removeFromParent();
  progressBar = ProgressBar(
    position: Vector2(size.x / 2, size.y - 90),
    duration: guessDuration,
  );
  add(progressBar!);

  timerCircle?..removeFromParent();
  timerCircle = TimerCircle(
    position: Vector2(size.x - 50, 90),
    duration: guessDuration,
  );
  add(timerCircle!);

  feedbackShown = false;
  state = GameState.guessing;
}


  @override
  void onTapDown(TapDownInfo info) {
    if (state != GameState.guessing || feedbackShown) return;

    for (var card in cards) {
      if (card.containsPoint(info.eventPosition.global)) {
        feedbackShown = true;
        card.flipToShow();

        final expectedIndex = targetOrder[currentTargetIndex];
        final isCorrect = card.index == expectedIndex;

        if (isCorrect) {
          correctCount++;
          _openRightAnswer();
        } else {
          wrongCount++;
          _openWrongAnswer();
        }
        break;
      }
    }
  }

  // ----------------- Overlay Openers -----------------

  void openSettings() => _showOverlay('SettingsOverlay');

  void _openRightAnswer() => _showOverlay('RightAnswerOverlay');
  void _openWrongAnswer() => _showOverlay('WrongAnswerOverlay');
  void _onTimesUp() {
    // Mark as a miss
    pauseEngine();
    wrongCount++;
    _showOverlay('TimesUpOverlay');
  }

  void _openFeedbackSummary() {
  pauseEngine();

 
    // fallback: still show overlay if no callback passed
    _showOverlay('FeedbackOverlay');
  
}

  // ----------------- Overlay Button Handlers (CALL FROM FLUTTER OVERLAYS) -----------------

  /// Call this from the overlay's "Next" button on Right/Wrong/TimesUp overlays.
  /// It advances to the next target and restarts per-target timer instantly.
  void onOverlayNext() {
    _hideOverlay();            // close current overlay + resume engine
    currentTargetIndex++;      // advance to next target
    showNextTarget();          // show next target immediately
  }

  /// Call this from the overlay's "Retry" button (Wrong/TimesUp or Summary).
  /// Replays the current round from the beginning.
  void onOverlayRetry() {
    _hideOverlay();
    playCurrentRoundAgain();
  }

  /// Call this from the summary overlay's "Next Round" button.
  void onOverlayNextRound() {
    _hideOverlay();
    startNextRound();
  }

  /// Call this from summary overlay's "Home" button if you have one.
  void onOverlayHome() {
    _hideOverlay();
    onBackToHome();
  }

  // ----------------- Round/Level Control -----------------

  void startNextRound() {
    final advanced = progressController.advanceRound();
    if (!advanced) {
      // no more rounds/levels → show game complete (if you have a dedicated overlay)
      overlays.add('gameComplete');
      return;
    }
    _reloadForNewRound();
  }

  void playCurrentRoundAgain() {
    // Reset the same round
    _reloadForNewRound(keepRoundIndex: true);
  }

  void _reloadForNewRound({bool keepRoundIndex = false}) async {
    // Clean up components that are per-round
    targetImage?..removeFromParent();
    timerCircle?..removeFromParent();
    progressBar?..removeFromParent();

    // Remove grid cards (but keep top bar/title)
    for (final c in cards) {
      c.removeFromParent();
    }
    cards.clear();

    // update level/round indexes if not replaying
    if (!keepRoundIndex) {
      currentLevel = progressController.currentLevel;
      currentRound = progressController.currentRound;
    }

    // re-load data/UI for the round
    await _loadCurrentGame();
  }

  // ----------------- Misc (optional dialog via context) -----------------

  void showSettingsPopup() {
    if (_context == null) return;
    showDialog(
      context: _context!,
      barrierDismissible: true,
      builder: (_) => SettingsPopup(game: this),
    );
  }
}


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