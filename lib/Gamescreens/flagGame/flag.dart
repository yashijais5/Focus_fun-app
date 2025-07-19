/*import 'dart:convert';
import 'package:flame/camera.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:myapp/colour.dart';
import 'package:myapp/flag_module.dart';
import 'package:myapp/segement.dart';
import 'package:ordered_set/read_only_ordered_set.dart';

class FlagGame extends FlameGame with TapCallbacks {
  List<FlagData> allFlags = [];
  int currentFlagIndex = 0;
  late FlagData currentFlag;
  Color selectedColor = const Color(0xFFCCCCCC);
  List<SegmentComponent> segmentComponents = [];

  TextComponent? countryLabel;
  TextComponent? nextFlagButton;
  TextComponent? restartButton;
  
  

  @override
  Future<void> onLoad() async {
    camera.viewport = FixedResolutionViewport(resolution: Vector2(400, 700));
    await _loadFlagData();
    loadFlag(currentFlagIndex);
  }

  Future<void> _loadFlagData() async {
    final jsonString = await rootBundle.loadString('assets/flags.json');
    final jsonData = jsonDecode(jsonString);
    allFlags = (jsonData as List).map((e) => FlagData.fromJson(e)).toList();
  }

  void loadFlag(int index) {
    children.clear(); // Clear old components
    segmentComponents.clear();
    currentFlag = allFlags[index];

    final screenW = size.x;
    final screenH = size.y;

    // Background
    add(RectangleComponent(
      size: size,
      paint: Paint()..color = Colors.white,
      anchor: Anchor.topLeft,
    ));

    // Country Name
      // 1. Country name
    countryLabel = TextComponent(
      text: currentFlag.country,
      anchor: Anchor.topCenter,
      position: Vector2(screenW / 2, 30),
      textRenderer: TextPaint(
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
      ),
    );
    add(countryLabel!);

    // Flag Segments
    const flagWidth = 150.0;
    const flagHeight = 100.0;
    final flagX = (screenW - flagWidth) / 2;
    final flagY = 100.0;

    for (int i = 0; i < currentFlag.segments.length; i++) {
      final segment = currentFlag.segments[i];
      final correctColor = Color(int.parse(currentFlag.colors[i].replaceAll('#', '0xFF')));

      final segmentComponent = SegmentComponent(
        segment: segment,
        correctColor: correctColor,
        initialColor: const Color(0xFFCCCCCC),
        logoPath: segment.hasLogo ? currentFlag.logo : null,
        onColorFill: () => selectedColor,
        onTapCallback: checkFlagCompleted,
      );

      segmentComponent.position += Vector2(flagX, flagY);
      segmentComponents.add(segmentComponent);
      add(segmentComponent);
    }

    // Color Palette
    final paletteY = flagY + flagHeight + 40;
    final paletteX = (screenW - currentFlag.colors.length * 60) / 2;

for (int i = 0; i < currentFlag.colors.length; i++) {
  final color = Color(int.parse(currentFlag.colors[i].replaceAll('#', '0xFF')));
  add(ColorPickerComponent(
    color: color,
    position: Vector2(paletteX + i * 60, paletteY),
    isSelected: i == 0,
    onSelect: (selected) {
      selectedColor = selected;
    },
  ));
}

    // Buttons
    final buttonY = paletteY + 80;

    nextFlagButton = _buildButton("Next Flag", Colors.blue, Vector2(screenW / 2 - 80, buttonY), moveToNextFlag);
    restartButton = _buildButton("Restart Game", Colors.red, Vector2(screenW / 2 + 80, buttonY), restartGame);

    add(nextFlagButton!);
    add(restartButton!);
  }

  TextComponent _buildButton(String label, Color color, Vector2 position, VoidCallback onTap) {
    final button = TextComponent(
      text: label,
      anchor: Anchor.topCenter,
      position: position,
      textRenderer: TextPaint(style: TextStyle(fontSize: 16, color: color)),
    )..add(RectangleHitbox());

   // button.add(
     // TapCallbacks(
      //  onTapDown: (_) => onTap(),
     // ),
   // );

    return button;
  }

  void checkFlagCompleted() {
    bool allCorrect = segmentComponents.every((seg) => seg.isCorrect());
    if (allCorrect) {
      Future.delayed(const Duration(milliseconds: 600), () {
        moveToNextFlag();
      });
    }
  }

  void moveToNextFlag() {
    currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
    loadFlag(currentFlagIndex);
  }

  void restartGame() {
    currentFlagIndex = 0;
    loadFlag(currentFlagIndex);
  }
}

extension on ReadOnlyOrderedSet<Component> {
  void clear() {}
}*/
import 'dart:convert';
import 'package:flame/camera.dart';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:task_1/GameScreens/flagGmae/colour.dart';
import 'package:task_1/GameScreens/flagGmae/segement.dart';
//import 'package:myapp/segement.dart';
import 'package:ordered_set/read_only_ordered_set.dart';
import 'flag_module.dart';

class FlagGame extends FlameGame with TapCallbacks {
  List<FlagData> allFlags = [];
  int currentFlagIndex = 0;
  late FlagData currentFlag;
  Color selectedColor = const Color(0xFFCCCCCC);
  List<SegmentComponent> segmentComponents = [];

  @override
  Future<void> onLoad() async {
    camera.viewport = FixedResolutionViewport(resolution: Vector2(400, 700));
    await _loadFlagData();
    await Future.delayed(
      const Duration(milliseconds: 16),
    ); // Let the UI catch up
    loadFlag(currentFlagIndex);
  }

  Future<void> _loadFlagData() async {
    final jsonString = await rootBundle.loadString('assets/flags.json');
    final jsonData = jsonDecode(jsonString);
    allFlags = (jsonData as List).map((e) => FlagData.fromJson(e)).toList();
  }

  void loadFlag(int index) {
    children.clear();
    segmentComponents.clear();
    currentFlag = allFlags[index];

    final screenW = size.x;
    final flagX = (screenW - 150) / 2;
    const flagY = 100.0;

    add(RectangleComponent(size: size, paint: Paint()..color = Colors.brown));

    final label = TextComponent(
      text: currentFlag.country,
      anchor: Anchor.topCenter,
      position: Vector2(screenW / 2, 30),
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );

    add(label);
    // Flag Segments

    for (int i = 0; i < currentFlag.segments.length; i++) {
      final segment = currentFlag.segments[i];
      final correctColor = Color(
        int.parse(currentFlag.colors[i].replaceAll('#', '0xFF')),
      );

      final component = SegmentComponent(
        segment: segment,
        correctColor: correctColor,
        initialColor: const Color(0xFFCCCCCC),
        onColorFill: () => selectedColor,
        onTapCallback: checkFlagCompleted,
        logoPath: segment.hasLogo ? currentFlag.logo : null,
      );

      component.position += Vector2(flagX, flagY);
      segmentComponents.add(component);
      add(component);
    }

    final paletteY = flagY + 150;
    final paletteX = (screenW - currentFlag.colors.length * 60) / 2;

    for (int i = 0; i < currentFlag.colors.length; i++) {
      final color = Color(
        int.parse(currentFlag.colors[i].replaceAll('#', '0xFF')),
      );
      add(
        ColorPickerComponent(
          color: color,
          position: Vector2(paletteX + i * 60, paletteY),
          isSelected: i == 0,
          onSelect: (selected) => selectedColor = selected,
        ),
      );
    }

    final buttonY = paletteY + 80;

    addAll([
      _buildButton(
        "Next",
        Colors.blue,
        Vector2(screenW / 2 - 80, buttonY),
        moveToNextFlag,
      ),
      _buildButton(
        "Restart",
        Colors.red,
        Vector2(screenW / 2 + 80, buttonY),
        restartGame,
      ),
    ]);
  }

  TextComponent _buildButton(
    String text,
    Color color,
    Vector2 position,
    VoidCallback onTap,
  ) {
    final button = TextComponent(
      text: text,
      anchor: Anchor.topCenter,
      position: position,
      textRenderer: TextPaint(style: TextStyle(fontSize: 16, color: color)),
    )..add(RectangleHitbox());

    //..add(
    // TapCallbacks(
    //  onTapDown: (_) => onTap(),
    //),
    // );
    // button.add(TapCallbacks(onTapDown: (_) => onTap()));
    return button;
  }

  void checkFlagCompleted() {
    final allCorrect = segmentComponents.every((seg) => seg.isCorrect());

    if (allCorrect) {
      // 1. Show success message in the center
      final message = TextComponent(
        text: 'You are right!',
        anchor: Anchor.center,
        position: size / 2,
        priority: 10,
        textRenderer: TextPaint(
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
      );

      add(message);

      // 2. Wait for 3 seconds, then remove message and go to next flag
      Future.delayed(const Duration(seconds: 3), () {
        message.removeFromParent();
        moveToNextFlag();
      });
    }
  }

  // if (allCorrect) {
  // Future.delayed(const Duration(milliseconds: 500), moveToNextFlag);
  // }

  void moveToNextFlag() {
    currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
    loadFlag(currentFlagIndex);
  }

  void restartGame() {
    currentFlagIndex = 0;
    loadFlag(currentFlagIndex);
  }
}

extension on ReadOnlyOrderedSet<Component> {
  void clear() {}
}
