// import 'dart:convert';
// import 'dart:async';
// import 'dart:math' as math;
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flame/game.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:focus_fun_app/screens/homepage.dart';

// class MatchGame extends FlameGame with TapCallbacks, HasGameRef {
//   List<ItemData> leftItems = [];
//   List<ItemData> centerItems = []; // Added for 3-column levels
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
//   late int remainingMoves; // Track remaining moves
//   bool isTimerRunning = true;
//   late int totalLevels;
//   final Set<int> completedLevels = {}; // Track completed levels

//   bool isCelebrating = false; // Flag to track celebration state
//   double celebrationTime = 0.0; // Track celebration duration
//   static const double celebrationDuration = 3.0; // 3 seconds
//   final List<Particle> celebrationParticles = []; // List of particles

//   late double itemGap; // Dynamic gap
//   late double progressBarY; // Dynamic Y position
//   late double circleSize; // Dynamic circle size
//   late double circleGap; // Dynamic gap
//   static const int levelsPerSet = 5; // Show 5 levels at a time

//   @override
//   Future<void> onLoad() async {
//     itemGap = size.y * 0.05; // 5% of screen height
//     progressBarY = size.y * 0.2; // 20% from top
//     circleSize = size.y * 0.04; // 4% of screen height
//     circleGap = size.y * 0.02; // Increased gap for more space between circles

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

//     await loadLevel();
//     await _loadItems(leftItems, isLeft: true);
//     await _loadItems(centerItems, isLeft: false, isCenter: true);
//     await _loadItems(rightItems, isLeft: false, isCenter: false);
//     final background = await loadSprite('background.png');
//     final backgroundComponent = SpriteComponent(
//       sprite: background,
//       size: size,
//       position: Vector2.zero(),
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
//     final double itemSize = size.y * 0.1; // 10% of screen height
//     final double xPos =
//         isLeft ? size.x * 0.25 : (isCenter ? size.x * 0.5 : size.x * 0.75);
//     final double startY = size.y * 0.4;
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
//     print(
//       '📦 Loading ${items.length} items on ${isLeft
//           ? "left"
//           : isCenter
//           ? "center"
//           : "right"} side',
//     );
//   }

//   void _onItemTap(int id) {
//     if (remainingMoves <= 0) return;

//     final isLeft = _isLeftItem(id);
//     final isCenter = centerItems.any((item) => item.id == id);
//     final existingConnectionIndex = userConnections.indexWhere(
//       (pair) => pair.$1 == id || pair.$2 == id,
//     );

//     if (existingConnectionIndex != -1 && selectedId != null) {
//       print(
//         'Button tapped: Replace connection - Remove $id and connect with ${selectedId}',
//       );
//       final pair = userConnections[existingConnectionIndex];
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
//       print('Button tapped: Connection remove - Item $id');
//       _removeConnection(existingConnectionIndex);
//     } else if (selectedId == null) {
//       print('Button tapped: Item selected - Item $id');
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
//         print('Button tapped: Item chhod diya - Item $id (same side)');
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
//           print('Button tapped: Chaining through center - Item $id');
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
//           print('Button tapped: Must start with center or left - Item $id');
//           _highlightItem(selectedId!, false);
//           final prevComponent = itemComponents[selectedId!]!;
//           prevComponent.showName = false;
//           selectedId = null;
//           return;
//         }
//       }

//       final newPair = _pairKey(selectedId!, id);
//       final exists = userConnections.any(
//         (pair) => _pairKey(pair.$1, pair.$2) == newPair,
//       );

//       if (exists) {
//         final idx = userConnections.indexWhere(
//           (pair) => _pairKey(pair.$1, pair.$2) == newPair,
//         );
//         print(
//           'Button tapped: remove old connection - Item $id with ${selectedId}',
//         );
//         _removeConnection(idx);
//         _highlightItem(selectedId!, false);
//         final prevComponent = itemComponents[selectedId!]!;
//         prevComponent.showName = false;
//         selectedId = null;
//         return;
//       }

//       print('Button tapped: Item connect - Item $id with ${selectedId}');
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
//     print('Connection hata di: ${pair.$1} aur ${pair.$2} ke beech');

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
//         correctConnections.map((c) => _pairKey(c.from, c.to)).toSet();
//     final userPairs = userConnections.map((c) => _pairKey(c.$1, c.$2)).toSet();
//     return userPairs.length == correctPairs.length &&
//         userPairs.difference(correctPairs).isEmpty;
//   }

//   String _pairKey(int a, int b) {
//     final sorted = [a, b]..sort();
//     return '${sorted[0]}-${sorted[1]}';
//   }

//   void _showResult() {
//     final isWin = checkWin();
//     if (isWin && remainingMoves > 0) {
//       completedLevels.add(currentLevelIndex);
//       isCelebrating = true;
//       celebrationTime = 0.0;
//       celebrationParticles.clear();
//       final random = math.Random();
//       final center = size / 2;
//       const int particleCount = 50;
//       for (int i = 0; i < particleCount; i++) {
//         final angle = random.nextDouble() * 2 * math.pi;
//         final speed = 50.0 + random.nextDouble() * 50.0;
//         final velocity = Vector2(
//           math.cos(angle) * speed,
//           math.sin(angle) * speed,
//         );
//         final color = Colors.primaries[random.nextInt(Colors.primaries.length)];
//         celebrationParticles.add(Particle(center, velocity, 1.0, color));
//       }
//       _startCelebration();
//     } else if (remainingMoves <= 0) {
//       isTimerRunning = false;
//       for (final line in lineComponents) line.isFinal = true;
//       overlays.add('limitOver');
//     } else {
//       for (final line in lineComponents) line.isFinal = true;
//       overlays.add('lose');
//     }
//   }

//   void _startCelebration() {
//     // Celebration handled in update and render
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);
//     if (isTimerRunning && userConnections.length < correctConnections.length) {
//       remainingTime -= dt;
//       if (remainingTime <= 0) {
//         isTimerRunning = false;
//         overlays.add('lose');
//       }
//     }

//     if (isCelebrating) {
//       celebrationTime += dt;
//       for (var particle in celebrationParticles) {
//         particle.update(dt, 1.0 - (celebrationTime / celebrationDuration));
//       }

//       if (celebrationTime >= celebrationDuration) {
//         isCelebrating = false;
//         for (final line in lineComponents) line.isFinal = true;
//         celebrationParticles.clear();
//         overlays.add('win');
//         // Load next level on the same page
//         if (currentLevelIndex + 1 < totalLevels) {
//           currentLevelIndex++;
//           loadNextLevel();
//         } else if (currentLevelIndex + 1 == totalLevels &&
//             completedLevels.length == totalLevels - 1) {
//           overlays.add('allComplete');
//         }
//       }
//     }
//   }

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);

//     renderLevelIndicators(canvas);

//     const double progressWidthMax = 200.0;
//     final double progressWidth = (progressWidthMax * (remainingTime / maxTime))
//         .clamp(0, progressWidthMax);
//     final double centerX = (size.x - progressWidthMax) / 2;
//     final progressBackgroundPaint =
//         Paint()
//           ..color = Colors.grey.withOpacity(0.5)
//           ..style = PaintingStyle.fill;
//     canvas.drawRect(
//       Rect.fromLTWH(centerX, progressBarY, progressWidthMax, size.y * 0.015),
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
//       Rect.fromLTWH(centerX, progressBarY, progressWidth, size.y * 0.015),
//       progressPaint,
//     );

//     final movesText = TextPainter(
//       text: TextSpan(
//         text: 'Moves: $remainingMoves',
//         style: TextStyle(color: Colors.white, fontSize: size.y * 0.03),
//       ),
//       textDirection: TextDirection.ltr,
//     );
//     movesText.layout();
//     movesText.paint(canvas, Offset(10, 10));

//     for (final line in lineComponents) line.render(canvas);

//     if (isCelebrating) {
//       for (final particle in celebrationParticles) {
//         final paint =
//             Paint()
//               ..color = particle.color.withOpacity(
//                 particle.alpha.clamp(0.0, 1.0),
//               )
//               ..style = PaintingStyle.fill;
//         canvas.drawCircle(particle.position.toOffset(), size.y * 0.007, paint);
//       }
//     }

//     for (final component in itemComponents.values) {
//       if (component.showName) {
//         final nameText = TextPainter(
//           text: TextSpan(
//             text: component.name,
//             style: TextStyle(color: Colors.white, fontSize: size.y * 0.02),
//           ),
//           textDirection: TextDirection.ltr,
//         );
//         nameText.layout();
//         final textOffset = Offset(
//           component.position.x - nameText.width / 2,
//           component.position.y + component.size.y / 2 + size.y * 0.01,
//         );
//         canvas.drawRect(
//           Rect.fromLTWH(
//             textOffset.dx - 2,
//             textOffset.dy - 2,
//             nameText.width + 4,
//             nameText.height + 4,
//           ),
//           Paint()..color = Colors.black.withOpacity(0.7),
//         );
//         nameText.paint(canvas, textOffset);
//       }
//     }
//   }

//   void renderLevelIndicators(Canvas canvas) {
//     final double startX =
//         (size.x - ((circleSize + circleGap) * levelsPerSet - circleGap)) / 2;
//     final double levelY = progressBarY - circleSize - size.y * 0.02;

//     final startLevel = (currentLevelIndex ~/ levelsPerSet) * levelsPerSet;
//     final endLevel = math.min(startLevel + levelsPerSet, totalLevels);

//     // Draw connecting line first
//     final linePaint =
//         Paint()
//           ..color = Colors.white.withOpacity(0.5) // Transparent white line
//           ..style = PaintingStyle.stroke
//           ..strokeWidth = size.y * 0.007; // Bold line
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
//             ..strokeWidth = size.y * 0.005;
//       final center = Offset(
//         startX + (i - startLevel) * (circleSize + circleGap),
//         levelY,
//       );
//       canvas.drawCircle(center, circleSize / 2 + size.y * 0.005, borderPaint);
//       canvas.drawCircle(center, circleSize / 2, paint);

//       if (!isCompleted || i == currentLevelIndex) {
//         final textPainter = TextPainter(
//           text: TextSpan(
//             text: (i + 1).toString(),
//             style: TextStyle(color: Colors.black, fontSize: size.y * 0.025),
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
//             style: TextStyle(color: Colors.white, fontSize: 16),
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
//     itemGap = size.y * 0.05;
//     progressBarY = size.y * 0.2;
//     circleSize = size.y * 0.04;
//     circleGap = size.y * 0.02;

//     for (final line in lineComponents) {
//       line.updatePositions(
//         itemPositions[line.startId]!,
//         itemPositions[line.endId]!,
//       );
//     }
//   }
// }

// // Custom Particle class for firework effect
// class Particle {
//   Vector2 position;
//   final Vector2 velocity;
//   double alpha;
//   final Color color;

//   Particle(this.position, this.velocity, this.alpha, this.color);

//   void update(double dt, double newAlpha) {
//     position += velocity * dt;
//     this.alpha = newAlpha.clamp(0.0, 1.0);
//   }
// }

// class LevelData {
//   final int timer;
//   final int limit;
//   final List<ItemData>? leftItems;
//   final List<ItemData>? centerItems;
//   final List<ItemData>? rightItems;
//   final List<ConnectionData> connections;

//   LevelData({
//     required this.timer,
//     required this.limit,
//     this.leftItems,
//     this.centerItems,
//     this.rightItems,
//     required this.connections,
//   });

//   factory LevelData.fromJson(Map<String, dynamic> json) {
//     return LevelData(
//       timer: json['timer'],
//       limit: json['limit'],
//       leftItems:
//           (json['leftItems'] as List?)
//               ?.map((item) => ItemData.fromJson(item))
//               .toList(),
//       centerItems:
//           (json['centerItems'] as List?)
//               ?.map((item) => ItemData.fromJson(item))
//               .toList(),
//       rightItems:
//           (json['rightItems'] as List?)
//               ?.map((item) => ItemData.fromJson(item))
//               .toList(),
//       connections:
//           (json['connections'] as List)
//               .map((c) => ConnectionData.fromJson(c))
//               .toList(),
//     );
//   }
// }

// class TappableItem extends SpriteComponent with TapCallbacks {
//   final int id;
//   final void Function(int id) onTap;
//   final Paint borderPaint =
//       Paint()
//         ..color = Colors.transparent
//         ..strokeWidth = 5
//         ..style = PaintingStyle.stroke;
//   final String name;
//   bool showName = false;

//   TappableItem({
//     required this.id,
//     required this.onTap,
//     required super.sprite,
//     required super.position,
//     required super.size,
//     required this.name,
//   }) {
//     anchor = Anchor.center;
//   }

//   @override
//   void onTapDown(TapDownEvent event) {
//     onTap(id);
//   }

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);
//     canvas.drawRect(size.toRect(), borderPaint);
//   }
// }

// class LineComponent extends ShapeComponent {
//   final int startId;
//   final int endId;
//   final bool isCorrect;
//   Vector2 start;
//   Vector2 end;
//   final MatchGame game;
//   bool isFinal = false;

//   LineComponent({
//     required this.startId,
//     required this.endId,
//     required this.isCorrect,
//     required this.game,
//   }) : start = game.itemPositions[startId]!,
//        end = game.itemPositions[endId]!,
//        super(
//          paint:
//              Paint()
//                ..strokeWidth = game.size.y * 0.007
//                ..style = PaintingStyle.stroke,
//        );

//   @override
//   void render(Canvas canvas) {
//     paint.color =
//         isFinal
//             ? (isCorrect ? const Color(0xFF00FF00) : const Color(0xFFFF0000))
//             : const Color(0xFF00FF00);
//     final startComponent = game.itemComponents[startId]!;
//     final endComponent = game.itemComponents[endId]!;

//     final startRect = Rect.fromCenter(
//       center: startComponent.position.toOffset(),
//       width: startComponent.size.x,
//       height: startComponent.size.y,
//     );
//     final endRect = Rect.fromCenter(
//       center: endComponent.position.toOffset(),
//       width: endComponent.size.x,
//       height: endComponent.size.y,
//     );

//     final dx = endRect.center.dx - startRect.center.dx;
//     final dy = endRect.center.dy - startRect.center.dy;
//     final distance = math.sqrt(dx * dx + dy * dy);

//     final startX =
//         startRect.center.dx + (dx / distance) * (startRect.width / 2);
//     final startY =
//         startRect.center.dy + (dy / distance) * (startRect.height / 2);
//     final endX = endRect.center.dx - (dx / distance) * (endRect.width / 2);
//     final endY = endRect.center.dy - (dy / distance) * (endRect.height / 2);

//     canvas.drawLine(Offset(startX, startY), Offset(endX, endY), paint);
//   }

//   void updatePositions(Vector2 newStart, Vector2 newEnd) {
//     start = newStart;
//     end = newEnd;
//   }
// }

// class ItemData {
//   final int id;
//   final String image;
//   final String type;
//   final String? name;

//   ItemData({
//     required this.id,
//     required this.image,
//     required this.type,
//     this.name,
//   });

//   factory ItemData.fromJson(Map<String, dynamic> json) {
//     return ItemData(
//       id: json['id'],
//       image: json['image'],
//       type: json['type'],
//       name: json['name'] as String?,
//     );
//   }
// }

// class ConnectionData {
//   final int from;
//   final int to;
//   final int? via;

//   ConnectionData({required this.from, required this.to, this.via});

//   factory ConnectionData.fromJson(Map<String, dynamic> json) =>
//       ConnectionData(from: json['from'], to: json['to'], via: json['via']);
// }

// class WinOverlay extends StatelessWidget {
//   final MatchGame game;

//   const WinOverlay({required this.game});

//   @override
//   Widget build(BuildContext context) {
//     final correctCount =
//         game.userConnections.where((pair) {
//           final pairKey = game._pairKey(pair.$1, pair.$2);
//           final correctKey = game.correctConnections
//               .map((c) => game._pairKey(c.from, c.to))
//               .contains(pairKey);
//           return correctKey;
//         }).length;
//     final totalConnections = game.correctConnections.length;

//     return Center(
//       child: Container(
//         padding: EdgeInsets.all(game.size.y * 0.02),
//         decoration: BoxDecoration(
//           color: Colors.green[100]?.withOpacity(0.9),
//           borderRadius: BorderRadius.circular(game.size.y * 0.015),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               'Level Completed..',
//               style: TextStyle(
//                 fontSize: game.size.y * 0.04,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: game.size.y * 0.015),
//             Text(
//               'Correct: $correctCount/$totalConnections',
//               style: TextStyle(
//                 fontSize: game.size.y * 0.03,
//                 color: Colors.green,
//               ),
//             ),
//             SizedBox(height: game.size.y * 0.015),
//             if (!game.isCelebrating)
//               ElevatedButton(
//                 onPressed: () {
//                   game.overlays.remove('win');
//                   game.loadNextLevel(); // Load next level on same page
//                 },
//                 child: Text(
//                   'Continue',
//                   style: TextStyle(fontSize: game.size.y * 0.025),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class LoseOverlay extends StatelessWidget {
//   final MatchGame game;

//   const LoseOverlay({required this.game});

//   @override
//   Widget build(BuildContext context) {
//     final correctCount =
//         game.userConnections.where((pair) {
//           final pairKey = game._pairKey(pair.$1, pair.$2);
//           final correctKey = game.correctConnections
//               .map((c) => game._pairKey(c.from, c.to))
//               .contains(pairKey);
//           return correctKey;
//         }).length;
//     final totalConnections = game.correctConnections.length;
//     final wrongCount = totalConnections - correctCount;
//     final isTimeUp = game.remainingTime <= 0;

//     return Center(
//       child: Container(
//         padding: EdgeInsets.all(game.size.y * 0.035),
//         decoration: BoxDecoration(
//           color: Colors.white70,
//           borderRadius: BorderRadius.circular(game.size.y * 0.015),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               isTimeUp ? 'Time\'s Up' : 'Wrong Connection',
//               style: TextStyle(
//                 fontSize: game.size.y * 0.04,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: game.size.y * 0.015),
//             Text(
//               'Correct: $correctCount/$totalConnections',
//               style: TextStyle(
//                 fontSize: game.size.y * 0.03,
//                 color: Colors.green,
//               ),
//             ),
//             Text(
//               'Wrong: $wrongCount',
//               style: TextStyle(fontSize: game.size.y * 0.03, color: Colors.red),
//             ),
//             SizedBox(height: game.size.y * 0.015),
//             ElevatedButton(
//               onPressed: () {
//                 game.overlays.remove('lose');
//                 game.userConnections.clear();
//                 game.lineComponents.clear();
//                 game.removeAll(game.children.whereType<LineComponent>());
//                 game.remainingTime = game.maxTime;
//                 game.isTimerRunning = true;
//                 game.onLoad();
//               },
//               child: Text(
//                 'Restart',
//                 style: TextStyle(fontSize: game.size.y * 0.025),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class CompleteOverlay extends StatelessWidget {
//   final MatchGame game;

//   const CompleteOverlay({required this.game});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Container(
//         padding: EdgeInsets.all(game.size.y * 0.035),
//         decoration: BoxDecoration(
//           color: Colors.blue[100]?.withOpacity(0.9),
//           borderRadius: BorderRadius.circular(game.size.y * 0.015),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               'All Levels Complete!',
//               style: TextStyle(
//                 fontSize: game.size.y * 0.04,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: game.size.y * 0.015),
//             ElevatedButton(
//               onPressed: () {
//                 game.overlays.remove('complete');
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (context) => Homepage()),
//                 );
//               },
//               child: Text(
//                 'Go to Lobby',
//                 style: TextStyle(fontSize: game.size.y * 0.025),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class AllCompleteOverlay extends StatelessWidget {
//   final MatchGame game;

//   const AllCompleteOverlay({required this.game});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Container(
//         padding: EdgeInsets.all(game.size.y * 0.035),
//         decoration: BoxDecoration(
//           color: Colors.blue[100]?.withOpacity(0.9),
//           borderRadius: BorderRadius.circular(game.size.y * 0.015),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               'All Levels Complete!',
//               style: TextStyle(
//                 fontSize: game.size.y * 0.04,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: game.size.y * 0.015),
//             ElevatedButton(
//               onPressed: () {
//                 game.overlays.remove('allComplete');
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (context) => Homepage()),
//                 );
//               },
//               child: Text(
//                 'Go to Lobby',
//                 style: TextStyle(fontSize: game.size.y * 0.025),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class LimitOverOverlay extends StatelessWidget {
//   final MatchGame game;

//   const LimitOverOverlay({required this.game});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Container(
//         padding: EdgeInsets.all(game.size.y * 0.035),
//         decoration: BoxDecoration(
//           color: const Color.fromARGB(255, 223, 205, 207),
//           borderRadius: BorderRadius.circular(game.size.y * 0.015),
//         ),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Text(
//               'Limit Over',
//               style: TextStyle(
//                 fontSize: game.size.y * 0.04,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: game.size.y * 0.015),
//             ElevatedButton(
//               onPressed: () {
//                 game.overlays.remove('limitOver');
//                 game.userConnections.clear();
//                 game.lineComponents.clear();
//                 game.removeAll(game.children.whereType<LineComponent>());
//                 game.remainingTime = game.maxTime;
//                 game.isTimerRunning = true;
//                 game.onLoad();
//               },
//               child: Text(
//                 'Restart',
//                 style: TextStyle(fontSize: game.size.y * 0.025),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
