import 'dart:math' as math;
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class DotShape {
  final String name;
  final List<Vector2> points;
  final List<List<int>> edges;

  const DotShape({required this.name, required this.points, required this.edges});
}

extension CenterShape on DotShape {
  DotShape centered(Vector2 canvasSize) {
    final minX = points.map((p) => p.x).reduce(math.min);
    final maxX = points.map((p) => p.x).reduce(math.max);
    final minY = points.map((p) => p.y).reduce(math.min);
    final maxY = points.map((p) => p.y).reduce(math.max);

    final shapeCenter = Vector2((minX + maxX) / 2, (minY + maxY) / 2);
    final canvasCenter = Vector2(canvasSize.x / 2, canvasSize.y / 2);

    final offset = canvasCenter - shapeCenter;

    return DotShape(
      name: name,
      points: points.map((p) => p + offset).toList(),
      edges: edges,
    );
  }
}

class ConnectTheDotsGame extends FlameGame with PanDetector {
  final VoidCallback onCompleted;
  ConnectTheDotsGame({required this.onCompleted});

  late List<DotShape> shapes;
  int currentShapeIndex = 0;

  SpriteComponent? background;
  Set<String> drawnEdges = {};
  Map<String, double> edgeProgress = {};
  int? _lastPoint;

  final Paint bgLinePaint = Paint()
    ..color = Colors.black54.withOpacity(0.25)
    ..strokeWidth = 3;

  final Paint doneLinePaint = Paint()
    ..color = Colors.blueAccent
    ..strokeWidth = 6
    ..strokeCap = StrokeCap.round;

  final double dotRadius = 14;
  final double snapDistance = 30;

  DotShape get shape => shapes[currentShapeIndex];

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    background = SpriteComponent()
      ..sprite = await loadSprite('background.png')
      ..size = size
      ..anchor = Anchor.topLeft
      ..position = Vector2.zero();
    add(background!);

    final originalShapes = [
      _startShape(),
      _houseShape(),
      _triangleShape(),
      _squareShape(),
      _pentagonShape(),
      _circleShape8(),
      _batShape(),
      _diamondShape(),
      _hexagonShape(),
      _octagonShape(),
      _arrowShape(),
      _heartShape(),
    ];

    shapes = originalShapes.map((s) => s.centered(size)).toList();
    drawnEdges.clear();
    edgeProgress.clear();
  }

  void nextShape() {
    currentShapeIndex = (currentShapeIndex + 1) % shapes.length;
    resetShapeState();
  }

  void resetShapeState() {
    drawnEdges.clear();
    edgeProgress.clear();
    _lastPoint = null;
  }

  @override
  void update(double dt) {
    super.update(dt);
    for (var key in drawnEdges) {
      edgeProgress[key] = (edgeProgress[key] ?? 0) + dt * 15; // Speed up the drawing
      if (edgeProgress[key]! > 1) edgeProgress[key] = 1;
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);

    // Draw background lines
    for (final e in shape.edges) {
      final p1 = shape.points[e[0]];
      final p2 = shape.points[e[1]];
      canvas.drawLine(Offset(p1.x, p1.y), Offset(p2.x, p2.y), bgLinePaint);
    }

    // Draw drawn edges with progress
    for (final key in drawnEdges) {
      final parts = key.split('-');
      final a = int.parse(parts[0]);
      final b = int.parse(parts[1]);
      final p1 = shape.points[a];
      final p2 = shape.points[b];
      final t = edgeProgress[key] ?? 0;

      final current = Offset(
        p1.x + (p2.x - p1.x) * t,
        p1.y + (p2.y - p1.y) * t,
      );

      canvas.drawLine(Offset(p1.x, p1.y), current, doneLinePaint);
    }

    // Draw dots with glow effect
    for (var p in shape.points) {
      final gradient = RadialGradient(
        colors: [Colors.pinkAccent, Colors.deepPurpleAccent],
      ).createShader(Rect.fromCircle(center: Offset(p.x, p.y), radius: dotRadius * 1.5));

      final dotPaint = Paint()..shader = gradient;
      canvas.drawCircle(Offset(p.x, p.y), dotRadius, dotPaint);

      final glowPaint = Paint()
        ..color = Colors.white.withOpacity(0.4)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
      canvas.drawCircle(Offset(p.x, p.y), dotRadius * 1, glowPaint);
    }

    // Draw shape name
    TextPaint(
      style: const TextStyle(
        fontSize: 22,
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
    ).render(
      canvas,
      shape.name,
      Vector2(size.x / 2 - shape.name.length * 6, 150),
    );
  }

 @override
  void onPanStart(DragStartInfo info) {
    // Detect the nearest point where the click started
    _lastPoint = _nearestPoint(info.eventPosition.global);
    if (_lastPoint != null) {
      // Start drawing immediately when the user clicks on a dot
      final current = _nearestPoint(info.eventPosition.global);
      if (current != null) {
        _lastPoint = current;
      }
    }
  }

  @override
  void onPanUpdate(DragUpdateInfo info) {
    // If a point was previously selected, immediately draw the line to the next point on click
    if (_lastPoint != null) {
      final current = _nearestPoint(info.eventPosition.global);
      if (current != null && current != _lastPoint) {
        if (_isAllowedEdge(_lastPoint!, current)) {
          final key = _edgeKey(_lastPoint!, current);
          drawnEdges.add(key);
          edgeProgress[key] = 1; // Immediately complete the edge
          _lastPoint = current;

          // Check if the shape is complete
          if (drawnEdges.length == shape.edges.length) {
            onCompleted();
              // Move to next shape automatically
          }
        }
      }
    }
  }

  @override
  void onPanEnd(DragEndInfo info) {
    // End the current click or drag event
    _lastPoint = null;
  }

  // Helper function to detect the nearest dot based on click position
  int? _nearestPoint(Vector2 pos) {
    var best = -1;
    var bestDist = double.infinity;
    for (var i = 0; i < shape.points.length; i++) {
      final d = shape.points[i].distanceTo(pos);
      if (d < bestDist) {
        bestDist = d;
        best = i;
      }
    }
    return bestDist <= snapDistance ? best : null;
  }

  bool _isAllowedEdge(int a, int b) {
    for (final e in shape.edges) {
      if ((e[0] == a && e[1] == b) || (e[0] == b && e[1] == a)) {
        return true;
      }
    }
    return false;
  }

  String _edgeKey(int a, int b) => a < b ? '$a-$b' : '$b-$a';

  // --- Shape Definitions ---

  DotShape _startShape() => DotShape(
    name: 'Start',
    points: [
      Vector2(150, 300),
      Vector2(290, 300),
    ],
    edges: [
      [0, 1],
    ],
  );

  DotShape _houseShape() => DotShape(
    name: 'House',
    points: [
      Vector2(120, 420),
      Vector2(320, 420),
      Vector2(320, 280),
      Vector2(120, 280),
      Vector2(220, 200),
    ],
    edges: [
      [0, 1],
      [1, 2],
      [2, 3],
      [3, 0],
      [3, 4],
      [4, 2],
    ],
  );

  DotShape _triangleShape() => DotShape(
    name: 'Triangle',
    points: [
      Vector2(220, 220),
      Vector2(120, 420),
      Vector2(320, 420),
    ],
    edges: [
      [0, 1],
      [1, 2],
      [2, 0],
    ],
  );

  DotShape _squareShape() => DotShape(
    name: 'Square',
    points: [
      Vector2(140, 360),
      Vector2(300, 360),
      Vector2(300, 220),
      Vector2(140, 220),
    ],
    edges: [
      [0, 1],
      [1, 2],
      [2, 3],
      [3, 0],
    ],
  );

  DotShape _pentagonShape() => DotShape(
    name: 'Pentagon',
    points: [
      Vector2(220, 180),
      Vector2(320, 250),
      Vector2(280, 360),
      Vector2(160, 360),
      Vector2(120, 250),
    ],
    edges: [
      [0, 1],
      [1, 2],
      [2, 3],
      [3, 4],
      [4, 0],
    ],
  );

  DotShape _circleShape8() {
    final c = Vector2(220, 300);
    final r = 110.0;
    final pts = <Vector2>[];
    for (int i = 0; i < 8; i++) {
      final t = i * math.pi / 4;
      pts.add(Vector2(c.x + r * math.cos(t), c.y + r * math.sin(t)));
    }
    final edges = List<List<int>>.generate(8, (i) => [i, (i + 1) % 8]);
    return DotShape(name: 'Circle', points: pts, edges: edges);
  }

DotShape _batShape() => DotShape(
  name: 'Bat',
  points: [
    Vector2(100, 150), // 0: Left wing tip
    Vector2(140, 100), // 1: Left upper wing
    Vector2(180, 120), // 2: Left wing inner
    Vector2(220, 70),  // 3: Left ear
    Vector2(260, 120), // 4: Head top
    Vector2(300, 70),  // 5: Right ear
    Vector2(340, 120), // 6: Right wing inner
    Vector2(380, 100), // 7: Right upper wing
    Vector2(420, 150), // 8: Right wing tip
    Vector2(280, 180), // 9: Bottom head
    Vector2(200, 180), // 10: Bottom left wing
    Vector2(320, 180), // 11: Bottom right wing
  ],
  edges: [
    [0, 1],
    [1, 2],
    [2, 3],
    [3, 4],
    [4, 5],
    [5, 6],
    [6, 7],
    [7, 8],
    [8, 11],
    [11, 9],
    [9, 10],
    [10, 0],
    [4, 9],  // Head bottom connection
  ],
);
  DotShape _diamondShape() => DotShape(
    name: 'Diamond',
    points: [
      Vector2(220, 150),
      Vector2(300, 300),
      Vector2(220, 450),
      Vector2(140, 300),
    ],
    edges: [
      [0, 1],
      [1, 2],
      [2, 3],
      [3, 0],
    ],
  );

  DotShape _hexagonShape() {
    final c = Vector2(220, 300);
    final r = 100.0;
    final pts = <Vector2>[];
    for (int i = 0; i < 6; i++) {
      final t = i * math.pi / 3;
      pts.add(Vector2(c.x + r * math.cos(t), c.y + r * math.sin(t)));
    }
    final edges = List<List<int>>.generate(6, (i) => [i, (i + 1) % 6]);
    return DotShape(name: 'Hexagon', points: pts, edges: edges);
  }

  DotShape _octagonShape() {
    final c = Vector2(220, 300);
    final r = 90.0;
    final pts = <Vector2>[];
    for (int i = 0; i < 8; i++) {
      final t = i * math.pi / 4;
      pts.add(Vector2(c.x + r * math.cos(t), c.y + r * math.sin(t)));
    }
    final edges = List<List<int>>.generate(8, (i) => [i, (i + 1) % 8]);
    return DotShape(name: 'Octagon', points: pts, edges: edges);
  }

    DotShape _arrowShape() => DotShape(
        name: 'Arrow',
        points: [
          Vector2(220, 180), // top
          Vector2(150, 260), // left wing
          Vector2(190, 260), // left base
          Vector2(190, 380), // bottom left
          Vector2(250, 380), // bottom right
          Vector2(250, 260), // right base
          Vector2(290, 260), // right wing
        ],
        edges: [
          [0, 1],
          [1, 2],
          [2, 3],
          [3, 4],
          [4, 5],
          [5, 6],
          [6, 0],
          [2, 5],
        ],
      );

  DotShape _heartShape() => DotShape(
    name: 'Heart',
    points: [
      Vector2(220, 350),
      Vector2(150, 280),
      Vector2(180, 200),
      Vector2(220, 240),
      Vector2(260, 200),
      Vector2(290, 280),
    ],
    edges: [
      [0, 1],
      [1, 2],
      [2, 3],
      [3, 4],
      [4, 5],
      [5, 0],
    ],
  );
}