// import 'dart:convert';
// import 'dart:async';
// import 'dart:math' as math;
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flame/game.dart';
// import 'package:flame/game.dart' as flame_game;
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/all_complete_overlayes.dart';
// import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/complete_overlay.dart';
// import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/limit_over_overlay.dart';
// import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/lose_overlay.dart';
// import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/win_overlay.dart';
// import 'level_data.dart';
// import 'components/tappable_item.dart';
// import 'components/line_component.dart';
// import 'components/particle.dart';
// import 'widgets/nav_bar.dart';

// class MatchGame extends FlameGame with TapCallbacks, HasGameRef {
//   List<ItemData> leftItems = [];
//   List<ItemData> centerItems = [];
//   List<ItemData> rightItems = [];
//   List<ConnectionData> correctConnections = [];

//   final Map<int, TappableItem> itemComponents = {};
//   final Map<int, Vector2> itemPositions = {};
//   final List<(int, int)> userConnections = [];
//   final List<LineComponent> lineComponents = [];

//   int? selectedId;
//   int currentLevelIndex = 0;
//   late double remainingTime;
//   late double maxTime;
//   late int remainingMoves;
//   bool isTimerRunning = true;
//   late int totalLevels;
//   final Set<int> completedLevels = {};

//   bool isCelebrating = false;
//   double celebrationTime = 0.0;
//   static const double celebrationDuration = 2.0;
//   final List<Particle> celebrationParticles = [];

//   late double itemGap;
//   late double progressBarY;
//   late double circleSize;
//   late double circleGap;
//   static const int levelsPerSet = 5;
//   static const double navBarHeight = 70.0; // Navbar height in pixels
//   static const double verticalOffset =
//       20.0; // Added offset to shift elements down

//   @override
//   Future<void> onLoad() async {
//     itemGap = 40.0; // Pixel value for item gap
//     progressBarY = 180.0 + verticalOffset; // Shift progress bar down
//     circleSize = 32.0; // Pixel value for circle size
//     circleGap = 16.0; // Pixel value for circle gap

//     overlays.addEntry('win', (game, context) => WinOverlay(game: this));
//     overlays.addEntry('lose', (game, context) => LoseOverlay(game: this));
//     overlays.addEntry(
//       'complete',
//       (game, context) => CompleteOverlay(game: this),
//     );
//     overlays.addEntry(
//       'allComplete',
//       (game, context) => AllCompleteOverlay(game: this),
//     );
//     overlays.addEntry(
//       'limitOver',
//       (game, context) => LimitOverOverlay(game: this),
//     );
//     overlays.addEntry('navBar', (game, context) => NavBar(game: this));

//     overlays.add('navBar');

//     await loadLevel();
//     await _loadItems(leftItems, isLeft: true);
//     await _loadItems(centerItems, isLeft: false, isCenter: true);
//     await _loadItems(rightItems, isLeft: false, isCenter: false);
//     final background = await loadSprite('background.png');
//     final backgroundComponent = SpriteComponent(
//       sprite: background,
//       size: Vector2(
//         size.x,
//         size.y - navBarHeight + verticalOffset,
//       ), // Adjust size with offset
//       position: Vector2(
//         0,
//         navBarHeight - verticalOffset,
//       ), // Shift background down
//       priority: -1,
//     );
//     add(backgroundComponent);

//     final jsonString = await rootBundle.loadString('assets/levels.json');
//     final jsonData = json.decode(jsonString);
//     totalLevels = (jsonData['levels'] as List).length;
//   }

//   Future<void> loadLevel() async {
//     final jsonString = await rootBundle.loadString('assets/levels.json');
//     final jsonData = json.decode(jsonString);
//     final levels = jsonData['levels'] as List;
//     if (currentLevelIndex >= levels.length) {
//       overlays.add('allComplete');
//       return;
//     }

//     userConnections.clear();
//     lineComponents.clear();
//     celebrationParticles.clear();
//     removeAll(children.whereType<LineComponent>());
//     removeAll(children.whereType<TappableItem>());

//     final levelJson = levels[currentLevelIndex];
//     final levelData = LevelData.fromJson(levelJson);

//     leftItems = levelData.leftItems ?? [];
//     centerItems = levelData.centerItems ?? [];
//     rightItems = levelData.rightItems ?? [];
//     correctConnections = levelData.connections;
//     setTimer(levelData.timer);
//     remainingMoves = levelData.limit;
//   }

//   Future<void> loadNextLevel() async {
//     userConnections.clear();
//     lineComponents.clear();
//     celebrationParticles.clear();
//     removeAll(children.whereType<LineComponent>());
//     removeAll(children.whereType<TappableItem>());

//     await loadLevel();

//     await _loadItems(leftItems, isLeft: true);
//     await _loadItems(centerItems, isLeft: false, isCenter: true);
//     await _loadItems(rightItems, isLeft: false, isCenter: false);
//   }

//   void setTimer(int timerSeconds) {
//     maxTime = timerSeconds.toDouble();
//     remainingTime = maxTime;
//     isTimerRunning = true;
//   }

//   Future<void> _loadItems(
//     List<ItemData> items, {
//     required bool isLeft,
//     bool isCenter = false,
//   }) async {
//     final double itemSize = 80.0; // Pixel value for item size
//     final double xPos =
//         isLeft ? size.x * 0.25 : (isCenter ? size.x * 0.5 : size.x * 0.75);
//     final double startY = 300.0 + verticalOffset; // Shift items down
//     final int itemCount = items.length;

//     for (int i = 0; i < itemCount; i++) {
//       final item = items[i];
//       final sprite = await loadSprite(item.image);
//       final double yPos = startY + (i * (itemSize + itemGap));
//       final position = Vector2(xPos, yPos);

//       final component = TappableItem(
//         id: item.id,
//         onTap: _onItemTap,
//         sprite: sprite,
//         position: position,
//         size: Vector2.all(itemSize),
//         name: item.name ?? item.image.split('.').first,
//       );

//       add(component);
//       itemComponents[item.id] = component;
//       itemPositions[item.id] = component.center;
//     }
//   }

//   void _onItemTap(int id) {
//     if (remainingMoves <= 0) return;

//     final isLeft = _isLeftItem(id);
//     final isCenter = centerItems.any((item) => item.id == id);
//     final existingConnectionIndex = userConnections.indexWhere(
//       (pair) => pair.$1 == id || pair.$2 == id,
//     );

//     if (existingConnectionIndex != -1 && selectedId != null) {
//       _removeConnection(existingConnectionIndex);
//       userConnections.add((id, selectedId!));
//       remainingMoves--;
//       final isCorrect = correctConnections.any(
//         (conn) =>
//             (conn.from == id &&
//                 conn.to == selectedId! &&
//                 (conn.via == null ||
//                     conn.via == userConnections.lastOrNull?.$1 ||
//                     conn.via == userConnections.lastOrNull?.$2)) ||
//             (conn.from == selectedId! &&
//                 conn.to == id &&
//                 (conn.via == null ||
//                     conn.via == userConnections.lastOrNull?.$1 ||
//                     conn.via == userConnections.lastOrNull?.$2)),
//       );
//       final line = LineComponent(
//         startId: id,
//         endId: selectedId!,
//         isCorrect: isCorrect,
//         game: this,
//       );
//       lineComponents.add(line);
//       add(line);

//       _highlightItem(id, true);
//       _highlightItem(selectedId!, true);
//       final startComponent = itemComponents[id]!;
//       final endComponent = itemComponents[selectedId!]!;
//       startComponent.showName = false;
//       endComponent.showName = false;
//       selectedId = null;

//       if (userConnections.length == correctConnections.length ||
//           remainingMoves <= 0)
//         _showResult();
//       return;
//     }

//     if (existingConnectionIndex != -1) {
//       _removeConnection(existingConnectionIndex);
//     } else if (selectedId == null) {
//       selectedId = id;
//       _highlightItem(id, true);
//       final selectedComponent = itemComponents[id]!;
//       selectedComponent.showName = true;
//     } else {
//       final isOtherLeft = _isLeftItem(selectedId!);
//       final isOtherCenter = centerItems.any((item) => item.id == selectedId);

//       if ((isLeft && isOtherLeft) ||
//           (isCenter && isOtherCenter) ||
//           (!isLeft && !isCenter && !isOtherLeft && !isOtherCenter)) {
//         _highlightItem(selectedId!, false);
//         final prevComponent = itemComponents[selectedId!]!;
//         prevComponent.showName = false;
//         selectedId = null;
//         return;
//       }

//       if (centerItems.isNotEmpty) {
//         if (isCenter &&
//             userConnections.isNotEmpty &&
//             userConnections.last.$2 == selectedId!) {
//           userConnections.add((selectedId!, id));
//           remainingMoves--;
//           final isCorrect = correctConnections.any(
//             (conn) =>
//                 (conn.from == selectedId! &&
//                     conn.to == id &&
//                     (conn.via == null ||
//                         conn.via == userConnections.lastOrNull?.$1 ||
//                         conn.via == userConnections.lastOrNull?.$2)) ||
//                 (conn.from == id &&
//                     conn.to == selectedId! &&
//                     (conn.via == null ||
//                         conn.via == userConnections.lastOrNull?.$1 ||
//                         conn.via == userConnections.lastOrNull?.$2)),
//           );
//           final line = LineComponent(
//             startId: selectedId!,
//             endId: id,
//             isCorrect: isCorrect,
//             game: this,
//           );
//           lineComponents.add(line);
//           add(line);

//           _highlightItem(selectedId!, true);
//           _highlightItem(id, true);
//           final startComponent = itemComponents[selectedId!]!;
//           final endComponent = itemComponents[id]!;
//           startComponent.showName = false;
//           endComponent.showName = false;
//           selectedId = null;

//           if (userConnections.length == correctConnections.length ||
//               remainingMoves <= 0)
//             _showResult();
//           return;
//         } else if (!isCenter &&
//             !centerItems.any((item) => item.id == selectedId!) &&
//             userConnections.isEmpty) {
//           _highlightItem(selectedId!, false);
//           final prevComponent = itemComponents[selectedId!]!;
//           prevComponent.showName = false;
//           selectedId = null;
//           return;
//         }
//       }

//       final newPair = pairKey(selectedId!, id);
//       final exists = userConnections.any(
//         (pair) => pairKey(pair.$1, pair.$2) == newPair,
//       );

//       if (exists) {
//         final idx = userConnections.indexWhere(
//           (pair) => pairKey(pair.$1, pair.$2) == newPair,
//         );
//         _removeConnection(idx);
//         _highlightItem(selectedId!, false);
//         final prevComponent = itemComponents[selectedId!]!;
//         prevComponent.showName = false;
//         selectedId = null;
//         return;
//       }

//       final startComponent = itemComponents[selectedId!]!;
//       final endComponent = itemComponents[id]!;
//       startComponent.showName = true;
//       endComponent.showName = true;

//       userConnections.add((selectedId!, id));
//       remainingMoves--;
//       final isCorrect = correctConnections.any(
//         (conn) =>
//             (conn.from == selectedId! &&
//                 conn.to == id &&
//                 (conn.via == null ||
//                     conn.via == userConnections.lastOrNull?.$1 ||
//                     conn.via == userConnections.lastOrNull?.$2)) ||
//             (conn.from == id &&
//                 conn.to == selectedId! &&
//                 (conn.via == null ||
//                     conn.via == userConnections.lastOrNull?.$1 ||
//                     conn.via == userConnections.lastOrNull?.$2)),
//       );
//       final line = LineComponent(
//         startId: selectedId!,
//         endId: id,
//         isCorrect: isCorrect,
//         game: this,
//       );
//       lineComponents.add(line);
//       add(line);

//       _highlightItem(selectedId!, true);
//       _highlightItem(id, true);
//       startComponent.showName = false;
//       endComponent.showName = false;
//       selectedId = null;

//       if (userConnections.length == correctConnections.length ||
//           remainingMoves <= 0)
//         _showResult();
//     }
//   }

//   void _highlightItem(int id, bool highlight) {
//     final component = itemComponents[id];
//     if (component != null) {
//       component.borderPaint.color =
//           highlight ? const Color(0xFF00FF00) : Colors.transparent;
//     }
//   }

//   void _removeConnection(int index) {
//     final line = lineComponents[index];
//     final pair = userConnections[index];
//     remove(line);
//     lineComponents.removeAt(index);
//     userConnections.removeAt(index);

//     _highlightItem(pair.$1, false);
//     _highlightItem(pair.$2, false);
//   }

//   bool _isLeftItem(int id) {
//     return leftItems.any((item) => item.id == id);
//   }

//   bool checkWin() {
//     final correctPairs =
//         correctConnections.map((c) => pairKey(c.from, c.to)).toSet();
//     final userPairs = userConnections.map((c) => pairKey(c.$1, c.$2)).toSet();
//     return userPairs.length == correctPairs.length &&
//         userPairs.difference(correctPairs).isEmpty;
//   }

//   String pairKey(int a, int b) {
//     final sorted = [a, b]..sort();
//     return '${sorted[0]}-${sorted[1]}';
//   }

//   void _showResult() {
//   final isWin = checkWin();
//   if (isWin && remainingMoves > 0) {
//     completedLevels.add(currentLevelIndex);
//     isCelebrating = true;
//     celebrationTime = 0.0;
//     celebrationParticles.clear();
//     final random = math.Random();
//     final center = size / 2;
//     const int particleCount = 50;
//     for (int i = 0; i < particleCount; i++) {
//       final angle = random.nextDouble() * 2 * math.pi;
//       final speed = 50.0 + random.nextDouble() * 50.0;
//       final velocity = Vector2(
//         math.cos(angle) * speed,
//         math.sin(angle) * speed,
//       );
//       final color = Colors.primaries[random.nextInt(Colors.primaries.length)];
//       celebrationParticles.add(Particle(center, velocity, 1.0, color));
//     }
//     _startCelebration();

//     // Show the "next level" button overlay after celebration ends
//     overlays.add('nextLevel');
//   } else if (remainingMoves <= 0) {
//     isTimerRunning = false;
//     for (final line in lineComponents) line.isFinal = true;
//     overlays.add('limitOver');
//   } else {
//     for (final line in lineComponents) line.isFinal = true;
//     overlays.add('lose');
//   }
// }




//   void _startCelebration() {
//     // Celebration handled in update and render
//   }


//   @override
// void update(double dt) {
//   super.update(dt);

//   // Stop updating the timer if the game is complete (win or lose)
//   if (isTimerRunning && userConnections.length < correctConnections.length) {
//     remainingTime -= dt;
//     if (remainingTime <= 0) {
//       isTimerRunning = false;
//       overlays.add('lose');
//     }
//   }

//   // Ensure that the timer does not keep running after the game is over
//   if (!isTimerRunning) {
//     return; // Skip the timer update after the game is over.
//   }

//   if (isCelebrating) {
//     celebrationTime += dt;
//     for (var particle in celebrationParticles) {
//       particle.update(dt, 1.0 - (celebrationTime / celebrationDuration));
//     }

//     if (celebrationTime >= celebrationDuration) {
//       isCelebrating = false;
//       for (final line in lineComponents) line.isFinal = true;
//       celebrationParticles.clear();
//       overlays.add('win');
//       if (currentLevelIndex + 1 < totalLevels) {
//         currentLevelIndex++;
//       } else if (currentLevelIndex + 1 == totalLevels &&
//           completedLevels.length == totalLevels - 1) {
//         overlays.add('allComplete');
//       }
//     }
//   }
// }

 

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);

//     renderLevelIndicators(canvas);

//     const double progressWidthMax = 220.0;
//     final double progressWidth = (progressWidthMax * (remainingTime / maxTime))
//         .clamp(0, progressWidthMax);
//     final double centerX = (size.x - progressWidthMax) / 2;
//     final progressBackgroundPaint =
//         Paint()
//           ..color = Colors.grey.withOpacity(0.5)
//           ..style = PaintingStyle.fill;
//     canvas.drawRect(
//       Rect.fromLTWH(
//         centerX,
//         progressBarY,
//         progressWidthMax,
//         12.0,
//       ), // 12px height
//       progressBackgroundPaint,
//     );

//     Paint progressPaint;
//     if (remainingTime > maxTime * 0.5)
//       progressPaint = Paint()..color = Colors.green;
//     else if (remainingTime > maxTime * 0.2)
//       progressPaint = Paint()..color = Colors.yellow;
//     else
//       progressPaint = Paint()..color = Colors.red;
//     progressPaint..style = PaintingStyle.fill;
//     canvas.drawRect(
//       Rect.fromLTWH(centerX, progressBarY, progressWidth, 12.0), // 12px height
//       progressPaint,
//     );

//     // Move text below navbar with padding
//     final movesText = TextPainter(
//       text: TextSpan(
//         text: 'Moves: $remainingMoves',
//         style: TextStyle(color: Colors.white, fontSize: 24.0), // 24px font
//       ),
//       textDirection: TextDirection.ltr,
//     );
//     movesText.layout();
//     movesText.paint(
//       canvas,
//       Offset(10.0, navBarHeight + verticalOffset),
//     ); // Shift down with offset

//     for (final line in lineComponents) line.render(canvas);

//     if (isCelebrating) {
//       for (final particle in celebrationParticles) {
//         final paint =
//             Paint()
//               ..color = particle.color.withOpacity(
//                 particle.alpha.clamp(0.0, 1.0),
//               )
//               ..style = PaintingStyle.fill;
//         canvas.drawCircle(
//           particle.position.toOffset(),
//           5.6,
//           paint,
//         ); // 5.6px radius
//       }
//     }

//     for (final component in itemComponents.values) {
//       if (component.showName) {
//         final nameText = TextPainter(
//           text: TextSpan(
//             text: component.name,
//             style: TextStyle(color: Colors.white, fontSize: 16.0), // 16px font
//           ),
//           textDirection: TextDirection.ltr,
//         );
//         nameText.layout();
//         final textOffset = Offset(
//           component.position.x - nameText.width / 2,
//           component.position.y + component.size.y / 2 + 8.0, // 8px offset
//         );
//         canvas.drawRect(
//           Rect.fromLTWH(
//             textOffset.dx - 2.0,
//             textOffset.dy - 2.0,
//             nameText.width + 4.0,
//             nameText.height + 4.0,
//           ),
//           Paint()..color = Colors.black.withOpacity(0.7),
//         );
//         nameText.paint(canvas, textOffset);
//       }
//     }
//   }

//   void renderLevelIndicators(Canvas canvas) {
//     final double startX =
//         (size.x - ((circleSize + circleGap) * levelsPerSet - circleGap)) / 2 -
//         -15;
//     final double levelY =
//         progressBarY + -60.0 + verticalOffset; // Shift down with extra gap

//     final startLevel = (currentLevelIndex ~/ levelsPerSet) * levelsPerSet;
//     final endLevel = math.min(startLevel + levelsPerSet, totalLevels);

//     final linePaint =
//         Paint()
//           ..color = Colors.white.withOpacity(0.5)
//           ..style = PaintingStyle.stroke
//           ..strokeWidth = 5.6; // 5.6px stroke width
//     for (int i = startLevel; i < endLevel - 1; i++) {
//       final x1 =
//           startX + (i - startLevel) * (circleSize + circleGap) + circleSize / 2;
//       final x2 =
//           startX +
//           (i - startLevel + 1) * (circleSize + circleGap) +
//           circleSize / 2;
//       canvas.drawLine(Offset(x1, levelY), Offset(x2, levelY), linePaint);
//     }

//     for (int i = startLevel; i < endLevel; i++) {
//       final isCompleted = completedLevels.contains(i);
//       final paint =
//           Paint()
//             ..style = PaintingStyle.fill
//             ..color =
//                 isCompleted
//                     ? Colors.green
//                     : (i == currentLevelIndex ? Colors.green : Colors.white);
//       final borderPaint =
//           Paint()
//             ..color = Colors.green
//             ..style = PaintingStyle.stroke
//             ..strokeWidth = 4.0; // 4px stroke width
//       final center = Offset(
//         startX + (i - startLevel) * (circleSize + circleGap),
//         levelY,
//       );
//       canvas.drawCircle(
//         center,
//         circleSize / 2 + 4.0,
//         borderPaint,
//       ); // 4px border
//       canvas.drawCircle(center, circleSize / 2, paint);

//       if (!isCompleted || i == currentLevelIndex) {
//         final textPainter = TextPainter(
//           text: TextSpan(
//             text: (i + 1).toString(),
//             style: TextStyle(color: Colors.black, fontSize: 20.0), // 20px font
//           ),
//           textDirection: TextDirection.ltr,
//         );
//         textPainter.layout();
//         textPainter.paint(
//           canvas,
//           Offset(
//             startX +
//                 (i - startLevel) * (circleSize + circleGap) -
//                 textPainter.width / 2,
//             levelY - textPainter.height / 2,
//           ),
//         );
//       }
//       if (isCompleted) {
//         final checkmarkPainter = TextPainter(
//           text: const TextSpan(
//             text: '✓',
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 12.8,
//             ), // 12.8px font
//           ),
//           textDirection: TextDirection.ltr,
//         );
//         checkmarkPainter.layout();
//         checkmarkPainter.paint(
//           canvas,
//           Offset(
//             startX +
//                 (i - startLevel) * (circleSize + circleGap) -
//                 checkmarkPainter.width / 2,
//             levelY - checkmarkPainter.height / 2,
//           ),
//         );
//       }
//     }
//   }

//   @override
//   void onGameResize(Vector2 size) {
//     super.onGameResize(size);
//     itemGap = 40.0;
//     progressBarY = 180.0 + verticalOffset; // Adjust for gap
//     circleSize = 32.0;
//     circleGap = 16.0;

//     for (final line in lineComponents) {
//       line.updatePositions(
//         itemPositions[line.startId]!,
//         itemPositions[line.endId]!,
//       );
//     }
//   }
// }
import 'dart:convert';
import 'dart:async';
import 'dart:math' as math;
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/game.dart' as flame_game;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/all_complete_overlayes.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/complete_overlay.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/limit_over_overlay.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/lose_overlay.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/overlayes/win_overlay.dart';
import 'level_data.dart';
import 'components/tappable_item.dart';
import 'components/line_component.dart';
import 'components/particle.dart';
import 'widgets/nav_bar.dart';

class MatchGame extends FlameGame with TapCallbacks, HasGameRef {
  List<ItemData> leftItems = [];
  List<ItemData> centerItems = [];
  List<ItemData> rightItems = [];
  List<ConnectionData> correctConnections = [];

  final Map<int, TappableItem> itemComponents = {};
  final Map<int, Vector2> itemPositions = {};
  final List<(int, int)> userConnections = [];
  final List<LineComponent> lineComponents = [];

  int? selectedId;
  int currentLevelIndex = 0;
  late double remainingTime;
  late double maxTime;
  late int remainingMoves;
  bool isTimerRunning = true;
  late int totalLevels;
  final Set<int> completedLevels = {};

  bool isCelebrating = false;
  double celebrationTime = 0.0;
  static const double celebrationDuration = 2.0;
  final List<Particle> celebrationParticles = [];

  late double itemGap;
  late double progressBarY;
  late double circleSize;
  late double circleGap;
  static const int levelsPerSet = 5;
  static const double navBarHeight = 70.0; // Navbar height in pixels
  static const double verticalOffset =
      20.0; // Added offset to shift elements down

  @override
  Future<void> onLoad() async {
    itemGap = 40.0; // Pixel value for item gap
    progressBarY = 180.0 + verticalOffset; // Shift progress bar down
    circleSize = 32.0; // Pixel value for circle size
    circleGap = 16.0; // Pixel value for circle gap

    overlays.addEntry('win', (game, context) => WinOverlay(game: this));
    overlays.addEntry('lose', (game, context) => LoseOverlay(game: this));
    overlays.addEntry(
      'complete',
      (game, context) => CompleteOverlay(game: this),
    );
    overlays.addEntry(
      'allComplete',
      (game, context) => AllCompleteOverlay(game: this),
    );
    overlays.addEntry(
      'limitOver',
      (game, context) => LimitOverOverlay(game: this),
    );
    overlays.addEntry('navBar', (game, context) => NavBar(game: this));

    overlays.add('navBar');

    await loadLevel();
    await _loadItems(leftItems, isLeft: true);
    await _loadItems(centerItems, isLeft: false, isCenter: true);
    await _loadItems(rightItems, isLeft: false, isCenter: false);
    final background = await loadSprite('background.png');
    final backgroundComponent = SpriteComponent(
      sprite: background,
      size: Vector2(
        size.x,
        size.y - navBarHeight + verticalOffset,
      ), // Adjust size with offset
      position: Vector2(
        0,
        navBarHeight - verticalOffset,
      ), // Shift background down
      priority: -1,
    );
    add(backgroundComponent);

    final jsonString = await rootBundle.loadString('assets/levels.json');
    final jsonData = json.decode(jsonString);
    totalLevels = (jsonData['levels'] as List).length;
  }

  Future<void> loadLevel() async {
    final jsonString = await rootBundle.loadString('assets/levels.json');
    final jsonData = json.decode(jsonString);
    final levels = jsonData['levels'] as List;
    if (currentLevelIndex >= levels.length) {
      overlays.add('allComplete');
      return;
    }

    userConnections.clear();
    lineComponents.clear();
    celebrationParticles.clear();
    removeAll(children.whereType<LineComponent>());
    removeAll(children.whereType<TappableItem>());

    final levelJson = levels[currentLevelIndex];
    final levelData = LevelData.fromJson(levelJson);

    leftItems = levelData.leftItems ?? [];
    centerItems = levelData.centerItems ?? [];
    rightItems = levelData.rightItems ?? [];
    correctConnections = levelData.connections;
    setTimer(levelData.timer);
    remainingMoves = levelData.limit;
  }

  Future<void> loadNextLevel() async {
    userConnections.clear();
    lineComponents.clear();
    celebrationParticles.clear();
    removeAll(children.whereType<LineComponent>());
    removeAll(children.whereType<TappableItem>());

    await loadLevel();

    await _loadItems(leftItems, isLeft: true);
    await _loadItems(centerItems, isLeft: false, isCenter: true);
    await _loadItems(rightItems, isLeft: false, isCenter: false);
  }

  void setTimer(int timerSeconds) {
    maxTime = timerSeconds.toDouble();
    remainingTime = maxTime;
    isTimerRunning = true;
  }

  Future<void> _loadItems(
    List<ItemData> items, {
    required bool isLeft,
    bool isCenter = false,
  }) async {
    final double itemSize = 80.0; // Pixel value for item size
    final double xPos =
        isLeft ? size.x * 0.25 : (isCenter ? size.x * 0.5 : size.x * 0.75);
    final double startY = 300.0 + verticalOffset; // Shift items down
    final int itemCount = items.length;

    for (int i = 0; i < itemCount; i++) {
      final item = items[i];
      final sprite = await loadSprite(item.image);
      final double yPos = startY + (i * (itemSize + itemGap));
      final position = Vector2(xPos, yPos);

      final component = TappableItem(
        id: item.id,
        onTap: _onItemTap,
        sprite: sprite,
        position: position,
        size: Vector2.all(itemSize),
        name: item.name ?? item.image.split('.').first,
      );

      add(component);
      itemComponents[item.id] = component;
      itemPositions[item.id] = component.center;
    }
  }

  void _onItemTap(int id) {
    if (remainingMoves <= 0) return;

    final isLeft = _isLeftItem(id);
    final isCenter = centerItems.any((item) => item.id == id);
    final existingConnectionIndex = userConnections.indexWhere(
      (pair) => pair.$1 == id || pair.$2 == id,
    );

    if (existingConnectionIndex != -1 && selectedId != null) {
      _removeConnection(existingConnectionIndex);
      userConnections.add((id, selectedId!));
      remainingMoves--;
      final isCorrect = correctConnections.any(
        (conn) =>
            (conn.from == id &&
                conn.to == selectedId! &&
                (conn.via == null ||
                    conn.via == userConnections.lastOrNull?.$1 ||
                    conn.via == userConnections.lastOrNull?.$2)) ||
            (conn.from == selectedId! &&
                conn.to == id &&
                (conn.via == null ||
                    conn.via == userConnections.lastOrNull?.$1 ||
                    conn.via == userConnections.lastOrNull?.$2)),
      );
      final line = LineComponent(
        startId: id,
        endId: selectedId!,
        isCorrect: isCorrect,
        game: this,
      );
      lineComponents.add(line);
      add(line);

      _highlightItem(id, true);
      _highlightItem(selectedId!, true);
      final startComponent = itemComponents[id]!;
      final endComponent = itemComponents[selectedId!]!;
      startComponent.showName = false;
      endComponent.showName = false;
      selectedId = null;

      if (userConnections.length == correctConnections.length ||
          remainingMoves <= 0)
        _showResult();
      return;
    }

    if (existingConnectionIndex != -1) {
      _removeConnection(existingConnectionIndex);
    } else if (selectedId == null) {
      selectedId = id;
      _highlightItem(id, true);
      final selectedComponent = itemComponents[id]!;
      selectedComponent.showName = true;
    } else {
      final isOtherLeft = _isLeftItem(selectedId!);
      final isOtherCenter = centerItems.any((item) => item.id == selectedId);

      if ((isLeft && isOtherLeft) ||
          (isCenter && isOtherCenter) ||
          (!isLeft && !isCenter && !isOtherLeft && !isOtherCenter)) {
        _highlightItem(selectedId!, false);
        final prevComponent = itemComponents[selectedId!]!;
        prevComponent.showName = false;
        selectedId = null;
        return;
      }

      if (centerItems.isNotEmpty) {
        if (isCenter &&
            userConnections.isNotEmpty &&
            userConnections.last.$2 == selectedId!) {
          userConnections.add((selectedId!, id));
          remainingMoves--;
          final isCorrect = correctConnections.any(
            (conn) =>
                (conn.from == selectedId! &&
                    conn.to == id &&
                    (conn.via == null ||
                        conn.via == userConnections.lastOrNull?.$1 ||
                        conn.via == userConnections.lastOrNull?.$2)) ||
                (conn.from == id &&
                    conn.to == selectedId! &&
                    (conn.via == null ||
                        conn.via == userConnections.lastOrNull?.$1 ||
                        conn.via == userConnections.lastOrNull?.$2)),
          );
          final line = LineComponent(
            startId: selectedId!,
            endId: id,
            isCorrect: isCorrect,
            game: this,
          );
          lineComponents.add(line);
          add(line);

          _highlightItem(selectedId!, true);
          _highlightItem(id, true);
          final startComponent = itemComponents[selectedId!]!;
          final endComponent = itemComponents[id]!;
          startComponent.showName = false;
          endComponent.showName = false;
          selectedId = null;

          if (userConnections.length == correctConnections.length ||
              remainingMoves <= 0)
            _showResult();
          return;
        } else if (!isCenter &&
            !centerItems.any((item) => item.id == selectedId!) &&
            userConnections.isEmpty) {
          _highlightItem(selectedId!, false);
          final prevComponent = itemComponents[selectedId!]!;
          prevComponent.showName = false;
          selectedId = null;
          return;
        }
      }

      final newPair = pairKey(selectedId!, id);
      final exists = userConnections.any(
        (pair) => pairKey(pair.$1, pair.$2) == newPair,
      );

      if (exists) {
        final idx = userConnections.indexWhere(
          (pair) => pairKey(pair.$1, pair.$2) == newPair,
        );
        _removeConnection(idx);
        _highlightItem(selectedId!, false);
        final prevComponent = itemComponents[selectedId!]!;
        prevComponent.showName = false;
        selectedId = null;
        return;
      }

      final startComponent = itemComponents[selectedId!]!;
      final endComponent = itemComponents[id]!;
      startComponent.showName = true;
      endComponent.showName = true;

      userConnections.add((selectedId!, id));
      remainingMoves--;
      final isCorrect = correctConnections.any(
        (conn) =>
            (conn.from == selectedId! &&
                conn.to == id &&
                (conn.via == null ||
                    conn.via == userConnections.lastOrNull?.$1 ||
                    conn.via == userConnections.lastOrNull?.$2)) ||
            (conn.from == id &&
                conn.to == selectedId! &&
                (conn.via == null ||
                    conn.via == userConnections.lastOrNull?.$1 ||
                    conn.via == userConnections.lastOrNull?.$2)),
      );
      final line = LineComponent(
        startId: selectedId!,
        endId: id,
        isCorrect: isCorrect,
        game: this,
      );
      lineComponents.add(line);
      add(line);

      _highlightItem(selectedId!, true);
      _highlightItem(id, true);
      startComponent.showName = false;
      endComponent.showName = false;
      selectedId = null;

      if (userConnections.length == correctConnections.length ||
          remainingMoves <= 0)
        _showResult();
    }
  }

  void _highlightItem(int id, bool highlight) {
    final component = itemComponents[id];
    if (component != null) {
      component.borderPaint.color =
          highlight ? const Color(0xFF00FF00) : Colors.transparent;
    }
  }

  void _removeConnection(int index) {
    final line = lineComponents[index];
    final pair = userConnections[index];
    remove(line);
    lineComponents.removeAt(index);
    userConnections.removeAt(index);

    _highlightItem(pair.$1, false);
    _highlightItem(pair.$2, false);
  }

  bool _isLeftItem(int id) {
    return leftItems.any((item) => item.id == id);
  }

  bool checkWin() {
    final correctPairs =
        correctConnections.map((c) => pairKey(c.from, c.to)).toSet();
    final userPairs = userConnections.map((c) => pairKey(c.$1, c.$2)).toSet();
    return userPairs.length == correctPairs.length &&
        userPairs.difference(correctPairs).isEmpty;
  }

  String pairKey(int a, int b) {
    final sorted = [a, b]..sort();
    return '${sorted[0]}-${sorted[1]}';
  }

  void _showResult() {
  final isWin = checkWin();
  if (isWin && remainingMoves > 0) {
    completedLevels.add(currentLevelIndex);
    isCelebrating = true;
    celebrationTime = 0.0;
    celebrationParticles.clear();
    final random = math.Random();
    final center = size / 2;
    const int particleCount = 50;
    for (int i = 0; i < particleCount; i++) {
      final angle = random.nextDouble() * 2 * math.pi;
      final speed = 50.0 + random.nextDouble() * 50.0;
      final velocity = Vector2(
        math.cos(angle) * speed,
        math.sin(angle) * speed,
      );
      final color = Colors.primaries[random.nextInt(Colors.primaries.length)];
      celebrationParticles.add(Particle(center, velocity, 1.0, color));
    }
   

    
   
  } else if (remainingMoves <= 0) {
    isTimerRunning = false;
    for (final line in lineComponents) line.isFinal = true;
    overlays.add('limitOver');
  } else {
    for (final line in lineComponents) line.isFinal = true;
    overlays.add('lose');
  }
}




  


  @override
void update(double dt) {
  super.update(dt);

  // Stop updating the timer if the game is complete (win or lose)
  if (isTimerRunning && userConnections.length < correctConnections.length) {
    remainingTime -= dt;
    if (remainingTime <= 0) {
      isTimerRunning = false;
      overlays.add('lose');
    }
  }

  // Ensure that the timer does not keep running after the game is over
  if (!isTimerRunning) {
    return; // Skip the timer update after the game is over.
  }

  if (isCelebrating) {
    celebrationTime += dt;
    for (var particle in celebrationParticles) {
      particle.update(dt, 1.0 - (celebrationTime / celebrationDuration));
    }

    if (celebrationTime >= celebrationDuration) {
      isCelebrating = false;
      for (final line in lineComponents) line.isFinal = true;
      celebrationParticles.clear();
      overlays.add('win');
      if (currentLevelIndex + 1 < totalLevels) {
        currentLevelIndex++;
      } else if (currentLevelIndex + 1 == totalLevels &&
          completedLevels.length == totalLevels - 1) {
        overlays.add('allComplete');
      }
    }
  }
}

 

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    renderLevelIndicators(canvas);

    const double progressWidthMax = 220.0;
    final double progressWidth = (progressWidthMax * (remainingTime / maxTime))
        .clamp(0, progressWidthMax);
    final double centerX = (size.x - progressWidthMax) / 2;
    final progressBackgroundPaint =
        Paint()
          ..color = Colors.grey.withOpacity(0.5)
          ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(
        centerX,
        progressBarY,
        progressWidthMax,
        12.0,
      ), // 12px height
      progressBackgroundPaint,
    );

    Paint progressPaint;
    if (remainingTime > maxTime * 0.5)
      progressPaint = Paint()..color = Colors.green;
    else if (remainingTime > maxTime * 0.2)
      progressPaint = Paint()..color = Colors.yellow;
    else
      progressPaint = Paint()..color = Colors.red;
    progressPaint..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(centerX, progressBarY, progressWidth, 12.0), // 12px height
      progressPaint,
    );

    // Move text below navbar with padding
    final movesText = TextPainter(
      text: TextSpan(
        text: 'Moves: $remainingMoves',
        style: TextStyle(color: Colors.white, fontSize: 24.0), // 24px font
      ),
      textDirection: TextDirection.ltr,
    );
    movesText.layout();
    movesText.paint(
      canvas,
      Offset(10.0, navBarHeight + verticalOffset),
    ); // Shift down with offset

    for (final line in lineComponents) line.render(canvas);

    if (isCelebrating) {
      for (final particle in celebrationParticles) {
        final paint =
            Paint()
              ..color = particle.color.withOpacity(
                particle.alpha.clamp(0.0, 1.0),
              )
              ..style = PaintingStyle.fill;
        canvas.drawCircle(
          particle.position.toOffset(),
          5.6,
          paint,
        ); // 5.6px radius
      }
    }

    for (final component in itemComponents.values) {
      if (component.showName) {
        final nameText = TextPainter(
          text: TextSpan(
            text: component.name,
            style: TextStyle(color: Colors.white, fontSize: 16.0), // 16px font
          ),
          textDirection: TextDirection.ltr,
        );
        nameText.layout();
        final textOffset = Offset(
          component.position.x - nameText.width / 2,
          component.position.y + component.size.y / 2 + 8.0, // 8px offset
        );
        canvas.drawRect(
          Rect.fromLTWH(
            textOffset.dx - 2.0,
            textOffset.dy - 2.0,
            nameText.width + 4.0,
            nameText.height + 4.0,
          ),
          Paint()..color = Colors.black.withOpacity(0.7),
        );
        nameText.paint(canvas, textOffset);
      }
    }
  }

  void renderLevelIndicators(Canvas canvas) {
    final double startX =
        (size.x - ((circleSize + circleGap) * levelsPerSet - circleGap)) / 2 -
        -15;
    final double levelY =
        progressBarY + -60.0 + verticalOffset; // Shift down with extra gap

    final startLevel = (currentLevelIndex ~/ levelsPerSet) * levelsPerSet;
    final endLevel = math.min(startLevel + levelsPerSet, totalLevels);

    final linePaint =
        Paint()
          ..color = Colors.white.withOpacity(0.5)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5.6; // 5.6px stroke width
    for (int i = startLevel; i < endLevel - 1; i++) {
      final x1 =
          startX + (i - startLevel) * (circleSize + circleGap) + circleSize / 2;
      final x2 =
          startX +
          (i - startLevel + 1) * (circleSize + circleGap) +
          circleSize / 2;
      canvas.drawLine(Offset(x1, levelY), Offset(x2, levelY), linePaint);
    }

    for (int i = startLevel; i < endLevel; i++) {
      final isCompleted = completedLevels.contains(i);
      final paint =
          Paint()
            ..style = PaintingStyle.fill
            ..color =
                isCompleted
                    ? Colors.green
                    : (i == currentLevelIndex ? Colors.green : Colors.white);
      final borderPaint =
          Paint()
            ..color = Colors.green
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4.0; // 4px stroke width
      final center = Offset(
        startX + (i - startLevel) * (circleSize + circleGap),
        levelY,
      );
      canvas.drawCircle(
        center,
        circleSize / 2 + 4.0,
        borderPaint,
      ); // 4px border
      canvas.drawCircle(center, circleSize / 2, paint);

      if (!isCompleted || i == currentLevelIndex) {
        final textPainter = TextPainter(
          text: TextSpan(
            text: (i + 1).toString(),
            style: TextStyle(color: Colors.black, fontSize: 20.0), // 20px font
          ),
          textDirection: TextDirection.ltr,
        );
        textPainter.layout();
        textPainter.paint(
          canvas,
          Offset(
            startX +
                (i - startLevel) * (circleSize + circleGap) -
                textPainter.width / 2,
            levelY - textPainter.height / 2,
          ),
        );
      }
      if (isCompleted) {
        final checkmarkPainter = TextPainter(
          text: const TextSpan(
            text: '✓',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12.8,
            ), // 12.8px font
          ),
          textDirection: TextDirection.ltr,
        );
        checkmarkPainter.layout();
        checkmarkPainter.paint(
          canvas,
          Offset(
            startX +
                (i - startLevel) * (circleSize + circleGap) -
                checkmarkPainter.width / 2,
            levelY - checkmarkPainter.height / 2,
          ),
        );
      }
    }
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    itemGap = 40.0;
    progressBarY = 180.0 + verticalOffset; // Adjust for gap
    circleSize = 32.0;
    circleGap = 16.0;

    for (final line in lineComponents) {
      line.updatePositions(
        itemPositions[line.startId]!,
        itemPositions[line.endId]!,
      );
    }
  }
}