// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flame/game.dart';
// import 'package:flame/input.dart';
// import 'package:flutter/material.dart';

// class MatchGame extends FlameGame with TapCallbacks {
//   late List<MatchImageComponent> groupImages;
//   late List<MatchImageComponent> individualImages;
//   MatchImageComponent? firstSelection;

//   final List<LineComponent> connections = [];

//   @override
//   Future<void> onLoad() async {
//     // Example setup for 2 group images and 2 individual images
//     groupImages = [
//       MatchImageComponent()
//         ..position = Vector2(100, 100)
//         ..imagePath = 'car.png'
//         ..matchId = 1,
//       MatchImageComponent()
//         ..position = Vector2(300, 100)
//         ..imagePath = 'duck.png'
//         ..matchId = 2,
//     ];

//     individualImages = [
//       MatchImageComponent()
//         ..position = Vector2(100, 400)
//         ..imagePath = 'car.png'
//         ..matchId = 2,
//       MatchImageComponent()
//         ..position = Vector2(300, 400)
//         ..imagePath = 'duck.png'
//         ..matchId = 1,
//     ];

//     addAll(groupImages);
//     addAll(individualImages);
//   }

//   void onImageTapped(MatchImageComponent tapped) {
//     if (tapped.isMatched) return;

//     tapped.setSelected(true);

//     if (firstSelection == null) {
//       firstSelection = tapped;
//     } else {
//       final secondSelection = tapped;

//       // Match check
//       if (firstSelection!.matchId == secondSelection.matchId) {
//         // ✅ Correct Match
//         firstSelection!.isMatched = true;
//         secondSelection.isMatched = true;

//         // Draw line
//         final line = LineComponent(
//           start: firstSelection!.center,
//           end: secondSelection.center,
//           paint: Paint()
//             ..color = Colors.green
//             ..strokeWidth = 6,
//         );

//         add(line);
//         connections.add(line);
//       } else {
//         // ❌ Incorrect — remove selection (optional)
//         firstSelection!.setSelected(false);
//         secondSelection.setSelected(false);
//       }

//       firstSelection = null; // Reset selection
//     }
//   }
// }





// class MatchImageComponent extends PositionComponent
//     with TapCallbacks, HasGameRef<MatchGame> {
//   late SpriteComponent sprite;
//   bool isMatched = false;
//   bool isSelected = false;
//   int matchId = 0;
//   String imagePath = '';

//   late RectangleComponent border;

//   @override
//   Future<void> onLoad() async {
//     size = Vector2(100, 100); // Image box size

//     final image = await gameRef.images.load(imagePath);
//     sprite = SpriteComponent(
//       sprite: Sprite(image),
//       size: size,
//     );

//     border = RectangleComponent(
//       size: size,
//       paint: Paint()
//         ..color = Colors.transparent
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = 5,
//     );

//     add(sprite);
//     add(border);
//   }

//   void setSelected(bool selected) {
//     isSelected = selected;
//     border.paint = Paint()
//       ..color = selected ? Colors.green : Colors.transparent
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 5;
//   }

//   @override
//   bool onTapDown(TapDownEvent info) {
//     gameRef.onImageTapped(this);
//     return true;
//   }

//   Vector2 get center => absoluteCenter;
// }




// class LineComponent extends ShapeComponent {
//   Vector2 start;
//   Vector2 end;

//   LineComponent({
//     required this.start,
//     required this.end,
//     required Paint paint,
//   }) : super(paint: paint);

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);

//     canvas.drawLine(
//       start.toOffset(),
//       end.toOffset(),
//       paint,
//     );
//   }

//   @override
//   void update(double dt) {
//     // Optional: dynamic updates if needed
//     super.update(dt);
//   }
// }


// import 'dart:convert';
// import 'dart:ui';
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// //import 'package:flame/flame.dart';
// import 'package:flame/game.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';



// class MatchGame extends FlameGame with TapCallbacks {
//   late final List<ItemData> leftItems;
//   late final List<ItemData> rightItems;
//   late final List<ConnectionData> correctConnections;

//   final Map<int, TappableItem> itemComponents = {};
//   final Map<int, Vector2> itemPositions = {};
//   final List<(int, int)> userConnections = [];
//   final List<LineComponent> lineComponents = [];

//   int? selectedId;

//   @override
//   Future<void> onLoad() async {
//     await loadLevel();
//     await _loadItems(leftItems, isLeft: true);
//     await _loadItems(rightItems, isLeft: false);
//      final background = await loadSprite('background.png');
//     final backgroundComponent = SpriteComponent(
//       sprite: background,
//       size: size,
//       position: Vector2.zero(),
//       priority: -1,
//     );
//     add(backgroundComponent);
  

//   }

//   Future<void> loadLevel() async {
//     final jsonString = await rootBundle.loadString('assets/levels.json');
//     final jsonData = json.decode(jsonString);
//     final level = jsonData['levels'][0];

//     leftItems = (level['leftItems'] as List)
//         .map((e) => ItemData.fromJson(e))
//         .toList();
//     rightItems = (level['rightItems'] as List)
//         .map((e) => ItemData.fromJson(e))
//         .toList();
//     correctConnections = (level['connections'] as List)
//         .map((e) => ConnectionData.fromJson(e))
//         .toList();
//   }

//   Future<void> _loadItems(List<ItemData> items, {required bool isLeft}) async {
//     final double spacing = size.y / (items.length + 1);
//     final double xPos = isLeft ? size.x * 0.25 : size.x * 0.75;
//     const double itemSize = 80;

//     for (int i = 0; i < items.length; i++) {
//       final item = items[i];
//       final sprite = await loadSprite(item.image);
//       final position = Vector2(xPos, spacing * (i + 1));

//       final component = TappableItem(
//         id: item.id,
//         onTap: _onItemTap,
//         sprite: sprite,
//         position: position,
//         size: Vector2.all(itemSize),
//       );

//       add(component);
//       itemComponents[item.id] = component;
//       itemPositions[item.id] = component.center;
//     }
//   }

//   void _onItemTap(int id) {
//     final isLeft = _isLeftItem(id);
//     final existingConnectionIndex = userConnections.indexWhere(
//       (pair) => pair.$1 == id || pair.$2 == id,
//     );

//     // If the tapped item is already connected, remove that connection
//     if (existingConnectionIndex != -1) {
//       _removeConnection(existingConnectionIndex);
//     }

//     if (selectedId == null) {
//       selectedId = id;
//       _highlightItem(id, true);
//       return;
//     }

//     final isOtherLeft = _isLeftItem(selectedId!);

//     if (isLeft == isOtherLeft) {
//       _highlightItem(selectedId!, false);
//       selectedId = null;
//       return;
//     }

//     final newPair = _pairKey(selectedId!, id);
//     final exists = userConnections.any(
//         (pair) => _pairKey(pair.$1, pair.$2) == newPair);

//     if (exists) {
//       final idx = userConnections.indexWhere(
//           (pair) => _pairKey(pair.$1, pair.$2) == newPair);
//       _removeConnection(idx);
//       _highlightItem(selectedId!, false);
//       selectedId = null;
//       return;
//     }

//     // Add new connection
//     userConnections.add((selectedId!, id));
//     final line = LineComponent(
//       start: itemPositions[selectedId!]!,
//       end: itemPositions[id]!,
//     );
//     lineComponents.add(line);
//     add(line);

//     _highlightItem(selectedId!, true);
//     _highlightItem(id, true);
//     selectedId = null;

//     if (checkWin()) {
//       overlays.add('win');
//     }
//   }

//   void _highlightItem(int id, bool highlight) {
//     final component = itemComponents[id];
//     if (component != null) {
//       component.borderPaint.color = highlight ? const Color(0xFF00FF00) : Colors.transparent;
//     }
//   }

//   void _removeConnection(int index) {
//     final line = lineComponents[index];
//     final pair = userConnections[index];
    
//     remove(line);
//     lineComponents.removeAt(index);
//     userConnections.removeAt(index);


//      _highlightItem(pair.$1, false);
//      _highlightItem(pair.$2, false);
//   }

//   bool _isLeftItem(int id) {
//     return leftItems.any((item) => item.id == id);
//   }

//   bool checkWin() {
//     final correctPairs = correctConnections
//         .map((c) => _pairKey(c.from, c.to))
//         .toSet();

//     final userPairs = userConnections
//         .map((c) => _pairKey(c.$1, c.$2))
//         .toSet();

//     return userPairs.length == correctPairs.length &&
//         userPairs.difference(correctPairs).isEmpty;
//   }

//   String _pairKey(int a, int b) {
//     final sorted = [a, b]..sort();
//     return '${sorted[0]}-${sorted[1]}';
//   }
// }

// class TappableItem extends SpriteComponent with TapCallbacks {
//   final int id;
//   final void Function(int id) onTap;
//   final Paint borderPaint = Paint()
//     ..color = Colors.transparent
//     ..strokeWidth = 5
//     ..style = PaintingStyle.stroke;

//   TappableItem({
//     required this.id,
//     required this.onTap,
//     required super.sprite,
//     required super.position,
//     required super.size,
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
//   final Vector2 start;
//   final Vector2 end;

//   LineComponent({required this.start, required this.end})
//       : super(paint: Paint()
//           ..color = const Color(0xFF00FF00)
//           ..strokeWidth = 5
//           ..style = PaintingStyle.stroke);

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);
//     canvas.drawLine(start.toOffset(), end.toOffset(), paint);
//   }
// }

// class ItemData {
//   final int id;
//   final String image;
//   final String type;

//   ItemData({required this.id, required this.image, required this.type});

//   factory ItemData.fromJson(Map<String, dynamic> json) => ItemData(
//         id: json['id'],
//         image: json['image'],
//         type: json['type'],
//       );
// }

// class ConnectionData {
//   final int from;
//   final int to;

//   ConnectionData({required this.from, required this.to});

//   factory ConnectionData.fromJson(Map<String, dynamic> json) => ConnectionData(
//         from: json['from'],
//         to: json['to'],
//       );
// }


import 'dart:convert';
import 'dart:ui';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:focus_fun_app/screens/homepage.dart';

class MatchGame extends FlameGame with TapCallbacks, HasGameRef {
  late final List<ItemData> leftItems;
  late final List<ItemData> rightItems;
  late final List<ConnectionData> correctConnections;

  final Map<int, TappableItem> itemComponents = {};
  final Map<int, Vector2> itemPositions = {};
  final List<(int, int)> userConnections = [];
  final List<LineComponent> lineComponents = [];

  int? selectedId;
  int currentLevelIndex = 0; // Current level ka index
  late double remainingTime; // Bacha hua time
  late double maxTime; // Total time
  bool isTimerRunning = true; // Timer chal raha hai ya nahi
  late int totalLevels; // Total levels ki sankhya

  // UI Constants
  double itemGap = 50.0;
  double progressBarY = 140.0;
  static const double circleSize = 30.0;
  static const double circleGap = 10.0;

  @override
  Future<void> onLoad() async {
    // Overlays ko register karo
    overlays.addEntry('win', (game, context) => WinOverlay(game: this));
    overlays.addEntry('lose', (game, context) => LoseOverlay(game: this));
    overlays.addEntry(
      'complete',
      (game, context) => CompleteOverlay(game: this),
    );

    await loadLevel();
    await _loadItems(leftItems, isLeft: true);
    await _loadItems(rightItems, isLeft: false);
    final background = await loadSprite('background.png');
    final backgroundComponent = SpriteComponent(
      sprite: background,
      size: size,
      position: Vector2.zero(),
      priority: -1,
    );
    add(backgroundComponent);

    //Total levels ko JSON se load karo
    final jsonString = await rootBundle.loadString('assets/levels.json');
    final jsonData = json.decode(jsonString);
    totalLevels = (jsonData['levels'] as List).length;
  }

  Future<void> loadLevel() async {
    final jsonString = await rootBundle.loadString('assets/levels.json');
    final jsonData = json.decode(jsonString);
    final levels = jsonData['levels'] as List;
    if (currentLevelIndex >= levels.length) {
      overlays.add('complete'); // Sab levels complete ho gaye
      return;
    }
    final level = levels[currentLevelIndex];
    print('Level Index $currentLevelIndex');
    leftItems =
        (level['leftItems'] as List).map((e) => ItemData.fromJson(e)).toList();
    rightItems =
        (level['rightItems'] as List).map((e) => ItemData.fromJson(e)).toList();
    correctConnections =
        (level['connections'] as List)
            .map((e) => ConnectionData.fromJson(e))
            .toList();
    setTimer(level['timer'] ?? 30); // Timer set karo JSON ke hisaab se

    // Purane state ko saaf karo
    userConnections.clear();
    lineComponents.clear();
    removeAll(children.whereType<LineComponent>());
  }

  // Timer ko alag se set karne ka function
  void setTimer(int timerSeconds) {
    maxTime = timerSeconds.toDouble();
    remainingTime = maxTime; // Timer ko maxTime se reset karo
    isTimerRunning = true; // Timer ko phir se start karo
  }

  Future<void> _loadItems(List<ItemData> items, {required bool isLeft}) async {
    const double itemSize = 80;
    final double xPos = isLeft ? size.x * 0.25 : size.x * 0.75;
    final double startY = size.y * 0.4; // 40% height se shuru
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
      );

      add(component);
      itemComponents[item.id] = component;
      itemPositions[item.id] = component.center;
    }
  }

  void _onItemTap(int id) {
    final isLeft = _isLeftItem(id);
    final existingConnectionIndex = userConnections.indexWhere(
      (pair) => pair.$1 == id || pair.$2 == id,
    );

    if (existingConnectionIndex != -1) {
      print('Button tapped: Connection remove - Item $id');
      _removeConnection(existingConnectionIndex);
    } else if (selectedId == null) {
      print('Button tapped: Item selected - Item $id');
      selectedId = id;
      _highlightItem(id, true);
    } else {
      final isOtherLeft = _isLeftItem(selectedId!);

      if (isLeft == isOtherLeft) {
        print('Button tapped: Item chhod diya - Item $id (same side)');
        _highlightItem(selectedId!, false);
        selectedId = null;
        return;
      }

      final newPair = _pairKey(selectedId!, id);
      final exists = userConnections.any(
        (pair) => _pairKey(pair.$1, pair.$2) == newPair,
      );

      if (exists) {
        final idx = userConnections.indexWhere(
          (pair) => _pairKey(pair.$1, pair.$2) == newPair,
        );
        print(
          'Button tapped: remove old connection - Item $id with ${selectedId}',
        );
        _removeConnection(idx);
        _highlightItem(selectedId!, false);
        selectedId = null;
        return;
      }

      print('Button tapped: Item connect - Item $id with ${selectedId}');
      userConnections.add((selectedId!, id));
      final isCorrect = correctConnections.any(
        (conn) =>
            (conn.from == selectedId! && conn.to == id) ||
            (conn.from == id && conn.to == selectedId!),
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
      selectedId = null;

      if (userConnections.length == correctConnections.length) {
        _showResult();
      }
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
    print('Connection hata di: ${pair.$1} aur ${pair.$2} ke beech');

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
        correctConnections.map((c) => _pairKey(c.from, c.to)).toSet();
    final userPairs = userConnections.map((c) => _pairKey(c.$1, c.$2)).toSet();
    return userPairs.length == correctPairs.length &&
        userPairs.difference(correctPairs).isEmpty;
  }

  String _pairKey(int a, int b) {
    final sorted = [a, b]..sort();
    return '${sorted[0]}-${sorted[1]}';
  }

  void _showResult() {
    final isWin = checkWin();
    // Line colors ko lock karo final display ke liye
    for (final line in lineComponents) {
      line.isFinal = true;
    }
    overlays.add(isWin ? 'win' : 'lose');
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (isTimerRunning && userConnections.length < correctConnections.length) {
      remainingTime -= dt;
      if (remainingTime <= 0) {
        isTimerRunning = false;
        overlays.add('lose'); // Time khatam, lose overlay dikhao
      }
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // Level indicators ko alag function mein render karo
    renderLevelIndicators(canvas);

    // Progress bar ko render karo
    const double progressWidthMax = 200.0;
    final double progressWidth = (progressWidthMax * (remainingTime / maxTime))
        .clamp(0, progressWidthMax);
    final double centerX = (size.x - progressWidthMax) / 2;
    final progressBackgroundPaint =
        Paint()
          ..color = Colors.grey.withOpacity(0.5)
          ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(centerX, progressBarY, progressWidthMax, 10.0),
      progressBackgroundPaint,
    );

    Paint progressPaint;
    if (remainingTime > maxTime * 0.5) {
      progressPaint = Paint()..color = Colors.green;
    } else if (remainingTime > maxTime * 0.2) {
      progressPaint = Paint()..color = Colors.yellow;
    } else {
      progressPaint = Paint()..color = Colors.red;
    }
    progressPaint..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(centerX, progressBarY, progressWidth, 10.0),
      progressPaint,
    );

    // Connections ko render karo
    for (final line in lineComponents) {
      line.render(canvas);
    }
  }

  // Alag function for level indicators
  void renderLevelIndicators(Canvas canvas) {
    final double startX =
        (size.x - ((circleSize + circleGap) * totalLevels - circleGap)) / 2;
    final double levelY =
        progressBarY - circleSize - 10.0; // Progress bar ke upar

    for (int i = 0; i < totalLevels; i++) {
      final paint =
          Paint()
            ..style = PaintingStyle.fill
            ..color = (i == currentLevelIndex) ? Colors.green : Colors.grey;
      canvas.drawCircle(
        Offset(startX + i * (circleSize + circleGap), levelY),
        circleSize / 2,
        paint,
      );

      final textPainter = TextPainter(
        text: TextSpan(
          text: (i + 1).toString(),
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(
          startX + i * (circleSize + circleGap) - textPainter.width / 2,
          levelY - textPainter.height / 2,
        ),
      );
    }
  }

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    for (final line in lineComponents) {
      line.updatePositions(
        itemPositions[line.startId]!,
        itemPositions[line.endId]!,
      );
    }
  }
}

class TappableItem extends SpriteComponent with TapCallbacks {
  final int id;
  final void Function(int id) onTap;
  final Paint borderPaint =
      Paint()
        ..color = Colors.transparent
        ..strokeWidth = 5
        ..style = PaintingStyle.stroke;

  TappableItem({
    required this.id,
    required this.onTap,
    required super.sprite,
    required super.position,
    required super.size,
  }) {
    anchor = Anchor.center;
  }

  @override
  void onTapDown(TapDownEvent event) {
    onTap(id);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    canvas.drawRect(size.toRect(), borderPaint);
  }
}

class LineComponent extends ShapeComponent {
  final int startId;
  final int endId;
  final bool isCorrect;
  Vector2 start;
  Vector2 end;
  final MatchGame game;
  bool isFinal = false;

  LineComponent({
    required this.startId,
    required this.endId,
    required this.isCorrect,
    required this.game,
  }) : start = game.itemPositions[startId]!,
       end = game.itemPositions[endId]!,
       super(
         paint:
             Paint()
               ..strokeWidth = 5
               ..style = PaintingStyle.stroke,
       );

  @override
  void render(Canvas canvas) {
    paint.color =
        isFinal
            ? (isCorrect ? const Color(0xFF00FF00) : const Color(0xFFFF0000))
            : const Color(0xFF00FF00);
    canvas.drawLine(start.toOffset(), end.toOffset(), paint);
  }

  void updatePositions(Vector2 newStart, Vector2 newEnd) {
    start = newStart;
    end = newEnd;
  }
}

class ItemData {
  final int id;
  final String image;
  final String type;

  ItemData({required this.id, required this.image, required this.type});

  factory ItemData.fromJson(Map<String, dynamic> json) =>
      ItemData(id: json['id'], image: json['image'], type: json['type']);
}

class ConnectionData {
  final int from;
  final int to;

  ConnectionData({required this.from, required this.to});

  factory ConnectionData.fromJson(Map<String, dynamic> json) =>
      ConnectionData(from: json['from'], to: json['to']);
}

// Overlay Widgets
class WinOverlay extends StatelessWidget {
  final MatchGame game;

  const WinOverlay({required this.game});

  @override
  Widget build(BuildContext context) {
    final correctCount =
        game.userConnections.where((pair) {
          final pairKey = game._pairKey(pair.$1, pair.$2);
          final correctKey = game.correctConnections
              .map((c) => game._pairKey(c.from, c.to))
              .contains(pairKey);
          return correctKey;
        }).length;
    final totalConnections = game.correctConnections.length;

    return Center(
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.green[100]?.withOpacity(0.9),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Level Completed..',
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
            SizedBox(height: 10),
            Text(
              'Sahih: $correctCount/$totalConnections',
              style: TextStyle(fontSize: 18, color: Colors.green),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                game.overlays.remove('win');
                print('Button click: next level');
                game.currentLevelIndex++;
                game.userConnections.clear();
                game.lineComponents.clear();
                game.removeAll(game.children.whereType<LineComponent>());
                game.onLoad(); // Agla level load karo
              },
              child: Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }
}

class LoseOverlay extends StatelessWidget {
  final MatchGame game;

  const LoseOverlay({required this.game});

  @override
  Widget build(BuildContext context) {
    final correctCount =
        game.userConnections.where((pair) {
          final pairKey = game._pairKey(pair.$1, pair.$2);
          final correctKey = game.correctConnections
              .map((c) => game._pairKey(c.from, c.to))
              .contains(pairKey);
          return correctKey;
        }).length;
    final totalConnections = game.correctConnections.length;
    final wrongCount = totalConnections - correctCount;
    final isTimeUp = game.remainingTime <= 0; // Check if lose is due to time up

    return Center(
      child: Container(
        padding: const EdgeInsets.all(27.0),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 223, 205, 207),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isTimeUp ? 'Time\'s Up' : 'Wrong Connection',
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
            SizedBox(height: 12),
            Text(
              'Correct: $correctCount/$totalConnections',
              style: TextStyle(fontSize: 18, color: Colors.green),
            ),
            Text(
              'Wrong: $wrongCount',
              style: TextStyle(fontSize: 18, color: Colors.red),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                game.overlays.remove('lose');
                print('Button click: Current level restart');
                game.userConnections.clear();
                game.lineComponents.clear();
                game.removeAll(game.children.whereType<LineComponent>());
                game.remainingTime = game.maxTime; // Timer ko reset karo
                game.isTimerRunning = true; // Timer ko phir se start karo
                game.onLoad(); // Current level ko reload karo
              },
              child: Text('Restart'),
            ),
          ],
        ),
      ),
    );
  }
}

class CompleteOverlay extends StatelessWidget {
  final MatchGame game;

  const CompleteOverlay({required this.game});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(27.0),
        decoration: BoxDecoration(
          color: Colors.blue[100]?.withOpacity(0.9),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'All Levels Complete!',
              style: TextStyle(fontSize: 24, color: Colors.black),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                game.overlays.remove('complete');
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Homepage()),
                );
                print('Button click: Go to Home');
              },
              child: Text('Go to Home'),
            ),
          ],
        ),
      ),
    );
  }
}



// class MatchGame extends FlameGame {
//   late final List<ItemData> leftItems;
//   late final List<ItemData> rightItems;
//   late final List<ConnectionData> correctConnections;

//   final Map<int, TappableItem> itemComponents = {};
//   final Map<int, Vector2> itemPositions = {};
//   final List<(int, int)> userConnections = [];
//   final List<LineComponent> lineComponents = [];

//   int? selectedId;

//   @override
//   Future<void> onLoad() async {
//     await loadLevel();
//     await _loadItems(leftItems, isLeft: true);
//     await _loadItems(rightItems, isLeft: false);
//   }

//   Future<void> loadLevel() async {
//     final jsonString = await rootBundle.loadString('assets/levels.json');
//     final jsonData = json.decode(jsonString);
//     final level = jsonData['levels'][0];

//     leftItems = (level['leftItems'] as List)
//         .map((e) => ItemData.fromJson(e))
//         .toList();
//     rightItems = (level['rightItems'] as List)
//         .map((e) => ItemData.fromJson(e))
//         .toList();
//     correctConnections = (level['connections'] as List)
//         .map((e) => ConnectionData.fromJson(e))
//         .toList();
//   }

//   Future<void> _loadItems(List<ItemData> items, {required bool isLeft}) async {
//     final double spacing = size.y / (items.length + 1);
//     final double xPos = isLeft ? size.x * 0.25 : size.x * 0.75;
//     const double itemSize = 80;

//     for (int i = 0; i < items.length; i++) {
//       final item = items[i];
//       final sprite = await loadSprite(item.image);
//       final position = Vector2(xPos, spacing * (i + 1));

//       final component = TappableItem(
//         id: item.id,
//         onTap: _onItemTap,
//         sprite: sprite,
//         position: position,
//         size: Vector2.all(itemSize),
//       );

//       add(component);
//       itemComponents[item.id] = component;
//       itemPositions[item.id] = component.center;
//     }
//   }

//   void _onItemTap(int id) {
//     if (selectedId == null) {
//       selectedId = id;
//       _highlightItem(id, true);
//       return;
//     }

//     final newConnection = _pairKey(selectedId!, id);
//     final isLeftToRight = _isLeftItem(selectedId!) != _isLeftItem(id);

//     if (!isLeftToRight) {
//       _highlightItem(selectedId!, false);
//       selectedId = null;
//       return;
//     }

//     final existingIndex = userConnections.indexWhere((pair) =>
//         _pairKey(pair.$1, pair.$2) == newConnection);

//     if (existingIndex != -1) {
//       _removeConnection(existingIndex);
//       _highlightItem(selectedId!, false);
//       selectedId = null;
//       return;
//     }

//     // Remove any existing connection for the tapped items
//     int? removeIndex;
//     for (int i = 0; i < userConnections.length; i++) {
//       final pair = userConnections[i];
//       if (pair.$1 == selectedId! || pair.$2 == selectedId! ||
//           pair.$1 == id || pair.$2 == id) {
//         removeIndex = i;
//         break;
//       }
//     }
//     if (removeIndex != null) {
//       _removeConnection(removeIndex);
//     }

//     // Add new connection
//     userConnections.add((selectedId!, id));
//     final line = LineComponent(
//       start: itemPositions[selectedId!]!,
//       end: itemPositions[id]!,
//     );
//     lineComponents.add(line);
//     add(line);

//     _highlightItem(id, true);
//     Future.delayed(const Duration(milliseconds: 300), () {
//       _highlightItem(selectedId!, false);
//       _highlightItem(id, false);
//       selectedId = null;

//       if (checkWin()) {
//         overlays.add('win');
//       }
//     });
//   }

//   void _highlightItem(int id, bool highlight) {
//     final component = itemComponents[id];
//     if (component != null) {
//       component.borderPaint.color = highlight ? const Color(0xFF00FF00) : Colors.transparent;
//     }
//   }

//   void _removeConnection(int index) {
//     final line = lineComponents[index];
//     remove(line);
//     lineComponents.removeAt(index);
//     userConnections.removeAt(index);
//   }

//   bool _isLeftItem(int id) {
//     return leftItems.any((item) => item.id == id);
//   }

//   bool checkWin() {
//     final correctPairs = correctConnections
//         .map((c) => _pairKey(c.from, c.to))
//         .toSet();

//     final userPairs = userConnections
//         .map((c) => _pairKey(c.$1, c.$2))
//         .toSet();

//     return userPairs.length == correctPairs.length &&
//         userPairs.difference(correctPairs).isEmpty;
//   }

//   String _pairKey(int a, int b) {
//     final sorted = [a, b]..sort();
//     return '${sorted[0]}-${sorted[1]}';
//   }
// }

// class TappableItem extends SpriteComponent with TapCallbacks {
//   final int id;
//   final void Function(int id) onTap;
//   final Paint borderPaint = Paint()
//     ..color = Colors.transparent
//     ..strokeWidth = 5
//     ..style = PaintingStyle.stroke;

//   TappableItem({
//     required this.id,
//     required this.onTap,
//     required super.sprite,
//     required super.position,
//     required super.size,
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
//   final Vector2 start;
//   final Vector2 end;

//   LineComponent({required this.start, required this.end})
//       : super(paint: Paint()
//           ..color = const Color(0xFF00FF00)
//           ..strokeWidth = 5
//           ..style = PaintingStyle.stroke);

//   @override
//   void render(Canvas canvas) {
//     super.render(canvas);
//     canvas.drawLine(start.toOffset(), end.toOffset(), paint);
//   }
// }

// class ItemData {
//   final int id;
//   final String image;
//   final String type;

//   ItemData({required this.id, required this.image, required this.type});

//   factory ItemData.fromJson(Map<String, dynamic> json) => ItemData(
//         id: json['id'],
//         image: json['image'],
//         type: json['type'],
//       );
// }

// class ConnectionData {
//   final int from;
//   final int to;

//   ConnectionData({required this.from, required this.to});

//   factory ConnectionData.fromJson(Map<String, dynamic> json) => ConnectionData(
//         from: json['from'],
//         to: json['to'],
//       );
// }


