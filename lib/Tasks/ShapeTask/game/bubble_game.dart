import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/events.dart';
//import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flame/particles.dart';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/Screens/homepage.dart';
import 'package:focus_fun_app/screens/timer_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'bubble_component.dart';
import 'level_manager.dart';
import '../models/level_model.dart';

class BubbleGame extends FlameGame with TapCallbacks  {
  late LevelModel currentLevel;
  final VoidCallback onback;
  BubbleGame(this.onback);
  int score = 0;
  int timeLeft = 30;

  late TextComponent instructionText;
  late TextComponent scoreText;
  late TextComponent timerText;
  late Timer countdownTimer;
  
  late SpriteComponent background;
 
  @override
  Future<void> onLoad() async {
    // Set your background
     final double height = 60;

     final Vector2 barSize = Vector2( size.x, height);

     final textTitleSprite = await loadSprite('bubble_title.png');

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
            onback();
            // Handle navigation (or pause and pop screen externally)
       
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
     opensettings();
      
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
  
    await loadSprite('cheer_monkey.png');
    final bgSprite = await loadSprite('bubble_back.png'); // ✅ Use your light background image
    background = SpriteComponent(
      sprite: bgSprite,
      size: size,
      anchor: Anchor.topLeft,
    );
    add(background);

    await LevelManager.loadLevels();
    startLevel();
  }

  void startLevel() {
    score = 0;
    timeLeft = 30;
    countdownTimer = Timer(1, onTick: _tickTimer, repeat: true)..start();

    currentLevel = LevelManager.getRandomLevel();

    // 📝 Add instruction
    instructionText = TextComponent(
      text: currentLevel.instruction,
      position: Vector2(10, 60),
      priority: 10,
      textRenderer: TextPaint(
        style:  TextStyle(
          fontSize: 20,
          color: const Color.fromARGB(255, 183, 139, 58), // ✅ Kid-friendly color
          fontWeight: FontWeight.w900,
          fontFamily: GoogleFonts.comicNeue().fontFamily, // ✅ Use a playful font like 'ComicNeue'
        ),
      ),
    );

    // ✅ Score text
    scoreText = TextComponent(
      text: 'Score: $score',
      position: Vector2(20, 90),
      priority: 10,
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 22,
          color: Colors.indigo,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    // ✅ Timer text
    timerText = TextComponent(
       text: 'Time: $timeLeft',
      position: Vector2(size.x - 170, 20),
      priority: 10,
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 5,
          color: Colors.redAccent,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    addAll([instructionText, scoreText, timerText]);
    spawnBubbles();
  }
  void opensettings(){
    
    overlays.add('SettingsOverlay'); 
    pauseEngine();
  }
  void spawnBubbles() {
    final rand = Random();
    final used = <int>{};
    for (int i = 0; i < 8; i++) {
      int value;
      do {
        value = rand.nextInt(50);
      } while (used.contains(value));
      used.add(value);

      final bubble = BubbleComponent(
        number: value,
        isCorrect: currentLevel.checkAnswer(value),
        position: Vector2(
          4 + rand.nextDouble() * (size.x - 8 - 100), // ✅ Maintain 4–5px margin
          4 + rand.nextDouble() * (size.y - 8 - 150) + 100,
        ),
      );
      add(bubble);
    }
  }

  void _tickTimer() {
    timeLeft--;
    timerText.text = timeLeft.toString();
    if (timeLeft <= 0) {
      countdownTimer.stop();
      overlays.add('LevelUp');
      pauseEngine();
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    countdownTimer.update(dt);
  }

  void increaseScore() {
    score += 10;
    scoreText.text = 'Score: $score';
  }

  void nextLevel() {
    children.whereType<Component>().forEach((c) => c.removeFromParent());
    currentLevel = LevelManager.getRandomLevel();
    startLevel();
    resumeEngine();
  }

  void spawnCheeringMonkey(Vector2 position) {
  final monkey = SpriteComponent()
    ..sprite = Sprite(images.fromCache('cheer_monkey.png'))
    ..size = Vector2(50, 50)
    ..anchor = Anchor.center
    ..position = position;

  add(monkey);

  monkey.addAll([
    ScaleEffect.to(Vector2.all(1.5), EffectController(duration: 0.3)),
    OpacityEffect.to(0, EffectController(duration: 0.6), onComplete: () {
      monkey.removeFromParent();
    }),
  ]);
}



  void showConfettiAt(Vector2 position) {
  final particle = ParticleSystemComponent(
    position: position,
    particle: Particle.generate(
      count: 20,
      lifespan: 0.5,
      generator: (i) => AcceleratedParticle(
        acceleration: Vector2(0, 600),
        speed: (Vector2.random() - Vector2.random()) * 200,
        position: Vector2.zero(),
        child: CircleParticle(
          radius: 2,
          paint: Paint()
            ..color = Colors.primaries[i % Colors.primaries.length],
        ),
      ),
    ),
  );
  add(particle);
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