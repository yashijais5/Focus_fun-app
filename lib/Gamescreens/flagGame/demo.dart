/*import 'dart:convert';
import 'package:flame/camera.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flame/text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/buttion.dart';
import 'package:flutter_application_1/progressbar.dart';
import 'package:ordered_set/read_only_ordered_set.dart';


import 'flag_moduel.dart';
import 'color_piker.dart';
import 'segement.dart';

class FlagGame extends FlameGame with TapCallbacks, TapCallbacks {
  List<FlagData> allFlags = [];
  int currentFlagIndex = 0;
  late FlagData currentFlag;

  Color selectedColor = const Color(0xFFCCCCCC);
  List<SegmentComponent> segmentComponents = [];
  TextComponent? countryLabel;
  TextComponent? messageText;
  late ButtonComponent hintButton;

  late ProgressBar progressBar;
  bool gameOver = false;
  bool get isInteractive => !gameOver;
  
  num get flagH => size.y * 0.2;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Dynamic full screen (no fixed resolution)
    //camera.viewport = DefaultViewport();

    // Full-screen skin-colored background
    add(RectangleComponent(
      size: size,
      paint: Paint()..color = const Color(0xFFFFF0E0),
      priority: -1,
    ));

    await _loadFlagData();

    // Initialize progress bar, positioned later
    progressBar = ProgressBar(width: size.x * 0.6, height: 20, maxTime: 10)
      ..onTimeUp = onTimeUp;

    loadFlag(currentFlagIndex);
  }

  Future<void> _loadFlagData() async {
    final jsonString = await rootBundle.loadString('assets/flags.json');
    final jsonData = jsonDecode(jsonString) as List;
    allFlags = jsonData.map((e) => FlagData.fromJson(e)).toList();
  }

  void loadFlag(int index) {
    segmentComponents.clear();
    children.clear();

    // Add full background again
    add(RectangleComponent(
      size: size,
      paint: Paint()..color = const Color(0xFFFFF0E0),
      priority: -1,
    ));

    currentFlag = allFlags[index];
    gameOver = false;
    selectedColor = const Color(0xFFCCCCCC);
    messageText?.removeFromParent();

    final canvasW = size.x;
    final canvasH = size.y;

    // Add country name
    // Move country name higher (from y: 30 to y: 20)
if (countryLabel == null) {
  countryLabel = TextComponent(
    text: currentFlag.country,
    anchor: Anchor.topCenter,
    position: Vector2(canvasW / 2, 60),
    textRenderer: TextPaint(
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black,
        overflow: TextOverflow.ellipsis,
      ),
    ),
  );
  add(countryLabel!);
} else {
  countryLabel!
    ..text = currentFlag.country
    ..position = Vector2(canvasW / 2, 60); // reset position if needed
}
    // Add progress bar below country label
    progressBar.position = Vector2((canvasW - progressBar.width) / 2, 100);
    
    add(progressBar);

    // Layout spacing
  const double topReserved = 100; // country + progress bar + padding
  const double bottomReserved = 180; // color palette + hint + spacing
  final double flagHeight = size.y * 0.2;
  final double availableHeight = canvasH - topReserved - bottomReserved;
  final double flagY = topReserved + (availableHeight - flagHeight) / 2;

  // Center segments horizontally
  const double segmentWidth = 60;
  final totalFlagWidth = segmentWidth * currentFlag.segments.length;
  final double flagX = (canvasW - totalFlagWidth) / 2;

    for (int i = 0; i < currentFlag.segments.length; i++) {
      final seg = currentFlag.segments[i];
      final colorValue = currentFlag.colors[i].replaceAll('#', '0xFF');
      final correct = Color(int.parse(colorValue));

      final comp = SegmentComponent(
        segment: seg,
        correctColor: correct,
        initialColor: const Color(0xFFCCCCCC),
        logoPath: null,
        onColorFill: () => selectedColor,
        onTapCallback: checkFlagCompleted,
      )..position += Vector2(flagX, flagY);

      segmentComponents.add(comp);
      add(comp);
    }

    // Color pickers
      final paletteY = flagY + flagHeight + 30;
  const double pickerSize = 40;
  const double pickerGap = 20;
  final totalColors = currentFlag.colors.length;
  final double paletteWidth = totalColors * pickerSize + (totalColors - 1) * pickerGap;
  final double paletteStartX = (canvasW - paletteWidth) / 2;


    for (int i = 0; i < totalColors; i++) {
      final colorVal = currentFlag.colors[i].replaceAll('#', '0xFF');
      final col = Color(int.parse(colorVal));

      add(ColorPickerComponent(
        color: col,
          position: Vector2(paletteStartX + i * (pickerSize + pickerGap), paletteY),
        isSelected: i == 0,
        onSelect: (sel) => selectedColor = sel,
      ));
      if (i == 0) selectedColor = col;
    }



    hintButton = ButtonComponent(
      anchor: Anchor.topCenter,
    position: Vector2(canvasW / 2, paletteY + pickerSize + 60),
      onPressed: () {
        for (final seg in segmentComponents) {
          seg.showHintTemporarily();
        }
      },
      button: RectangleComponent(
        size: Vector2(160, 40),
        paint: Paint()..color = Colors.green,
      ),
      children: [
        TextComponent(
          text: 'Show Hint',
          anchor: Anchor.center,
          position: Vector2(80, 20),
          textRenderer: TextPaint(
            style: const TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
    add(hintButton);

    progressBar.start();
  }


  void checkFlagCompleted() {
    if (gameOver) return;

    if (segmentComponents.every((c) => c.isCorrect())) {
      gameOver = true;
      progressBar.stop();

      showMessage("You are right", Colors.green,
          position: Vector2(size.x / 2, progressBar.position.y + 90));

      Future.delayed(const Duration(seconds: 2), () {
        currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
        loadFlag(currentFlagIndex);
      });
    }
  }

  void onTimeUp() {
    if (gameOver) return;
    gameOver = true;
    progressBar.stop();

    add(FeedbackOverlay(
      size: size,
      spritePath: null,
      message: "Time's up!",
      onPlayAgain: () {
        loadFlag(currentFlagIndex);
      },
      onNEXT: () {
        currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
        loadFlag(currentFlagIndex);
      },
    ));
  }

  void showMessage(String text, Color color, {required Vector2 position}) {
    messageText?.removeFromParent();
    messageText = TextComponent(
      text: text,
      anchor: Anchor.center,
      position: position,
      textRenderer: TextPaint(
        style: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
    add(messageText!);
  }
}

extension on ReadOnlyOrderedSet<Component> {
  void clear() {}
}*/


