import 'dart:math';
//import 'dart:ui' as ui;
import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/events.dart';
//import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flame/particles.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'bubble_component.dart';
import 'level_manager.dart';
import '../models/level_model.dart';







class BubbleGame extends FlameGame with TapCallbacks {
  // --- config ---
  static const int _winScore = 20; // ✅ win at 20 points

  late LevelModel currentLevel;
  final VoidCallback onback;

  BubbleGame(this.onback);

  int score = 0;
  int timeLeft = 10;
  int lives = 3;

  late TextComponent hintLabel;
  late TextComponent scoreLabel;
  late TextComponent livesLabel;
  late TextComponent timerLabel;

  late Timer countdownTimer;
  late SpriteComponent background;

  @override
  Future<void> onLoad() async {
    final bgSprite = await loadSprite('bubble_back.png');
    background = SpriteComponent(
      sprite: bgSprite,
      size: size,
      anchor: Anchor.topLeft,
      priority: 0,
    );
    add(background);

    // Title centered top
    final title = await loadSprite('bubble_title.png');
    add(SpriteComponent(
      sprite: title,
      position: Vector2(size.x / 2, 10),
      size: Vector2(180, 60),
      anchor: Anchor.topCenter,
      priority: 2,
    ));

    // Back & Settings
    final backSprite = await loadSprite('arrow_back.png');
    final resetSprite = await loadSprite('setting.png');
    add(ButtonComponent(
      position: Vector2(14, 14),
      size: Vector2(36, 36),
      priority: 3,
      button: TappableSprite(
        sprite: backSprite,
        size: Vector2(36, 36),
        onPressed: () => onback(),
      ),
    ));
    add(ButtonComponent(
      position: Vector2(size.x - 14, 14),
      anchor: Anchor.topRight,
      size: Vector2(36, 36),
      priority: 3,
      button: TappableSprite(
        sprite: resetSprite,
        size: Vector2(36, 36),
        onPressed: () => opensettings(),
      ),
    ));

    // --- HUD ---
    final hudTop = 70.0;
    final hintSprite = await loadSprite('hint.png');
    add(ButtonComponent(
      position: Vector2(size.x / 2, hudTop + 40),
      size: Vector2(40, 40),
      anchor: Anchor.topCenter,
      priority: 30,
      button: TappableSprite(
        sprite: hintSprite,
        size: Vector2(40, 40),
        onPressed: () {
          pauseEngine();
          overlays.add('HintOverlay');
        },
      ),
    ));

    hintLabel = TextComponent(
      text: "Instruction: …",
      anchor: Anchor.topCenter,
      position: Vector2(size.x / 2, hudTop),
      priority: 20,
      textRenderer: TextPaint(
        style: GoogleFonts.fredoka(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.deepPurple.shade900,
          shadows: const [
            Shadow(
                offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)
          ],
        ),
      ),
    );
    add(hintLabel);

    // Score
    scoreLabel = TextComponent(
      text: "⭐ Score: 0",
      anchor: Anchor.topLeft,
      position: Vector2(16, hudTop + 40),
      priority: 20,
      textRenderer: TextPaint(
        style: GoogleFonts.chewy(
          fontSize: 16,
          color: Colors.orange.shade900,
          shadows: const [
            Shadow(
                offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)
          ],
        ),
      ),
    );
    add(scoreLabel);

    // Lives
    livesLabel = TextComponent(
      text: _hearts(3),
      anchor: Anchor.topLeft,
      position: Vector2(16, hudTop + 72),
      priority: 20,
      textRenderer: TextPaint(
        style: GoogleFonts.comicNeue(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: Colors.red.shade800,
          shadows: const [
            Shadow(
                offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)
          ],
        ),
      ),
    );
    add(livesLabel);

    // Timer
    timerLabel = TextComponent(
      text: "⏰ 10s",
      anchor: Anchor.topRight,
      position: Vector2(size.x - 16, hudTop + 40),
      priority: 20,
      textRenderer: TextPaint(
        style: GoogleFonts.fredoka(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: Colors.blue.shade900,
          shadows: const [
            Shadow(
                offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)
          ],
        ),
      ),
    );
    add(timerLabel);

    await LevelManager.loadLevels();
    startLevel();
  }

  void startLevel() {
    for (final b in children.query<BubbleComponent>()) {
      b.removeFromParent();
    }

    score = 0;
    timeLeft = 10;
    lives = 3;

    countdownTimer = Timer(1, onTick: _tickTimer, repeat: true)..start();
    currentLevel = LevelManager.getRandomLevel();

    // showInstructionPopup("Instruction: ${currentLevel.instruction}");
    scoreLabel.text = '⭐ Score: $score';
    livesLabel.text = _hearts(lives);
    timerLabel.text = '⏰ ${timeLeft}s';

    
     pauseEngine();

  // 📋 Show instruction popup before starting
  overlays.add('InstructionOverlay');
  }

void spawnBubbles() {
  const rows = 3;
  const cols = 3;
  const spacing = 100.0;
  final gridWidth = (cols - 1) * spacing;
  final gridHeight = (rows - 1) * spacing;

  final startX = (size.x - gridWidth) / 2;
  final startY = (size.y - gridHeight) / 2 + 50; // little offset below HUD

  if (currentLevel.type == "number") {
    // 🔢 Numbers logic
    final used = <int>{};
    for (int row = 0; row < rows; row++) {
      for (int col = 0; col < cols; col++) {
        int value;
        do {
          value = Random().nextInt(100);
        } while (used.contains(value));
        used.add(value);

        final isCorrect = currentLevel.checkAnswer(value);

        add(BubbleComponent(
          number: value,
          isCorrect: isCorrect,
          position: Vector2(
            startX + col * spacing,
            startY + row * spacing,
          ),
        ));
      }
    }
  } else if (currentLevel.type == "image" && currentLevel.images != null) {
    // 🖼️ Images logic
    final used = <String>{};
    final imgs = [...currentLevel.images!]; // copy list
    imgs.shuffle(); // shuffle once

    for (int row = 0; row < rows; row++) {
      for (int col = 0; col < cols; col++) {
        if (imgs.isEmpty) break; // no more images
        final imgPath = imgs.removeLast(); // unique image
        used.add(imgPath);

        final isCorrect = currentLevel.checkImage(imgPath);

        add(BubbleComponent(
          imagePath: imgPath, // BubbleComponent must support this
          isCorrect: isCorrect,
          position: Vector2(
            startX + col * spacing,
            startY + row * spacing,
          ),
        ));
      }
    }
  }
}





  /// ✅ Fixed Instruction Popup (fade in → wait → fade out → remove)
  

  void _tickTimer() {
    timeLeft--;
    timerLabel.text = '⏰ ${timeLeft}s';
    if (timeLeft <= 0) gameOver();
  }

  @override
  void update(double dt) {
    super.update(dt);
    countdownTimer.update(dt);
  }

  void correctAnswer(BubbleComponent bubble) {
    score += 10;
    scoreLabel.text = '⭐ Score: $score';
    timeLeft += 1;
    timerLabel.text = '⏰ ${timeLeft}s';

    // feedback anim
    scoreLabel.add(
      SequenceEffect([
        ScaleEffect.to(Vector2.all(1.2), EffectController(duration: 0.12)),
        ScaleEffect.to(Vector2.all(1.0), EffectController(duration: 0.12)),
      ]),
    );

    showConfettiAt(bubble.position);
    bubble.removeFromParent();

    if (score >= _winScore) {
      gameWin();
    }
    if (score == 10 && currentLevel.type == 'image') {
      gameWin();
    }
  }

  void wrongAnswer(BubbleComponent bubble) {
    lives = (lives - 1).clamp(0, 3);
    livesLabel.text = _hearts(lives);

    livesLabel.add(
      SequenceEffect([
        ScaleEffect.to(Vector2.all(0.85), EffectController(duration: 0.1)),
        ScaleEffect.to(Vector2.all(1.0), EffectController(duration: 0.15)),
      ]),
    );

    if (lives <= 0) gameOver();
  }

  void gameOver() {
    countdownTimer.stop();
    pauseEngine();
    overlays.add('GameOverOverlay');
  }

  void gameWin() {
    countdownTimer.stop();
    pauseEngine();
    overlays.add('WinOverlay');
  }

  void opensettings() {
    overlays.add('SettingsOverlay');
    pauseEngine();
  }

  void showConfettiAt(Vector2 position) {
    final particle = ParticleSystemComponent(
      position: position,
      priority: 20,
      particle: Particle.generate(
        count: 24,
        lifespan: 0.6,
        generator: (i) => AcceleratedParticle(
          acceleration: Vector2(0, 650),
          speed: (Vector2.random() - Vector2.random()) * 220,
          position: Vector2.zero(),
          child: CircleParticle(
            radius: 2.2,
            paint: Paint()
              ..color = Colors.primaries[i % Colors.primaries.length],
          ),
        ),
      ),
    );
    add(particle);
  }

  // --- helpers ---
  String _hearts(int n) => List.filled(n, '❤️').join();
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