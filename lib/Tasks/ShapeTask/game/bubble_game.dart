import 'dart:math';
import 'dart:ui' as ui;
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
  late TextComponent instructionLabel;
  late Timer countdownTimer;
  late SpriteComponent background;
   late PositionComponent instructionContainer;

  @override
  Future<void> onLoad() async {
add(RectangleComponent(
    size: size,
    paint: Paint()
      ..shader = ui.Gradient.linear(
        Offset.zero,
        Offset(0, size.y),
        [Colors.lightBlue.shade300, Colors.blue.shade100],
      ),
    priority: 0,
  ));

  // --- Sun ---
  final sunRadius = 40.0;
  final sunPosition = Vector2(size.x - sunRadius - 20, sunRadius + 20); // margin from top-right
  final sun = CircleComponent(
    radius: sunRadius,
    position: sunPosition,
    paint: Paint()..color = Colors.yellowAccent,
    priority: 1,
  );
  add(sun);

  // --- Sun Rays ---
  final rayCount = 12;
  final rayLength = 30.0;
  final rayWidth = 8.0;
  for (int i = 0; i < rayCount; i++) {
    final ray = RectangleComponent(
      size: Vector2(rayWidth, rayLength),
      position: sunPosition,
      anchor: Anchor.center,
      paint: Paint()..color = Colors.orangeAccent,
      priority: 0,
    )..angle = i * (2 * pi / rayCount);

    ray.add(RotateEffect.by(
      2 * pi,
      EffectController(duration: 20, infinite: true, curve: Curves.linear),
    ));
    add(ray);
  }

  // --- Clouds ---
  final cloudYPositions = [60.0, 100.0, 140.0]; // different heights
  for (int i = 0; i < 3; i++) {
    final cloud = SpriteComponent(
      sprite: await loadSprite('cloud.webp'),
      size: Vector2(120, 70),
      position: Vector2(50.0 + 200.0 * i, cloudYPositions[i]),
      priority: 1,
    );
    cloud.add(MoveEffect.by(
      Vector2(size.x + 200, 0),
      EffectController(duration: 40, infinite: true),
    ));
    add(cloud);
  }

  // --- Birds ---
  Future<void> spawnBird() async {
    final yPos = 150 + Random().nextDouble() * 100;

    final bird = SpriteComponent(
      sprite: await loadSprite('bird1.png'),
      size: Vector2(50, 40),
      position: Vector2(-60, yPos),
      priority: 2,
    );

    bird.add(MoveEffect.to(
      Vector2(size.x + 60, yPos),
      EffectController(duration: 15),
      onComplete: () => bird.removeFromParent(),
    ));

    add(bird);

    // Spawn next bird randomly
    Future.delayed(Duration(seconds: 5 + Random().nextInt(10)), spawnBird);
  }
  spawnBird();

  // --- Back & Settings Buttons ---
  final containerWidth = size.x * 0.82;
final containerHeight = 76.0;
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
  final hudTop = 50.0; // move slightly down
  final hudSpacing = 40.0;

  // Hint Button
  final hintSprite = await loadSprite('hint.png');
  add(ButtonComponent(
    position: Vector2(size.x / 2, hudTop),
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
  
  // Score Label
  scoreLabel = TextComponent(
    text: "⭐ Score: 0",
    anchor: Anchor.topLeft,
    position: Vector2(16, hudTop),
    priority: 20,
    textRenderer: TextPaint(
      style: GoogleFonts.chewy(
        fontSize: 16,
        color: Colors.orange.shade900,
        shadows: const [Shadow(offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)],
      ),
    ),
  );
  add(scoreLabel);

  // Lives Label
  livesLabel = TextComponent(
    text: _hearts(3),
    anchor: Anchor.topLeft,
    position: Vector2(16, hudTop + hudSpacing),
    priority: 20,
    textRenderer: TextPaint(
      style: GoogleFonts.comicNeue(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: Colors.red.shade800,
        shadows: const [Shadow(offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)],
      ),
    ),
  );
  add(livesLabel);

  // Timer Label
  timerLabel = TextComponent(
    text: "⏰ 10s",
    anchor: Anchor.topRight,
    position: Vector2(size.x - 16, hudTop+30),
    priority: 20,
    textRenderer: TextPaint(
      style: GoogleFonts.fredoka(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: Colors.blue.shade900,
        shadows: const [Shadow(offset: Offset(1, 1), blurRadius: 2, color: Colors.black26)],
      ),
    ),
  );
  add(timerLabel);

  instructionContainer = PositionComponent(
  position: Vector2(size.x / 2, 110), // below hint button
  anchor: Anchor.topCenter,
  size: Vector2(containerWidth, containerHeight),
  priority: 24,
);
final bubbleBg = RoundedRectComponent(
  size: instructionContainer.size.clone(),
  position: Vector2.zero(),
  anchor: Anchor.topLeft,
  borderRadius: 36.0,
  paint: Paint()
    ..shader = ui.Gradient.linear(
      const Offset(0, 0),
      Offset(containerWidth, containerHeight),
      [
        Colors.lightBlueAccent.withOpacity(0.9),
        Colors.pinkAccent.withOpacity(0.9),
        Colors.purpleAccent.withOpacity(0.9),
      ],
       [0.0, 0.5, 1.0],
    ),
  priority: 24,
);

// ✨ White glowing border around bubble
final bubbleBorder = RoundedRectComponent(
  size: instructionContainer.size.clone(),
  position: Vector2.zero(),
  anchor: Anchor.topLeft,
  borderRadius: 36.0,
  paint: Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 4
    ..color = Colors.white,
  priority: 25,
);

// 📝 Instruction text
instructionLabel = TextComponent(
  text: "",
  anchor: Anchor.center,
  position: instructionContainer.size / 2,
  priority: 26,
  textRenderer: TextPaint(
    style: GoogleFonts.chewy(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.yellowAccent.shade700, // bright text
      shadows: const [
        Shadow(offset: Offset(2, 2), blurRadius: 4, color: Colors.black54),
      ],
    ),
  ),
);

// 🌟 Fun decorations
final sparkle1 = CircleComponent(
  radius: 6,
  position: Vector2(20, 20),
  paint: Paint()..color = Colors.yellowAccent,
  priority: 27,
);

final sparkle2 = CircleComponent(
  radius: 4,
  position: Vector2(containerWidth - 30, containerHeight - 20),
  paint: Paint()..color = Colors.greenAccent,
  priority: 27,
);

// ✅ Build and add
instructionContainer.add(bubbleBg);
instructionContainer.add(bubbleBorder);
instructionContainer.add(instructionLabel);
instructionContainer.add(sparkle1);
instructionContainer.add(sparkle2);

add(instructionContainer);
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
    instructionLabel.text = "📖 ${currentLevel.instruction}";
    instructionLabel.add(
  SequenceEffect([
    ScaleEffect.to(Vector2.all(1.3), EffectController(duration: 0.25, curve: Curves.easeOutBack)),
    ScaleEffect.to(Vector2.all(1.0), EffectController(duration: 0.2, curve: Curves.easeIn)),
  ]),
);
    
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
// put this above your game class (or in a utilities file)
class RoundedRectComponent extends PositionComponent {
  final double borderRadius;
  final Paint paintStyle;

  RoundedRectComponent({
    required Vector2 size,
    required Vector2 position,
    Anchor anchor = Anchor.topLeft,
    this.borderRadius = 16.0,
    required Paint paint, // accept Paint instead of Color
    int priority = 0,
  })  : paintStyle = paint,
        super(size: size, position: position, anchor: anchor, priority: priority);

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final rect = Offset.zero & size.toSize();
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(borderRadius));
    canvas.drawRRect(rrect, paintStyle);
  }
}
