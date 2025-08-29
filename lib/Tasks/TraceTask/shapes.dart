import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:google_fonts/google_fonts.dart';

class ShapeTracingPage extends StatefulWidget {
  const ShapeTracingPage({super.key});

  @override
  _ShapeTracingPageState createState() => _ShapeTracingPageState();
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

  late ConfettiController confettiController;

  @override
  void initState() {
    super.initState();
    confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    confettiController.dispose();
    super.dispose();
  }

 
   void _onPanUpdate(Offset localPosition) {
    tracedPoints.add(localPosition);

    // Count how many traced points are near the shape
    int insideCount = 0;
    for (final point in tracedPoints) {
      if (_isPointNearShape(point)) {
        insideCount++;
      }
    }

    // ✅ Check if 98% of traced points are inside the shape
    if (!isCompleted &&
        tracedPoints.isNotEmpty &&
        insideCount / tracedPoints.length >= 0.98) {
      setState(() {
        isCompleted = true;
        confettiController.play();
      });
      _showWinPopup();
    } else {
      setState(() {});
    }
  }

  void _onPanEnd() {
    if (isCompleted) return; // already won

    // If too many points are outside → show friendly popup
    int insideCount = 0;
    for (final point in tracedPoints) {
      if (_isPointNearShape(point)) {
        insideCount++;
      }
    }

    if (insideCount < tracedPoints.length * 0.3 && tracedPoints.isNotEmpty) {
      _showTryAgainPopup();
    }

    tracedPoints.clear();
    setState(() {});
  }

  void _showWinPopup() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.green.shade50,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        title: Text(
          "🎉 Yay! 🎉",
          style: GoogleFonts.comicNeue(
            fontWeight: FontWeight.bold,
            fontSize: 28,
            color: Colors.green.shade800,
          ),
          textAlign: TextAlign.center,
        ),
        content: Text(
          "Awesome tracing!\nYou completed the ${shapes[currentIndex]} 🎨✨",
          textAlign: TextAlign.center,
          style: GoogleFonts.comicNeue(fontSize: 22, color: Colors.purple),
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {
                Navigator.pop(context);
                _nextShape();
              },
              child: Text(
                currentIndex == shapes.length - 1 ? "Finish 🎯" : "Next ➡️",
                style: GoogleFonts.comicNeue(
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  bool _isPointNearShape(Offset point) {
    final path = Path();
    final size = MediaQuery.of(context).size;
    final center = size.center(Offset.zero);

    switch (shapes[currentIndex].toLowerCase()) {
      case "circle":
        path.addOval(Rect.fromCircle(center: center, radius: size.width / 3));
        break;
      case "square":
        path.addRect(Rect.fromCenter(
            center: center, width: size.width / 2, height: size.width / 2));
        break;
      case "triangle":
        path.moveTo(center.dx, size.height / 4);
        path.lineTo(size.width / 4, size.height * 3 / 4);
        path.lineTo(size.width * 3 / 4, size.height * 3 / 4);
        path.close();
        break;
      case "rectangle":
        path.addRect(Rect.fromCenter(
            center: center, width: size.width / 1.5, height: size.height / 2));
        break;
      case "star":
        _drawStar(path, center, size.width / 3, 5);
        break;
      case "heart":
        _drawHeart(path, center, size.width / 4);
        break;
      case "pentagon":
        _drawPolygon(path, center, size.width / 3, 5);
        break;
      case "hexagon":
        _drawPolygon(path, center, size.width / 3, 6);
        break;
      case "octagon":
        _drawPolygon(path, center, size.width / 3, 8);
        break;
      case "diamond":
        path.moveTo(center.dx, center.dy - size.width / 3);
        path.lineTo(center.dx - size.width / 4, center.dy);
        path.lineTo(center.dx, center.dy + size.width / 3);
        path.lineTo(center.dx + size.width / 4, center.dy);
        path.close();
        break;
      case "arrow":
        path.moveTo(center.dx - size.width / 4, center.dy);
        path.lineTo(center.dx + size.width / 8, center.dy);
        path.lineTo(center.dx + size.width / 8, center.dy - size.width / 6);
        path.lineTo(center.dx + size.width / 3, center.dy);
        path.lineTo(center.dx + size.width / 8, center.dy + size.width / 6);
        path.lineTo(center.dx + size.width / 8, center.dy);
        path.lineTo(center.dx - size.width / 4, center.dy);
        break;
      case "moon":
        path.addOval(Rect.fromCircle(center: center, radius: size.width / 3));
        path.addOval(Rect.fromCircle(
            center: Offset(center.dx + size.width / 8, center.dy),
            radius: size.width / 3));
        break;
      case "cloud":
        _drawCloud(path, center, size.width / 4);
        break;
      default:
        break;
    }

    // Inflate path a little so kids don’t need pixel-perfect tracing
    return path.contains(point.translate(-50, -150));
  }

  void _showTryAgainPopup() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.yellow.shade100,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        title: Text(
          "😅 Oopsie!",
          style: GoogleFonts.comicNeue(
            fontWeight: FontWeight.bold,
            fontSize: 28,
            color: Colors.redAccent,
          ),
          textAlign: TextAlign.center,
        ),
        content: Text(
          "Try tracing the shape again!\nFollow the dotted line ✨",
          textAlign: TextAlign.center,
          style: GoogleFonts.comicNeue(fontSize: 22, color: Colors.purple),
        ),
        actions: [
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: Text(
                "Okay! 🎨",
                style: GoogleFonts.comicNeue(
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _nextShape() {
    if (currentIndex < shapes.length - 1) {
      setState(() {
        currentIndex++;
        tracedPoints.clear();
        isCompleted = false;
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
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (allDone) {
      return Scaffold(
        backgroundColor: Colors.pink.shade50,
        appBar: AppBar(
          backgroundColor: Colors.purple,
          centerTitle: true,
          title: Text(
            "Trace the Shapes",
            style: GoogleFonts.comicNeue(
              fontWeight: FontWeight.bold,
              fontSize: 26,
              color: Colors.white,
            ),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "🎉 Congratulations! 🎉\nYou completed all shapes!",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.comicNeue(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade800,
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28, vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.home, size: 28, color: Colors.white),
                  label: Text(
                    "Back to Menu",
                    style: GoogleFonts.comicNeue(
                        fontSize: 22, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final currentShape = shapes[currentIndex];

    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.purple,
        centerTitle: true,
        title: Text(
          "Trace the ${currentShape[0].toUpperCase()}${currentShape.substring(1)}",
          style: GoogleFonts.comicNeue(
            fontWeight: FontWeight.bold,
            fontSize: 26,
            color: Colors.white,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: GestureDetector(
                  onPanUpdate: (details) => _onPanUpdate(details.localPosition),
                  onPanEnd: (_) => _onPanEnd(),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purple.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        CustomPaint(
                          size: Size.infinite,
                          painter: ShapePainter(currentShape, tracedPoints),
                        ),
                        Align(
                          alignment: Alignment.topCenter,
                          child: ConfettiWidget(
                            confettiController: confettiController,
                            blastDirection: pi / 2,
                            numberOfParticles: 20,
                            gravity: 0.3,
                            shouldLoop: false,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                    ),
                    onPressed: currentIndex > 0 ? _previousShape : null,
                    icon: const Icon(Icons.arrow_back,
                        size: 24, color: Colors.white),
                    label: Text(
                      "Previous",
                      style: GoogleFonts.comicNeue(
                          fontSize: 20, color: Colors.white),
                    ),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                    ),
                    onPressed: isCompleted ? _nextShape : null,
                    icon: Icon(
                      currentIndex == shapes.length - 1
                          ? Icons.flag
                          : Icons.arrow_forward,
                      size: 24,
                      color: Colors.white,
                    ),
                    label: Text(
                      currentIndex == shapes.length - 1 ? "Finish" : "Next",
                      style: GoogleFonts.comicNeue(
                          fontSize: 20, color: Colors.white),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  // Helpers
  void _drawPolygon(Path path, Offset center, double radius, int sides) {
    final angle = (2 * pi) / sides;
    path.moveTo(center.dx + radius * cos(0), center.dy + radius * sin(0));
    for (int i = 1; i <= sides; i++) {
      path.lineTo(center.dx + radius * cos(angle * i),
          center.dy + radius * sin(angle * i));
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
    path.cubicTo(center.dx - size * 2, center.dy - size,
        center.dx - size, center.dy - size * 2,
        center.dx, center.dy - size / 2);
    path.cubicTo(center.dx + size, center.dy - size * 2,
        center.dx + size * 2, center.dy - size,
        center.dx, center.dy + size / 2);
    path.close();
  }

  void _drawCloud(Path path, Offset center, double size) {
    path.addOval(Rect.fromCircle(
        center: Offset(center.dx - size, center.dy), radius: size / 1.5));
    path.addOval(Rect.fromCircle(
        center: Offset(center.dx, center.dy - size / 2), radius: size));
    path.addOval(Rect.fromCircle(
        center: Offset(center.dx + size, center.dy), radius: size / 1.5));
    path.addRect(Rect.fromLTWH(
        center.dx - size * 1.5, center.dy, size * 3, size));
  }
}

class ShapePainter extends CustomPainter {
  final String shape;
  final List<Offset> tracedPoints;
  ShapePainter(this.shape, this.tracedPoints);

  @override
  void paint(Canvas canvas, Size size) {
    final pathPaint = Paint()
      ..color = Colors.blue.shade700
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final tracePaint = Paint()
      ..color = Colors.orangeAccent
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    Path path = Path();
    final center = size.center(Offset.zero);

    switch (shape.toLowerCase()) {
      case "circle":
        path.addOval(Rect.fromCircle(center: center, radius: size.width / 3));
        break;
      case "square":
        path.addRect(Rect.fromCenter(
            center: center, width: size.width / 2, height: size.width / 2));
        break;
      case "triangle":
        path.moveTo(center.dx, size.height / 4);
        path.lineTo(size.width / 4, size.height * 3 / 4);
        path.lineTo(size.width * 3 / 4, size.height * 3 / 4);
        path.close();
        break;
      case "rectangle":
        path.addRect(Rect.fromCenter(
            center: center, width: size.width / 1.5, height: size.height / 2));
        break;
      case "star":
        _drawStar(path, center, size.width / 3, 5);
        break;
      case "heart":
        _drawHeart(path, center, size.width / 4);
        break;
      case "pentagon":
        _drawPolygon(path, center, size.width / 3, 5);
        break;
      case "hexagon":
        _drawPolygon(path, center, size.width / 3, 6);
        break;
      case "octagon":
        _drawPolygon(path, center, size.width / 3, 8);
        break;
      case "diamond":
        path.moveTo(center.dx, center.dy - size.width / 3);
        path.lineTo(center.dx - size.width / 4, center.dy);
        path.lineTo(center.dx, center.dy + size.width / 3);
        path.lineTo(center.dx + size.width / 4, center.dy);
        path.close();
        break;
      case "arrow":
        path.moveTo(center.dx - size.width / 4, center.dy);
        path.lineTo(center.dx + size.width / 8, center.dy);
        path.lineTo(center.dx + size.width / 8, center.dy - size.width / 6);
        path.lineTo(center.dx + size.width / 3, center.dy);
        path.lineTo(center.dx + size.width / 8, center.dy + size.width / 6);
        path.lineTo(center.dx + size.width / 8, center.dy);
        path.lineTo(center.dx - size.width / 4, center.dy);
        break;
      case "moon":
        path.addOval(Rect.fromCircle(center: center, radius: size.width / 3));
        path.addOval(Rect.fromCircle(
            center: Offset(center.dx + size.width / 8, center.dy),
            radius: size.width / 3));
        break;
      case "cloud":
        _drawCloud(path, center, size.width / 4);
        break;
      default:
        break;
    }

    // Draw the dotted path
    _drawDottedLine(canvas, path, pathPaint);

    // Draw user traced points as orange line
    if (tracedPoints.isNotEmpty) {
      for (int i = 0; i < tracedPoints.length - 1; i++) {
        canvas.drawLine(tracedPoints[i], tracedPoints[i + 1], tracePaint);
      }
    }
  }

  void _drawPolygon(Path path, Offset center, double radius, int sides) {
    final angle = (2 * pi) / sides;
    path.moveTo(center.dx + radius * cos(0), center.dy + radius * sin(0));
    for (int i = 1; i <= sides; i++) {
      path.lineTo(center.dx + radius * cos(angle * i),
          center.dy + radius * sin(angle * i));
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

  void _drawDottedLine(Canvas canvas, Path path, Paint paint) {
    const dashLength = 15.0;
    const gapLength = 10.0;
    for (var metric in path.computeMetrics()) {
      double distance = 0.0;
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


