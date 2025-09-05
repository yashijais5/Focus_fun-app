import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:google_fonts/google_fonts.dart';

class CurvyPathTracingPage extends StatefulWidget {
  const CurvyPathTracingPage({super.key});

  @override
  _CurvyPathTracingPageState createState() => _CurvyPathTracingPageState();
}

class _CurvyPathTracingPageState extends State<CurvyPathTracingPage> {
  final List<Path Function(Size)> pathBuilders = [];
  int currentIndex = 0;
  List<Offset> tracedPoints = [];
  bool isCompleted = false;
  bool allDone = false;

  double progress = 0.0;
  late ConfettiController confettiController;

  @override
  void initState() {
    super.initState();
    confettiController =
        ConfettiController(duration: const Duration(seconds: 2));

    // Define scalable paths
    pathBuilders.add(_buildSineWavePath);
    pathBuilders.add(_buildCurvyArrowPath);
    pathBuilders.add(_buildSquigglyPath);
    pathBuilders.add(_buildBezierWavePath);
  }

  Path _buildSineWavePath(Size size) {
    Path path = Path();
    final width = size.width * 0.8;
    final height = size.height * 0.5;
    final dx = (size.width - width) / 2;

    path.moveTo(dx, height);
    for (double x = 0; x <= width; x += 5) {
      path.lineTo(dx + x, height + 40 * sin((2 * pi * x) / width));
    }
    return path;
  }

  Path _buildCurvyArrowPath(Size size) {
  Path path = Path();
  final w = size.width * 0.7;   // arrow length
  final h = size.height * 0.4;  // curve height
  final cx = size.width / 2;
  final cy = size.height / 2;

  // Start from left
  path.moveTo(cx - w / 2, cy);

  // Curvy path towards right
  path.cubicTo(
    cx - w / 4, cy - h, // control point 1
    cx + w / 4, cy + h, // control point 2
    cx + w / 2, cy,     // end point
  );

  // Add arrow head at the end
  final arrowSize = 12.0;
  path.lineTo(cx + w / 2 - arrowSize, cy - arrowSize);
  path.moveTo(cx + w / 2, cy);
  path.lineTo(cx + w / 2 - arrowSize, cy + arrowSize);

  return path;
}

  Path _buildSquigglyPath(Size size) {
    Path path = Path();
    final w = size.width * 0.8;
    final h = size.height * 0.3;
    final dx = (size.width - w) / 2;
    final cy = size.height / 2;

    path.moveTo(dx, cy);
    path.quadraticBezierTo(dx + w * 0.2, cy - h, dx + w * 0.4, cy);
    path.quadraticBezierTo(dx + w * 0.6, cy + h, dx + w * 0.8, cy);
    path.quadraticBezierTo(dx + w * 0.9, cy - h, dx + w, cy);
    return path;
  }

  Path _buildBezierWavePath(Size size) {
  Path path = Path();

  final w = size.width;
  final h = size.height * 0.2; // wave height
  final cy = size.height / 2;

  // Start from the left
  path.moveTo(0, cy);

  // First wave
  path.cubicTo(
    w * 0.25, cy - h, // control point 1
    w * 0.25, cy + h, // control point 2
    w * 0.5, cy,      // end point
  );

  // Second wave
  path.cubicTo(
    w * 0.75, cy - h, // control point 1
    w * 0.75, cy + h, // control point 2
    w * 1.0, cy,      // end point (right edge)
  );

  return path;
}

  @override
  void dispose() {
    confettiController.dispose();
    super.dispose();
  }

  /// ✅ Snap to nearest point on path with tolerance
  Offset? _getClosestPointOnPath(Path path, Offset touchPoint,
      {double tolerance = 20}) {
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

  /// ✅ Calculate path coverage
  double _calculateCoverage(Path path, List<Offset> tracedPoints,
      {double tolerance = 20}) {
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

  void _onPanEnd() {
    if (!isCompleted && progress < 0.8) {
      _showLosePopup();
    }
    tracedPoints.clear();
    setState(() {
      progress = 0;
    });
  }

  void _nextPath() {
    if (currentIndex < pathBuilders.length - 1) {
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

  void _previousPath() {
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

  /// ✅ Popup dialogs
  void _showWinPopup() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("🎉 Well done!"),
        content: const Text("You traced the path successfully!"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _nextPath();
            },
            child: const Text("Next"),
          ),
        ],
      ),
    );
  }

  void _showLosePopup() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("❌ Oops!"),
        content: const Text("Try again, you missed the path."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Retry"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (allDone) {
    return Scaffold(
      backgroundColor: Colors.lightBlue.shade50,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🎉 Congrats Text
            Text(
              "🎉 Congratulations! 🎉\nYou finished all paths!",
              style: GoogleFonts.comicNeue(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade800,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // 🎨 Cute mascot / emoji
            Text(
              "🌟🏆🌈",
              style: TextStyle(fontSize: 40),
            ),

            const SizedBox(height: 40),

            // 🎮 Buttons row
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 20,
              runSpacing: 15,
              children: [
                // 🏠 Home button
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                        context, '/home', (route) => false);
                  },
                  icon: const Icon(Icons.home, size: 28),
                  label: const Text("Home"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    textStyle: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                ),

                // 🔄 Restart button
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/game');
                  },
                  icon: const Icon(Icons.refresh, size: 28),
                  label: const Text("Restart"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    textStyle: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                ),

                // ⬅ Back button
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back, size: 28),
                  label: const Text("Back"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    textStyle: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

    return Scaffold(
      backgroundColor: Colors.lightBlue.shade50,
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        title: Text(
          "Trace Path ${currentIndex + 1} / ${pathBuilders.length}",
          style: GoogleFonts.comicNeue(
              fontWeight: FontWeight.bold, fontSize: 24, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              LinearProgressIndicator(
                value: progress,
                minHeight: 12,
                backgroundColor: Colors.grey.shade300,
                valueColor: AlwaysStoppedAnimation(Colors.green),
              ),
              const SizedBox(height: 16),

              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final path = pathBuilders[currentIndex](constraints.biggest);
                    return GestureDetector(
                      onPanUpdate: (details) =>
                          _onPanUpdate(details.localPosition, path),
                      onPanEnd: (_) => _onPanEnd(),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.blue.withOpacity(0.2),
                                blurRadius: 10,
                                offset: const Offset(0, 5)),
                          ],
                        ),
                        child: Stack(
                          children: [
                            CustomPaint(
                              size: Size.infinite,
                              painter: CurvyPathPainter(path, tracedPoints),
                            ),
                            CustomPaint(
                              size: Size.infinite,
                              painter: StartEndPainter(path),
                            ),
                            Align(
                              alignment: Alignment.topCenter,
                              child: ConfettiWidget(
                                confettiController: confettiController,
                                blastDirection: pi / 2,
                                numberOfParticles: 20,
                                gravity: 0.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CurvyPathPainter extends CustomPainter {
  final Path path;
  final List<Offset> tracedPoints;
  CurvyPathPainter(this.path, this.tracedPoints);

  @override
  void paint(Canvas canvas, Size size) {
    final outlinePaint = Paint()
      ..color = Colors.blue.shade700
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke;

    final tracePaint = Paint()
      ..color = Colors.orangeAccent
      ..strokeWidth = 7
      ..style = PaintingStyle.stroke;

    _drawDottedLine(canvas, path, outlinePaint);

    for (int i = 0; i < tracedPoints.length - 1; i++) {
      canvas.drawLine(tracedPoints[i], tracedPoints[i + 1], tracePaint);
    }
  }

  void _drawDottedLine(Canvas canvas, Path path, Paint paint) {
    const dashLength = 12.0;
    const gapLength = 8.0;
    for (final metric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < metric.length) {
        final segment = metric.extractPath(distance, distance + dashLength);
        canvas.drawPath(segment, paint);
        distance += dashLength + gapLength;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class StartEndPainter extends CustomPainter {
  final Path path;
  StartEndPainter(this.path);

  @override
  void paint(Canvas canvas, Size size) {
    final metrics = path.computeMetrics().toList();
    if (metrics.isEmpty) return;

    final firstMetric = metrics.first;
    final lastMetric = metrics.last;

    final start = firstMetric.getTangentForOffset(0)!.position;
    final end = lastMetric.getTangentForOffset(lastMetric.length)!.position;

    final startPaint = Paint()..color = Colors.green;
    final endPaint = Paint()..color = Colors.red;

    canvas.drawCircle(start, 12, startPaint);
    canvas.drawCircle(end, 12, endPaint);

    final textPainter1 = TextPainter(
        text: const TextSpan(
            text: "🏁", style: TextStyle(fontSize: 24)), textDirection: TextDirection.ltr)
      ..layout();
    textPainter1.paint(canvas, end - const Offset(12, 24));

    final textPainter2 = TextPainter(
        text: const TextSpan(
            text: "🚀", style: TextStyle(fontSize: 24)), textDirection: TextDirection.ltr)
      ..layout();
    textPainter2.paint(canvas, start - const Offset(12, 24));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
