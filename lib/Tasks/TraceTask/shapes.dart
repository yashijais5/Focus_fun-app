import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:google_fonts/google_fonts.dart';



class ShapeTracingPage extends StatefulWidget {
  const ShapeTracingPage({super.key});

  @override
  State<ShapeTracingPage> createState() => _ShapeTracingPageState();
}

class _ShapeTracingPageState extends State<ShapeTracingPage> {
  final List<String> shapes = [
    "circle",
    "square",
    "triangle",
    "rectangle",
    "star",
    "heart",
    "pentagon",
    "hexagon",
    "octagon",
    "diamond",
    "arrow",
    "moon",
    "cloud",
  ];

  int currentIndex = 0;
  List<Offset> tracedPoints = [];
  bool isCompleted = false;
  bool allDone = false;

  double progress = 0.0;
  late ConfettiController confettiController;

  @override
  void initState() {
    super.initState();
    confettiController = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    confettiController.dispose();
    super.dispose();
  }

  /// ✅ Build Path for each shape
  Path _buildShapePath(String shape, Size size) {
    final path = Path();
    final center = size.center(Offset.zero);

    switch (shape) {
      case "circle":
        path.addOval(Rect.fromCircle(center: center, radius: size.width * 0.3));
        break;
      case "square":
        path.addRect(Rect.fromCenter(center: center, width: size.width * 0.6, height: size.width * 0.6));
        break;
      case "triangle":
        path.moveTo(center.dx, size.height * 0.2);
        path.lineTo(size.width * 0.2, size.height * 0.8);
        path.lineTo(size.width * 0.8, size.height * 0.8);
        path.close();
        break;
      case "rectangle":
        path.addRect(Rect.fromCenter(center: center, width: size.width * 0.7, height: size.height * 0.5));
        break;
      case "star":
        _drawStar(path, center, size.width * 0.3, 5);
        break;
      case "heart":
        _drawHeart(path, center, size.width * 0.2);
        break;
      case "pentagon":
        _drawPolygon(path, center, size.width * 0.3, 5);
        break;
      case "hexagon":
        _drawPolygon(path, center, size.width * 0.3, 6);
        break;
      case "octagon":
        _drawPolygon(path, center, size.width * 0.3, 8);
        break;
      case "diamond":
        path.moveTo(center.dx, center.dy - size.width * 0.3);
        path.lineTo(center.dx - size.width * 0.2, center.dy);
        path.lineTo(center.dx, center.dy + size.width * 0.3);
        path.lineTo(center.dx + size.width * 0.2, center.dy);
        path.close();
        break;
      case "arrow":
        path.moveTo(center.dx - size.width * 0.3, center.dy);
        path.lineTo(center.dx + size.width * 0.15, center.dy);
        path.lineTo(center.dx + size.width * 0.15, center.dy - size.width * 0.15);
        path.lineTo(center.dx + size.width * 0.35, center.dy);
        path.lineTo(center.dx + size.width * 0.15, center.dy + size.width * 0.15);
        path.lineTo(center.dx + size.width * 0.15, center.dy);
        path.close();
        break;
      case "moon":
        path.addArc(Rect.fromCircle(center: center, radius: size.width * 0.3), -pi / 2, 2 * pi);
        path.addArc(Rect.fromCircle(center: Offset(center.dx + size.width * 0.1, center.dy), radius: size.width * 0.3), -pi / 2, 2 * pi);
        break;
      case "cloud":
        _drawCloud(path, center, size.width * 0.25);
        break;
    }

    return path;
  }

  /// ✅ Snap to nearest point
  Offset? _getClosestPointOnPath(Path path, Offset touchPoint, {double tolerance = 30}) {
    Offset? closestPoint;
    double minDistance = double.infinity;

    for (final metric in path.computeMetrics()) {
      for (double d = 0; d < metric.length; d += 5) {
        final tangent = metric.getTangentForOffset(d);
        if (tangent == null) continue;
        final position = tangent.position;
        final distance = (position - touchPoint).distance;
        if (distance < minDistance) {
          minDistance = distance;
          closestPoint = position;
        }
      }
    }
    return (minDistance <= tolerance) ? closestPoint : null;
  }

  /// ✅ Calculate coverage
  double _calculateCoverage(Path path, List<Offset> tracedPoints, {double tolerance = 20}) {
    final metrics = path.computeMetrics();
    double totalLength = 0;
    double coveredLength = 0;

    for (final metric in metrics) {
      totalLength += metric.length;

      for (double d = 0; d < metric.length; d += 5) {
        final tangent = metric.getTangentForOffset(d);
        if (tangent == null) continue;
        final position = tangent.position;

        for (final trace in tracedPoints) {
          if ((trace - position).distance <= tolerance) {
            coveredLength += 5;
            break;
          }
        }
      }
    }
    return totalLength == 0 ? 0 : coveredLength / totalLength;
  }

  void _onPanUpdate(Offset localPosition, Path path) {
    final snappedPoint = _getClosestPointOnPath(path, localPosition);

    if (snappedPoint != null) {
      tracedPoints.add(snappedPoint);

      final coverage = _calculateCoverage(path, tracedPoints);

      setState(() {
        progress = coverage;
      });

      if (coverage > 0.99 && !isCompleted) {
        setState(() {
          isCompleted = true;
          confettiController.play();
        });
        _showWinPopup();
      }
    }
  }

  void _onPanEnd(Path path) {
    if (!isCompleted && progress < 0.8) {
      _showTryAgainPopup();
    }
    tracedPoints.clear();
    setState(() {
      progress = 0;
    });
  }

  void _nextShape() {
    if (currentIndex < shapes.length - 1) {
      setState(() {
        currentIndex++;
        tracedPoints.clear();
        isCompleted = false;
        progress = 0;
      });
    } else {
      setState(() {
        allDone = true;
      });
    }
  }

  void _previousShape() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        tracedPoints.clear();
        isCompleted = false;
        allDone = false;
        progress = 0;
      });
    }
  }

  /// ✅ Popups
  void _showWinPopup() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.green.shade50,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        title: const Text("🎉 Yay! 🎉"),
        content: Text("You traced the ${shapes[currentIndex]}!"),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _nextShape();
              },
              child: Text(currentIndex == shapes.length - 1 ? "Finish 🎯" : "Next ➡️"),
            ),
          ),
        ],
      ),
    );
  }

  void _showTryAgainPopup() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.yellow.shade100,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        title: const Text("😅 Oopsie!"),
        content: const Text("Try tracing again, follow the dotted path!"),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Okay! 🎨"),
            ),
          ),
        ],
      ),
    );
  }

  /// ✅ Shape helpers
  void _drawPolygon(Path path, Offset center, double radius, int sides) {
    final angle = (2 * pi) / sides;
    path.moveTo(center.dx + radius * cos(0), center.dy + radius * sin(0));
    for (int i = 1; i <= sides; i++) {
      path.lineTo(center.dx + radius * cos(angle * i), center.dy + radius * sin(angle * i));
    }
    path.close();
  }

  void _drawStar(Path path, Offset center, double radius, int points) {
    double innerRadius = radius / 2.5;
    final angle = pi / points;
    for (int i = 0; i < points * 2; i++) {
      final r = (i % 2 == 0) ? radius : innerRadius;
      final x = center.dx + r * cos(i * angle);
      final y = center.dy + r * sin(i * angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
  }

  void _drawHeart(Path path, Offset center, double size) {
    path.moveTo(center.dx, center.dy + size / 2);
    path.cubicTo(center.dx - size * 2, center.dy - size, center.dx - size, center.dy - size * 2, center.dx, center.dy - size / 2);
    path.cubicTo(center.dx + size, center.dy - size * 2, center.dx + size * 2, center.dy - size, center.dx, center.dy + size / 2);
    path.close();
  }

  void _drawCloud(Path path, Offset center, double size) {
    path.addOval(Rect.fromCircle(center: Offset(center.dx - size, center.dy), radius: size / 1.5));
    path.addOval(Rect.fromCircle(center: Offset(center.dx, center.dy - size / 2), radius: size));
    path.addOval(Rect.fromCircle(center: Offset(center.dx + size, center.dy), radius: size / 1.5));
    path.addRect(Rect.fromLTWH(center.dx - size * 1.5, center.dy, size * 3, size));
  }

  @override
  Widget build(BuildContext context) {
    if (allDone) {
      return Scaffold(
        body: Center(
          child: Text("🎉 All shapes completed!", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        ),
      );
    }

    final currentShape = shapes[currentIndex];

    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(title: Text("Trace the ${currentShape[0].toUpperCase()}${currentShape.substring(1)}")),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(constraints.maxWidth, constraints.maxHeight * 0.7);
          final path = _buildShapePath(currentShape, size);

          return Column(
            children: [
              SizedBox(
                height: size.height,
                width: size.width,
                child: GestureDetector(
                  onPanUpdate: (details) {
                    final box = context.findRenderObject() as RenderBox;
                    final local = box.globalToLocal(details.globalPosition);
                    _onPanUpdate(local, path);
                  },
                  onPanEnd: (_) => _onPanEnd(path),
                  child: CustomPaint(
                    painter: ShapePainter(path, tracedPoints),
                    size: size,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              ConfettiWidget(confettiController: confettiController, blastDirection: pi / 2, numberOfParticles: 20, gravity: 0.3),
            ],
          );
        },
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(onPressed: _previousShape, child: const Text("⬅️ Previous")),
              ElevatedButton(onPressed: isCompleted ? _nextShape : null, child: Text(currentIndex == shapes.length - 1 ? "🎯 Finish" : "Next ➡️")),
            ],
          ),
        ),
      ),
    );
  }
}

class ShapePainter extends CustomPainter {
  final Path shapePath;
  final List<Offset> tracedPoints;
  ShapePainter(this.shapePath, this.tracedPoints);

  @override
  void paint(Canvas canvas, Size size) {
    final pathPaint = Paint()
      ..color = Colors.blue.shade600
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke;

    final tracePaint = Paint()
      ..color = Colors.orange
      ..strokeWidth = 7
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    _drawDottedLine(canvas, shapePath, pathPaint);

    if (tracedPoints.isNotEmpty) {
      final tracePath = Path()..moveTo(tracedPoints.first.dx, tracedPoints.first.dy);
      for (final p in tracedPoints.skip(1)) {
        tracePath.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(tracePath, tracePaint);
    }
  }

  void _drawDottedLine(Canvas canvas, Path path, Paint paint) {
    const dashLength = 12.0;
    const gapLength = 8.0;
    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final segment = metric.extractPath(distance, distance + dashLength);
        canvas.drawPath(segment, paint);
        distance += dashLength + gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(covariant ShapePainter oldDelegate) => true;
}



