import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/level_data.dart';
//import 'level_data.dart';

// import 'dart:math';

// enum PipeType { straight, elbow, tee, cross }

// class PipeTile extends PositionComponent with TapCallbacks {
//   final int row;
//   final int col;
//   final PipeType type;
//   int rotation; // 0, 90, 180, 270
//   List<int> openSides = [];

//   PipeTile({
//     required this.row,
//     required this.col,
//     required this.type,
//     this.rotation = 0,
//   }) : super(size: Vector2.all(80));

//   @override
//   Future<void> onLoad() async {
//     position = Vector2(col * 90.0 + 20, row * 90.0 + 20);
//     updateOpenSides();
//   }

//   void updateOpenSides() {
//     switch (type) {
//       case PipeType.straight:
//         openSides = rotation % 180 == 0 ? [3, 1] : [0, 2];
//         break;
//       case PipeType.elbow:
//         openSides = [(rotation ~/ 90) % 4, ((rotation ~/ 90) + 1) % 4];
//         break;
//       case PipeType.tee:
//         openSides = [0, 1, 3]..remove(((rotation ~/ 90) + 2) % 4);
//         break;
//       case PipeType.cross:
//         openSides = [0, 1, 2, 3];
//         break;
//     }
//   }

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);
//     final paint = Paint()
//       ..color = Colors.white
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 3;

//     canvas.drawRect(size.toRect(), paint);

//     final center = size / 2;
//     final connPaint = Paint()
//       ..color = Colors.blue
//       ..strokeWidth = 6;

//     for (final side in openSides) {
//       switch (side) {
//         case 0:
//           canvas.drawLine(center.toOffset(), Offset(center.x, 0), connPaint);
//           break;
//         case 1:
//           canvas.drawLine(center.toOffset(), Offset(size.x, center.y), connPaint);
//           break;
//         case 2:
//           canvas.drawLine(center.toOffset(), Offset(center.x, size.y), connPaint);
//           break;
//         case 3:
//           canvas.drawLine(center.toOffset(), Offset(0, center.y), connPaint);
//           break;
//       }
//     }
//   }

//   @override
//   void onTapDown(TapDownEvent event) {
//     rotation = (rotation + 90) % 360;
//     updateOpenSides();
//   }
// }

// class ConnectPuzzleGame extends FlameGame with TapCallbacks {
//   final int rows = 4;
//   final int cols = 4;
//   late List<List<PipeTile>> grid;

//   @override
//   Future<void> onLoad() async {
//     await _initGrid();
//   }

//   Future<void> _initGrid() async {
//     final types = PipeType.values;
//     final random = Random();
//     grid = [];

//     for (int r = 0; r < rows; r++) {
//       final row = <PipeTile>[];
//       for (int c = 0; c < cols; c++) {
//         final type = types[random.nextInt(types.length)];
//         final rotation = [0, 90, 180, 270][random.nextInt(4)];
//         final tile = PipeTile(row: r, col: c, type: type, rotation: rotation);
//         add(tile);
//         row.add(tile);
//       }
//       grid.add(row);
//     }
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);
//     if (_isSolved()) {
//       overlays.add('win');
//     }
//   }

//   bool _isSolved() {
//     for (int r = 0; r < rows; r++) {
//       for (int c = 0; c < cols; c++) {
//         final tile = grid[r][c];
//         for (final side in tile.openSides) {
//           final neighbor = _getNeighbor(r, c, side);
//           final opposite = (side + 2) % 4;
//           if (neighbor == null || !neighbor.openSides.contains(opposite)) {
//             return false;
//           }
//         }
//       }
//     }
//     return true;
//   }

//   PipeTile? _getNeighbor(int r, int c, int side) {
//     switch (side) {
//       case 0:
//         return r > 0 ? grid[r - 1][c] : null;
//       case 1:
//         return c < cols - 1 ? grid[r][c + 1] : null;
//       case 2:
//         return r < rows - 1 ? grid[r + 1][c] : null;
//       case 3:
//         return c > 0 ? grid[r][c - 1] : null;
//       default:
//         return null;
//     }
//   }
// }
class ConnectPuzzleGame extends FlameGame with TapCallbacks {
  late Level currentLevel;

  List<_SelectableItem> allItems = [];
  int? selectedIndex;

  final List<({int first, int second})> matchedPairs = [];
  bool gameOver = false;

  @override
  Future<void> onLoad() async {
    currentLevel = (await loadLevels())[0];

    final background = await loadSprite('background.png');
    final backgroundComponent = SpriteComponent(
      sprite: background,
      size: size,
      position: Vector2.zero(),
      priority: -1,
    );
    add(backgroundComponent);

    await _loadItems();
  }

  Future<void> _loadItems() async {
    const ySpacing = 100.0;
    final startX = size.x * 0.2;
    final endX = size.x * 0.7;

    for (int i = 0; i < currentLevel.leftItems.length; i++) {
      final sprite = await loadSprite(currentLevel.leftItems[i].image);
      final item = _SelectableItem(i, sprite, Vector2(startX, 100 + i * ySpacing));
      allItems.add(item);
      add(item);
    }

    for (int i = 0; i < currentLevel.rightItems.length; i++) {
      final sprite = await loadSprite(currentLevel.rightItems[i].image);
      final item = _SelectableItem(i + 1000, sprite, Vector2(endX, 100 + i * ySpacing));
      allItems.add(item);
      add(item);
    }
  }

  void onItemTapped(int index) {
    if (gameOver) return;

    if (selectedIndex == null) {
      selectedIndex = index;
      _updateSelections();
      return;
    }

    if (selectedIndex == index) {
      selectedIndex = null;
      _updateSelections();
      return;
    }

    final first = selectedIndex! < index ? selectedIndex! : index;
    final second = selectedIndex! < index ? index : selectedIndex!;

    if (_isAlreadyMatched(first, second)) {
      selectedIndex = null;
      _updateSelections();
      return;
    }

    if (_isCorrectMatch(first, second)) {
      matchedPairs.add((first: first, second: second));
    }

    selectedIndex = null;
    _updateSelections();

    if (matchedPairs.length == currentLevel.connections.length) {
      gameOver = true;
    }
  }

  void _updateSelections() {
    for (final item in allItems) {
      item.selected = item.index == selectedIndex;
    }
  }

  bool _isCorrectMatch(int first, int second) {
    final l = first < 1000 ? first : second - 1000;
    final r = first < 1000 ? second - 1000 : first;
    return currentLevel.connections.any((c) => c.left == l && c.right == r);
  }

  bool _isAlreadyMatched(int first, int second) {
    return matchedPairs.any((p) => p.first == first || p.second == second);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    final matchPaint = Paint()
      ..color = const Color(0xFF00FF00)
      ..strokeWidth = 3;

    for (final pair in matchedPairs) {
      final from = allItems.firstWhere((e) => e.index == pair.first).center;
      final to = allItems.firstWhere((e) => e.index == pair.second).center;
      canvas.drawLine(from.toOffset(), to.toOffset(), matchPaint);
    }

    if (gameOver) {
      final textPaint = TextPaint(
        style: const TextStyle(
          fontSize: 36,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      );
      textPaint.render(canvas, 'You Win!', Vector2(size.x / 2 - 80, 40));
    }
  }
}

class _SelectableItem extends SpriteComponent with TapCallbacks {
  final int index;
  bool selected = false;

  _SelectableItem(this.index, Sprite sprite, Vector2 position)
      : super(sprite: sprite, size: Vector2.all(80), position: position);

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (selected) {
      final paint = Paint()
        ..color = const Color(0xFF00FF00)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4;
      canvas.drawRect(size.toRect(), paint);
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    (findGame() as ConnectPuzzleGame).onItemTapped(index);
  }
}





// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flame/game.dart';
// import 'level_data.dart';

// class ConnectPuzzleGame extends FlameGame with TapCallbacks {
//   late Level currentLevel;

//   List<_SelectableItem> leftItems = [];
//   List<_SelectableItem> rightItems = [];

//   _SelectableItem? selectedItem;
//   bool gameOver = false;

//   final List<({int left, int right})> matchedPairs = [];

//   @override
//   Future<void> onLoad() async {
//     currentLevel = (await loadLevels())[0];

//     final background = await loadSprite('background.png');
//     final backgroundComponent = SpriteComponent(
//       sprite: background,
//       size: size,
//       position: Vector2.zero(),
//       priority: -1,
//     );
//     add(backgroundComponent);

//     await _loadItems();
//   }

//   Future<void> _loadItems() async {
//     final leftX = size.x * 0.2;
//     final rightX = size.x * 0.7;
//     const ySpacing = 100.0;

//     for (int i = 0; i < currentLevel.leftItems.length; i++) {
//       final sprite = await loadSprite(currentLevel.leftItems[i].image);
//       final item = _SelectableItem(i, sprite, Vector2(leftX, 100 + i * ySpacing), isLeft: true);
//       leftItems.add(item);
//       add(item);
//     }

//     for (int i = 0; i < currentLevel.rightItems.length; i++) {
//       final sprite = await loadSprite(currentLevel.rightItems[i].image);
//       final item = _SelectableItem(i, sprite, Vector2(rightX, 100 + i * ySpacing), isLeft: false);
//       rightItems.add(item);
//       add(item);
//     }
//   }

//   void onItemTapped(_SelectableItem tappedItem) {
//     if (gameOver) return;

//     if (selectedItem == null) {
//       selectedItem = tappedItem;
//       _updateSelections();
//       return;
//     }

//     // Same side tap: reset selection
//     if (selectedItem!.isLeft == tappedItem.isLeft) {
//       selectedItem = tappedItem;
//       _updateSelections();
//       return;
//     }

//     // Opposite side tap: try to connect
//     final leftIndex = selectedItem!.isLeft ? selectedItem!.index : tappedItem.index;
//     final rightIndex = selectedItem!.isLeft ? tappedItem.index : selectedItem!.index;

//     if (!_isAlreadyMatched(leftIndex, rightIndex)) {
//       if (_isCorrectMatch(leftIndex, rightIndex)) {
//         matchedPairs.add((left: leftIndex, right: rightIndex));
//       }
//     }

//     selectedItem = null;
//     _updateSelections();

//     if (matchedPairs.length == currentLevel.connections.length) {
//       gameOver = true;
//     }
//   }

//   void _updateSelections() {
//     for (final item in leftItems) {
//       item.selected = selectedItem == item;
//     }
//     for (final item in rightItems) {
//       item.selected = selectedItem == item;
//     }
//   }

//   bool _isCorrectMatch(int left, int right) {
//     return currentLevel.connections.any((c) => c.left == left && c.right == right);
//   }

//   bool _isAlreadyMatched(int left, int right) {
//     return matchedPairs.any((p) => p.left == left || p.right == right);
//   }

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);

//     final matchPaint = Paint()
//       ..color = const Color(0xFF00FF00)
//       ..strokeWidth = 4;

//     for (final pair in matchedPairs) {
//       final from = leftItems[pair.left].center;
//       final to = rightItems[pair.right].center;
//       canvas.drawLine(from.toOffset(), to.toOffset(), matchPaint);
//     }

//     if (gameOver) {
//       final textPaint = TextPaint(
//         style: const TextStyle(
//           fontSize: 36,
//           color: Colors.white,
//           fontWeight: FontWeight.bold,
//         ),
//       );
//       textPaint.render(canvas, 'You Win!', Vector2(size.x / 2 - 80, 40));
//     }
//   }
// }

// class _SelectableItem extends SpriteComponent with TapCallbacks {
//   final int index;
//   final bool isLeft;
//   bool selected = false;

//   _SelectableItem(this.index, Sprite sprite, Vector2 position, {required this.isLeft})
//       : super(sprite: sprite, size: Vector2.all(80), position: position);

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);
//     if (selected) {
//       final paint = Paint()
//         ..color = const Color(0xFF00FF00)
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = 4;
//       canvas.drawRect(size.toRect(), paint);
//     }
//   }

//   @override
//   void onTapDown(TapDownEvent event) {
//     (findGame() as ConnectPuzzleGame).onItemTapped(this);
//   }
// }






// import 'dart:ui';
// import 'package:flutter/material.dart';
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flame/game.dart';
// import 'level_data.dart';

// class ConnectPuzzleGame extends FlameGame with TapCallbacks {
//   late Level currentLevel;
//   int currentLevelIndex = 0;

//   List<SpriteComponent> leftItems = [];
//   List<SpriteComponent> rightItems = [];

//   int? selectedLeftIndex;
//   int? selectedRightIndex;

//   final List<({int left, int right})> matchedPairs = [];
//   final Map<int, List<({int left, int right})>> savedConnections = {};

//   bool gameOver = false;

//   @override
//   Future<void> onLoad() async {
//     await _loadLevel(currentLevelIndex);
//   }

//   Future<void> _loadLevel(int levelIndex) async {
//     removeAll(children);
//     currentLevel = (await loadLevels())[levelIndex];

//     // Load background
//     final background = await loadSprite('background.png');
//     final backgroundComponent = SpriteComponent(
//       sprite: background,
//       size: size,
//       position: Vector2.zero(),
//       priority: -1,
//     );
//     add(backgroundComponent);

//     // Restore previous matches for this level
//     matchedPairs.clear();
//     if (savedConnections.containsKey(levelIndex)) {
//       matchedPairs.addAll(savedConnections[levelIndex]!);
//     }

//     await _loadItems();
//   }

//   Future<void> _loadItems() async {
//     final leftX = size.x * 0.2;
//     final rightX = size.x * 0.7;
//     final ySpacing = 100.0;

//     leftItems.clear();
//     rightItems.clear();

//     for (int i = 0; i < currentLevel.leftItems.length; i++) {
//       final sprite = await loadSprite(currentLevel.leftItems[i].image);
//       final item = _SelectableItem(i, sprite, Vector2(leftX, 100 + i * ySpacing), isLeft: true);
//       leftItems.add(item);
//       add(item);
//     }

//     for (int i = 0; i < currentLevel.rightItems.length; i++) {
//       final sprite = await loadSprite(currentLevel.rightItems[i].image);
//       final item = _SelectableItem(i, sprite, Vector2(rightX, 100 + i * ySpacing), isLeft: false);
//       rightItems.add(item);
//       add(item);
//     }
//   }

//   void onItemTapped(int index, bool isLeft) {
//     if (gameOver) return;

//     if (isLeft) {
//       selectedLeftIndex = index;
//       selectedRightIndex = null;
//       for (final item in leftItems) {
//         (item as _SelectableItem).selected = item == leftItems[index];
//       }
//       for (final item in rightItems) {
//         (item as _SelectableItem).selected = false;
//       }
//     } else {
//       if (selectedLeftIndex != null) {
//         selectedRightIndex = index;

//         // Check if already matched
//         if (matchedPairs.any((pair) => pair.left == selectedLeftIndex || pair.right == index)) return;

//         final isCorrect = currentLevel.connections.any((pair) =>
//             pair.left == selectedLeftIndex && pair.right == selectedRightIndex);

//         if (isCorrect) {
//           matchedPairs.add((left: selectedLeftIndex!, right: selectedRightIndex!));
//           savedConnections[currentLevelIndex] = List.from(matchedPairs);
//         }

//         selectedLeftIndex = null;
//         selectedRightIndex = null;

//         for (final item in leftItems) {
//           (item as _SelectableItem).selected = false;
//         }
//         for (final item in rightItems) {
//           (item as _SelectableItem).selected = false;
//         }

//         if (matchedPairs.length == currentLevel.connections.length) {
//           gameOver = true;
//         }
//       } else {
//         for (final item in rightItems) {
//           (item as _SelectableItem).selected = item == rightItems[index];
//         }
//         selectedRightIndex = index;
//       }
//     }
//   }

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);

//     final matchPaint = Paint()
//       ..color = const Color(0xFF00FF00)
//       ..strokeWidth = 3;

//     for (final pair in matchedPairs) {
//       final from = leftItems[pair.left].center;
//       final to = rightItems[pair.right].center;
//       canvas.drawLine(from.toOffset(), to.toOffset(), matchPaint);
//     }

//     if (gameOver) {
//       final textPaint = TextPaint(
//         style: const TextStyle(
//           fontSize: 36,
//           color: Colors.white,
//           fontWeight: FontWeight.bold,
//         ),
//       );
//       textPaint.render(canvas, 'You Win!', Vector2(size.x / 2 - 80, 40));
//     }
//   }
// }

// class _SelectableItem extends SpriteComponent with TapCallbacks {
//   final int index;
//   final bool isLeft;
//   bool selected = false;

//   _SelectableItem(this.index, Sprite sprite, Vector2 position, {required this.isLeft})
//       : super(sprite: sprite, size: Vector2.all(80), position: position);

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);
//     if (selected) {
//       final borderPaint = Paint()
//         ..color = const Color(0xFF00FF00)
//         ..strokeWidth = 4
//         ..style = PaintingStyle.stroke;
//       canvas.drawRect(size.toRect(), borderPaint);
//     }
//   }

//   @override
//   void onTapDown(TapDownEvent event) {
//     final game = findGame() as ConnectPuzzleGame;
//     game.onItemTapped(index, isLeft);
//   }
// }




// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flame/game.dart';
// import 'level_data.dart';
// import 'game_logic.dart';

// class ConnectPuzzleGame extends FlameGame with DragCallbacks, TapCallbacks {
//   late Level currentLevel;
//   late List<SpriteComponent> items;
//   late List<Vector2?> connections;
//   late List<Level> levels;
//   int remainingTime = 0;
//   double progressValue = 1.0;
//   bool gameOver = false;
//   List<Vector2> wrongConnections = [];
//   int currentLevelIndex = 0;

//   late Timer countdownTimer;

//   @override
//   Future<void> onLoad() async {
//     levels = await loadLevels();
//     currentLevelIndex = 0;
//     currentLevel = levels[currentLevelIndex];
//     startLevel(currentLevel);
//   }

//   void startLevel(Level level) async {
//     removeAll(children);
//     items = [];
//     connections = List.filled(6, null);
//     wrongConnections.clear();
//     gameOver = false;
//     remainingTime = level.timer;
//     progressValue = 1.0;

//     // Add background
//     add(
//       SpriteComponent()
//         ..sprite = await loadSprite('background.png')
//         ..size = size,
//     );

//     // Load item sprites
//     for (int i = 0; i < 6; i++) {
//       final row = i ~/ 2;
//       final col = i % 2;
//       final x = (size.x - 240) / 2 + col * 120;
//       final y = 120 + row * 120 + (i >= 4 ? 60 : 0);

//       final sprite = await loadSprite('images/${level.items[i].image}');
//       final item = _DraggableItem(i, sprite, Vector2(x, y));
//       items.add(item);
//       add(item);
//     }

//     startTimer();
//   }

//   void startTimer() {
//     countdownTimer = Timer(1, repeat: true, onTick: () {
//       if (remainingTime > 0) {
//         remainingTime--;
//         progressValue = remainingTime / currentLevel.timer;
//       } else {
//         countdownTimer.stop();
//         nextLevel();
//       }
//     });
//     countdownTimer.start();
//   }

//   void nextLevel() {
//     if (currentLevelIndex + 1 < levels.length) {
//       currentLevelIndex++;
//       currentLevel = levels[currentLevelIndex];
//       startLevel(currentLevel);
//     }
//   }

//   void restartLevel() {
//     startLevel(currentLevel);
//   }

//   void onDragEnd(int id, Vector2 position) {
//     final targetId =
//         findNearestConnection(items.map((e) => e.position).toList(), id, position);
//     if (targetId != null) {
//       if (isValidConnection(id, targetId, currentLevel.connections)) {
//         connections[id] = items[targetId].position.clone();
//         checkLevelComplete();
//       } else {
//         wrongConnections.add(items[id].position.clone());
//         wrongConnections.add(items[targetId].position.clone());
//         gameOver = true;
//       }
//     }
//     items[id].position = items[id].initialPosition.clone();
//   }

//   void checkLevelComplete() {
//     if (currentLevel.connections.length ==
//         connections.where((c) => c != null).length ~/ 2) {
//       countdownTimer.stop();
//       gameOver = true;
//     }
//   }

//   @override
//   void update(double dt) {
//     super.update(dt);
//     countdownTimer.update(dt);
//   }
// }

// class _DraggableItem extends SpriteComponent with DragCallbacks {
//   final int id;
//   final Vector2 initialPosition;

//   _DraggableItem(this.id, Sprite sprite, Vector2 position)
//       : initialPosition = position.clone(),
//         super(sprite: sprite, size: Vector2.all(80), position: position);

//   @override
//   bool onDragUpdate(DragUpdateEvent event) {
//     position += event.deviceDelta;
//     return true;
//   }

//   @override
//   bool onDragEnd(DragEndEvent event) {
//     final game = findGame() as ConnectPuzzleGame;
//     final targetId = findNearestConnection(
//       game.items.map((e) => e.position).toList(),
//       id,
//       position,
//     );

//     if (targetId != null) {
//       if (isValidConnection(id, targetId, game.currentLevel.connections)) {
//         game.connections[id] = game.items[targetId].position.clone();
//         game.checkLevelComplete();
//       } else {
//         game.wrongConnections.add(game.items[id].position.clone());
//         game.wrongConnections.add(game.items[targetId].position.clone());
//         game.gameOver = true;
//       }
//     }

//     position = initialPosition.clone();
//     return true;
//   }
// }






// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'level_data.dart';
// import 'game_logic.dart';
// //import 'package:flutter/scheduler.dart';

// class ConnectPuzzleScreen extends StatefulWidget {
//   const ConnectPuzzleScreen({super.key});

//   @override
//   _ConnectPuzzleScreenState createState() => _ConnectPuzzleScreenState();
// }

// class _ConnectPuzzleScreenState extends State<ConnectPuzzleScreen> {
//   late Level currentLevel;
//   late List<Offset> positions;
//   late List<Offset?> connections;
//   int remainingTime = 0;
//   late Timer timerWidget;
//   bool gameOver = false;
//   List<Offset> wrongConnections = [];
//   late Future<List<Level>> futureLevels;
//   final ValueNotifier<bool> _isLocked = ValueNotifier<bool>(false);
//   double progressValue = 1.0; // Progress bar value (1.0 to 0.0)

//   @override
//   void initState() {
//     super.initState();
//     futureLevels = loadLevels();
//     futureLevels.then((levels) {
//       if (mounted) {
//         setState(() {
//           currentLevel = levels[0];
//           positions = List.generate(6, (index) => Offset.zero);
//           connections = List.filled(6, null);
//           remainingTime = currentLevel.timer;
//           progressValue = 1.0; // Reset progress
//           startTimer();
//         });
//       }
//     });
//   }

//   void startTimer() {
//     _isLocked.value = true;
//     progressValue = 1.0; // Reset progress to full
//     timerWidget = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (mounted) {
//         setState(() {
//           if (remainingTime > 0) {
//             remainingTime--;
//             progressValue =
//                 remainingTime / currentLevel.timer; // Update progress
//           } else {
//             timer.cancel();
//             _isLocked.value = false;
//             nextLevel();
//           }
//         });
//       }
//     });
//   }

//   void checkGameOver() {
//     setState(() {
//       gameOver = true;
//     });
//   }

//   void onPanUpdate(int id, DragUpdateDetails details) {
//     setState(() {
//       positions[id] = details.localPosition;
//     });
//   }

//   void onPanEnd(int id) {
//     setState(() {
//       final target = findNearestConnection(positions, id, positions[id]);
//       if (target != null) {
//         if (isValidConnection(id, target, currentLevel.connections)) {
//           connections[id] = positions[target];
//           _checkLevelComplete();
//         } else {
//           wrongConnections.add(positions[id]);
//           wrongConnections.add(positions[target]);
//           gameOver = true;
//         }
//       }
//       positions[id] = Offset.zero;
//     });
//   }

//   void _checkLevelComplete() {
//     if (currentLevel.connections.length ==
//         connections.where((c) => c != null).length ~/ 2) {
//       timerWidget.cancel();
//       _isLocked.value = false;
//       gameOver = true;
//     }
//   }

//   void nextLevel() {
//     futureLevels.then((levels) {
//       final index = levels.indexOf(currentLevel) + 1;
//       if (index < levels.length && mounted) {
//         setState(() {
//           currentLevel = levels[index];
//           positions = List.generate(6, (index) => Offset.zero);
//           connections = List.filled(6, null);
//           wrongConnections.clear();
//           gameOver = false;
//           remainingTime = currentLevel.timer;
//           progressValue = 1.0; // Reset progress
//           startTimer();
//         });
//       }
//     });
//   }

//   void restartLevel() {
//     setState(() {
//       positions = List.generate(6, (index) => Offset.zero);
//       connections = List.filled(6, null);
//       wrongConnections.clear();
//       gameOver = false;
//       remainingTime = currentLevel.timer;
//       progressValue = 1.0; // Reset progress
//       startTimer();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: FutureBuilder<List<Level>>(
//         future: futureLevels,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.done) {
//             if (snapshot.hasError) return Text('Error: ${snapshot.error}');
//             final screenWidth = MediaQuery.of(context).size.width;
//             final centerOffset =
//                 (screenWidth - 240) /
//                 2; // 240 = 2 * 120 (image width + spacing)
//             return Stack(
//               fit: StackFit.expand,
//               children: [
//                 Image.asset(
//                   'assets/background.png',
//                   fit: BoxFit.cover,
//                   width: double.infinity,
//                   height: double.infinity,
//                 ),
//                 Positioned(
//                   top: 20,
//                   left: 0,
//                   right: 0,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: List.generate(
//                       snapshot.data!.length,
//                       (index) => GestureDetector(
//                         onTap: () {
//                           if (index <= snapshot.data!.indexOf(currentLevel) &&
//                               mounted) {
//                             setState(() {
//                               currentLevel = snapshot.data![index];
//                               positions = List.generate(
//                                 6,
//                                 (index) => Offset.zero,
//                               );
//                               connections = List.filled(6, null);
//                               wrongConnections.clear();
//                               gameOver = false;
//                               remainingTime = currentLevel.timer;
//                               progressValue = 1.0;
//                               startTimer();
//                             });
//                           }
//                         },
//                         child: Container(
//                           margin: const EdgeInsets.symmetric(horizontal: 5),
//                           child: CircleAvatar(
//                             radius: 15,
//                             backgroundColor:
//                                 index <= snapshot.data!.indexOf(currentLevel)
//                                     ? Colors.green
//                                     : Colors.grey,
//                             child: Text(
//                               '${index + 1}',
//                               style: const TextStyle(color: Colors.white),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 // Progress bar below level indicators
//                 Positioned(
//                   top: 50,
//                   left: 0,
//                   right: 0,
//                   child: Center(
//                     child: SizedBox(
//                       width: screenWidth * 0.8, // 80% of screen width
//                       child: LinearProgressIndicator(
//                         value: progressValue,
//                         backgroundColor: Colors.grey[300],
//                         valueColor: const AlwaysStoppedAnimation<Color>(
//                           Colors.blue,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 // Centered images in 2-column layout
//                 ...List.generate(6, (index) {
//                   int row = index ~/ 2;
//                   int col = index % 2;
//                   return Positioned(
//                     left: centerOffset + col * 120.0,
//                     top: 120 + row * 120.0 + (index >= 4 ? 60.0 : 0),
//                     child: GestureDetector(
//                       onPanUpdate: (details) => onPanUpdate(index, details),
//                       onPanEnd: (_) => onPanEnd(index),
//                       child: Image.asset(
//                         'assets/images/${currentLevel.items[index].image}',
//                         width: 80,
//                         height: 80,
//                       ),
//                     ),
//                   );
//                 }),
//                 if (gameOver)
//                   Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         if (wrongConnections.isNotEmpty)
//                           ...wrongConnections.map(
//                             (pos) => Positioned(
//                               left: pos.dx - 40,
//                               top: pos.dy - 40,
//                               child: Container(
//                                 width: 80,
//                                 height: 80,
//                                 color: Colors.red.withOpacity(0.5),
//                               ),
//                             ),
//                           ),
//                         ElevatedButton(
//                           onPressed:
//                               wrongConnections.isEmpty
//                                   ? () {
//                                     nextLevel();
//                                   }
//                                   : restartLevel,
//                           child: Text(
//                             wrongConnections.isEmpty ? 'Continue' : 'Restart',
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//               ],
//             );
//           }
//           return const Center(child: CircularProgressIndicator());
//         },
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     timerWidget.cancel();
//     _isLocked.dispose();
//     super.dispose();
//   }
// }
