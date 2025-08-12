

//import 'dart:math';
import 'dart:math';
//import 'dart:typed_data';
//import 'dart:ui' as ui;
import 'package:flutter/material.dart';
//import 'package:dashed_path/dashed_path.dart';
//import 'package:flutter/services.dart';
//import 'package:path_drawing/path_drawing.dart';
import 'package:focus_fun_app/screens/game_selction.dart';



class TracePathPage extends StatefulWidget {
  @override
  _TracePathPageState createState() => _TracePathPageState();
}

class _TracePathPageState extends State<TracePathPage> {
  final List<Path> paths = [];
  final List<List<Offset>> pathPointsList = [];
  final Set<int> tracedPoints = {};
  int currentPathIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  void _generatePaths(Size size) {
    if (paths.isNotEmpty) return; // Prevent regeneration

    final double w = size.width;
    final double h = size.height;

    List<Path> newPaths = [
      Path()
        ..moveTo(w * 0.1, h * 0.5)
        ..quadraticBezierTo(w * 0.3, h * 0.3, w * 0.5, h * 0.5)
        ..quadraticBezierTo(w * 0.7, h * 0.7, w * 0.9, h * 0.5),

      Path()
        ..moveTo(w * 0.1, h * 0.6)
        ..cubicTo(w * 0.3, h * 0.2, w * 0.7, h * 1.0, w * 0.9, h * 0.6),

      Path()
        ..moveTo(w * 0.1, h * 0.7)
        ..lineTo(w * 0.5, h * 0.9)
        ..lineTo(w * 0.9, h * 0.7)
    ];

    paths.addAll(newPaths);

    for (var path in newPaths) {
      final points = <Offset>[];
      for (final metric in path.computeMetrics()) {
        for (double i = 0; i < metric.length; i += 5) {
          final pos = metric.getTangentForOffset(i)!.position;
          points.add(pos);
        }
      }
      pathPointsList.add(points);
    }
  }

  void _handleTouch(Offset touchPos) {
    final points = pathPointsList[currentPathIndex];
    bool touched = false;

    for (int i = 0; i < points.length; i++) {
      if ((touchPos - points[i]).distance < 15) {
        tracedPoints.add(i);
        touched = true;
      }
    }

    if (touched && tracedPoints.length > points.length * 0.90) {
      setState(() {
        currentPathIndex++;
        if (currentPathIndex >= paths.length) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => GameSelectionPage()),
          );
        } else {
          tracedPoints.clear();
        }
      });
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: LayoutBuilder(
        builder: (context, constraints) {
          _generatePaths(Size(constraints.maxWidth, constraints.maxHeight));

          return GestureDetector(
            onPanUpdate: (details) => _handleTouch(details.localPosition),
            onTapDown: (details) => _handleTouch(details.localPosition),
            child: Stack(
              children: [
                CustomPaint(
                  size: Size.infinite,
                  painter: PathPainter(
                    path: paths[currentPathIndex],
                    points: pathPointsList[currentPathIndex],
                    tracedPoints: tracedPoints,
                  ),
                ),
                if (tracedPoints.isEmpty)
                  Positioned(
                    left: 30,
                    top: 60,
                    child: Column(
                      children: const [
                        Text("👇", style: TextStyle(fontSize: 32, color: Colors.white)),
                        SizedBox(height: 10),
                        Text("Trace the path!", style: TextStyle(color: Colors.white, fontSize: 20)),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class PathPainter extends CustomPainter {
  final Path path;
  final List<Offset> points;
  final Set<int> tracedPoints;

  PathPainter({required this.path, required this.points, required this.tracedPoints});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final tracedPaint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    _drawDashedPath(canvas, path, paint);

    final tracedPath = Path();
    bool started = false;
    for (int i in tracedPoints) {
      if (i < points.length) {
        if (!started) {
          tracedPath.moveTo(points[i].dx, points[i].dy);
          started = true;
        } else {
          tracedPath.lineTo(points[i].dx, points[i].dy);
        }
      }
    }
    canvas.drawPath(tracedPath, tracedPaint);
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    const dashWidth = 6;
    const dashSpace = 4;
    final dashed = Path();

    for (final metric in path.computeMetrics()) {
      double dist = 0.0;
      while (dist < metric.length) {
        final next = min(dashWidth, metric.length - dist);
        dashed.addPath(metric.extractPath(dist, dist + next), Offset.zero);
        dist += dashWidth + dashSpace;
      }
    }

    canvas.drawPath(dashed, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}



// class NextPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Center(
//         child: Text(
//           "✅ You did it!",
//           style: TextStyle(color: Colors.white, fontSize: 24),
//         ),
//       ),
//     );
//   }
// }






// // class TracePathPage extends StatefulWidget {
// //   @override
// //   _TracePathPageState createState() => _TracePathPageState();
// // }

// // class _TracePathPageState extends State<TracePathPage> with SingleTickerProviderStateMixin {
// //   final Path path = Path();
// //   final List<Offset> pathPoints = [];
// //   final Set<int> tracedPoints = {};
// //   bool hasTouched = false;

// //   late AnimationController _animationController;
// //   late Animation<double> _animation;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _animationController = AnimationController(
// //       vsync: this,
// //       duration: Duration(seconds: 4),
// //     )..repeat();

// //     _animation = Tween<double>(begin: 0, end: 1).animate(_animationController);
// //   }

// //   @override
// //   void dispose() {
// //     _animationController.dispose();
// //     super.dispose();
// //   }

// //   void _generateCustomPath(Size size) {
// //     path.reset();
// //     final double w = size.width;
// //     final double h = size.height;

// //     final shape = Random().nextInt(6);

// //     switch (shape) {
// //       case 0:
// //         path.moveTo(w * 0.1, h * 0.5);
// //         path.lineTo(w * 0.3, h * 0.5);
// //         path.quadraticBezierTo(w * 0.4, h * 0.4, w * 0.5, h * 0.5);
// //         path.lineTo(w * 0.9, h * 0.5);
// //         break;
// //       case 1:
// //         path.moveTo(w * 0.1, h * 0.5);
// //         path.quadraticBezierTo(w * 0.3, h * 0.2, w * 0.5, h * 0.5);
// //         path.quadraticBezierTo(w * 0.7, h * 0.8, w * 0.9, h * 0.5);
// //         break;
// //       case 2:
// //         path.moveTo(w * 0.1, h * 0.6);
// //         path.lineTo(w * 0.3, h * 0.4);
// //         path.lineTo(w * 0.5, h * 0.6);
// //         path.lineTo(w * 0.7, h * 0.4);
// //         path.lineTo(w * 0.9, h * 0.6);
// //         break;
// //       case 3:
// //         path.moveTo(w * 0.1, h * 0.5);
// //         path.quadraticBezierTo(w * 0.2, h * 0.3, w * 0.3, h * 0.5);
// //         path.quadraticBezierTo(w * 0.4, h * 0.7, w * 0.5, h * 0.5);
// //         path.quadraticBezierTo(w * 0.6, h * 0.3, w * 0.7, h * 0.5);
// //         path.quadraticBezierTo(w * 0.8, h * 0.7, w * 0.9, h * 0.5);
// //         break;
// //       case 4:
// //         path.moveTo(w * 0.1, h * 0.5);
// //         path.cubicTo(w * 0.3, h * 0.3, w * 0.3, h * 0.7, w * 0.5, h * 0.5);
// //         path.cubicTo(w * 0.7, h * 0.3, w * 0.7, h * 0.7, w * 0.9, h * 0.5);
// //         break;
// //       case 5:
// //         path.moveTo(w * 0.1, h * 0.6);
// //         path.quadraticBezierTo(w * 0.25, h * 0.2, w * 0.4, h * 0.5);
// //         path.quadraticBezierTo(w * 0.55, h * 0.8, w * 0.7, h * 0.4);
// //         path.quadraticBezierTo(w * 0.8, h * 0.2, w * 0.9, h * 0.5);
// //         break;
// //     }

// //     pathPoints.clear();
// //     for (final metric in path.computeMetrics()) {
// //       for (double i = 0; i < metric.length; i += 5) {
// //         final pos = metric.getTangentForOffset(i)!.position;
// //         pathPoints.add(pos);
// //       }
// //     }
// //   }

// //   void _handleTouch(Offset touchPos) {
// //     bool touchedPath = false;

// //     for (int i = 0; i < pathPoints.length; i++) {
// //       if ((touchPos - pathPoints[i]).distance < 15) {
// //         tracedPoints.add(i);
// //         touchedPath = true;
// //       }
// //     }

// //     if (touchedPath && !hasTouched) {
// //       setState(() {
// //         hasTouched = true;
// //       });
// //     }

// //     if (tracedPoints.length > pathPoints.length * 0.90) {
// //       Future.microtask(() {
// //         Navigator.pushReplacement(
// //           context,
// //           MaterialPageRoute(builder: (_) => NextPage()),
// //         );
// //       });
// //     }

// //     setState(() {});
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       body: LayoutBuilder(
// //         builder: (context, constraints) {
// //           if (pathPoints.isEmpty) {
// //             _generateCustomPath(Size(constraints.maxWidth, constraints.maxHeight));
// //           }

// //           return GestureDetector(
// //             onPanUpdate: (details) => _handleTouch(details.localPosition),
// //             onTapDown: (details) => _handleTouch(details.localPosition),
// //             child: AnimatedBuilder(
// //               animation: _animation,
// //               builder: (context, child) => Stack(
// //                 children: [
// //                   CustomPaint(
// //                     size: Size.infinite,
// //                     painter: PathPainter(
// //                       path: path,
// //                       points: pathPoints,
// //                       tracedPoints: tracedPoints,
// //                       animationValue: _animation.value,
// //                     ),
// //                   ),
// //                   if (!hasTouched && pathPoints.isNotEmpty)
// //                     Positioned(
// //                       left: pathPoints.first.dx - 10,
// //                       top: max(pathPoints.first.dy - 60, 20),
// //                       child: Column(
// //                         children: const [
// //                           Text("👆", style: TextStyle(fontSize: 32, color: Colors.white)),
// //                           SizedBox(height: 10),
// //                           Text(
// //                             "Please trace this",
// //                             style: TextStyle(color: Colors.white, fontSize: 20),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                 ],
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }

// // class PathPainter extends CustomPainter {
// //   final Path path;
// //   final List<Offset> points;
// //   final Set<int> tracedPoints;
// //   final double animationValue;

// //   PathPainter({
// //     required this.path,
// //     required this.points,
// //     required this.tracedPoints,
// //     required this.animationValue,
// //   });

// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final dashPaint = Paint()
// //       ..color = Colors.white
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 2;

// //     final tracedPaint = Paint()
// //       ..color = Colors.blue
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 4;

// //     // Draw animated dashed path
// //     _drawAnimatedDashedPath(canvas, path, dashPaint, animationValue);

// //     // Draw traced portion
// //     final tracedPath = Path();
// //     bool started = false;
// //     for (int i in tracedPoints) {
// //       if (i < points.length) {
// //         if (!started) {
// //           tracedPath.moveTo(points[i].dx, points[i].dy);
// //           started = true;
// //         } else {
// //           tracedPath.lineTo(points[i].dx, points[i].dy);
// //         }
// //       }
// //     }
// //     canvas.drawPath(tracedPath, tracedPaint);

// //     // Draw arrowhead
// //     _drawArrowHead(canvas, path, dashPaint);

// //     // Draw start point glow
// //     if (points.isNotEmpty) {
// //       canvas.drawCircle(
// //         points.first,
// //         10,
// //         Paint()
// //           ..color = Colors.greenAccent.withOpacity(0.7)
// //           ..maskFilter = MaskFilter.blur(BlurStyle.normal, 8),
// //       );
// //     }

// //     // Draw animated arrow icon
// //     final totalLength = path.computeMetrics().fold<double>(0.0, (sum, m) => sum + m.length);
// //     final targetDistance = totalLength * animationValue;

// //     double currentDistance = 0.0;
// //     for (final metric in path.computeMetrics()) {
// //       if (currentDistance + metric.length >= targetDistance) {
// //         final pos = metric.getTangentForOffset(targetDistance - currentDistance);
// //         if (pos != null) {
// //           canvas.save();
// //           canvas.translate(pos.position.dx, pos.position.dy);
// //           canvas.rotate(pos.angle);
// //           final arrowPath = Path();
// //           arrowPath.moveTo(0, 0);
// //           arrowPath.lineTo(-10, -6);
// //           arrowPath.lineTo(-10, 6);
// //           arrowPath.close();
// //           canvas.drawPath(arrowPath, Paint()..color = Colors.yellow);
// //           canvas.restore();
// //         }
// //         break;
// //       } else {
// //         currentDistance += metric.length;
// //       }
// //     }
// //   }

// //   void _drawArrowHead(Canvas canvas, Path path, Paint paint) {
// //     final metrics = path.computeMetrics().toList();
// //     if (metrics.isEmpty) return;

// //     final lastMetric = metrics.last;
// //     final lastTangent = lastMetric.getTangentForOffset(lastMetric.length);
// //     if (lastTangent == null) return;

// //     final position = lastTangent.position;
// //     final angle = lastTangent.angle;

// //     canvas.save();
// //     canvas.translate(position.dx, position.dy);
// //     canvas.rotate(angle);

// //     final arrowPath = Path();
// //     arrowPath.moveTo(0, 0);
// //     arrowPath.lineTo(-12, -6);
// //     arrowPath.lineTo(-12, 6);
// //     arrowPath.close();

// //     canvas.drawPath(arrowPath, paint);
// //     canvas.restore();
// //   }

// //   void _drawAnimatedDashedPath(Canvas canvas, Path path, Paint paint, double progress) {
// //     const dashWidth = 6;
// //     const dashSpace = 4;
// //     final dashed = Path();

// //     for (final metric in path.computeMetrics()) {
// //       double dist = 0.0;
// //       final maxLength = metric.length * progress;

// //       while (dist < maxLength) {
// //         final next = min(dashWidth.toDouble(), maxLength - dist);
// //         dashed.addPath(metric.extractPath(dist, dist + next), Offset.zero);
// //         dist += dashWidth + dashSpace;
// //       }
// //     }

// //     canvas.drawPath(dashed, paint);
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// // }

// // class NextPage extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       body: Center(
// //         child: Text(
// //           "✅ You did it!",
// //           style: TextStyle(color: Colors.white, fontSize: 24),
// //         ),
// //       ),
// //     );
// //   }
// // }



// // class TracePathPage extends StatefulWidget {
// //   @override
// //   _TracePathPageState createState() => _TracePathPageState();
// // }

// // class _TracePathPageState extends State<TracePathPage> {
// //   final Path path = Path();
// //   final List<Offset> pathPoints = [];
// //   final Set<int> tracedPoints = {};
// //   bool hasTouched = false;

// //   @override
// //   void initState() {
// //     super.initState();
// //   }

// //   void _generateSimplePath(Size size) {
// //     path.reset();

// //     final double w = size.width;
// //     final double h = size.height;

// //     path.moveTo(w * 0.1, h * 0.5);
// //     path.quadraticBezierTo(w * 0.3, h * 0.3, w * 0.5, h * 0.5);
// //     path.quadraticBezierTo(w * 0.7, h * 0.7, w * 0.9, h * 0.5);

// //     pathPoints.clear();
// //     for (final metric in path.computeMetrics()) {
// //       for (double i = 0; i < metric.length; i += 5) {
// //         final pos = metric.getTangentForOffset(i)!.position;
// //         pathPoints.add(pos);
// //       }
// //     }
// //   }

// //   void _handleTouch(Offset touchPos) {
// //     bool touchedPath = false;

// //     for (int i = 0; i < pathPoints.length; i++) {
// //       if ((touchPos - pathPoints[i]).distance < 15) {
// //         tracedPoints.add(i);
// //         touchedPath = true;
// //       }
// //     }

// //     if (touchedPath && !hasTouched) {
// //       setState(() {
// //         hasTouched = true;
// //       });
// //     }

// //     if (tracedPoints.length > pathPoints.length * 0.90) {
// //       Future.microtask(() {
// //         Navigator.pushReplacement(
// //           context,
// //           MaterialPageRoute(builder: (_) => NextPage()),
// //         );
// //       });
// //     }

// //     setState(() {});
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       body: LayoutBuilder(
// //         builder: (context, constraints) {
// //           if (pathPoints.isEmpty) {
// //             _generateSimplePath(Size(constraints.maxWidth, constraints.maxHeight));
// //           }

// //           return GestureDetector(
// //             onPanUpdate: (details) => _handleTouch(details.localPosition),
// //             onTapDown: (details) => _handleTouch(details.localPosition),
// //             child: Stack(
// //               children: [
// //                 CustomPaint(
// //                   size: Size.infinite,
// //                   painter: PathPainter(
// //                     path: path,
// //                     points: pathPoints,
// //                     tracedPoints: tracedPoints,
// //                   ),
// //                 ),
// //                 if (!hasTouched && pathPoints.isNotEmpty)
// //                   Positioned(
// //                     left: pathPoints.first.dx - 10,
// //                     top: max(pathPoints.first.dy - 60, 20),
// //                     child: Column(
// //                       children: const [
// //                         Text("👆", style: TextStyle(fontSize: 32, color: Colors.white)),
// //                         SizedBox(height: 10),
// //                         Text(
// //                           "Please trace this",
// //                           style: TextStyle(color: Colors.white, fontSize: 20),
// //                         ),
// //                       ],
// //                     ),
// //                   ),
// //               ],
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }

// // class PathPainter extends CustomPainter {
// //   final Path path;
// //   final List<Offset> points;
// //   final Set<int> tracedPoints;

// //   PathPainter({
// //     required this.path,
// //     required this.points,
// //     required this.tracedPoints,
// //   });

// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final dashPaint = Paint()
// //       ..color = Colors.white
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 2;

// //     final tracedPaint = Paint()
// //       ..color = Colors.blue
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 4;

// //     _drawDashedPath(canvas, path, dashPaint);
// //     _drawArrowHead(canvas, path, dashPaint); // ← draw static arrowhead

// //     final tracedPath = Path();
// //     bool started = false;
// //     for (int i in tracedPoints) {
// //       if (i < points.length) {
// //         if (!started) {
// //           tracedPath.moveTo(points[i].dx, points[i].dy);
// //           started = true;
// //         } else {
// //           tracedPath.lineTo(points[i].dx, points[i].dy);
// //         }
// //       }
// //     }
// //     canvas.drawPath(tracedPath, tracedPaint);
// //   }

// //   void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
// //     const dashWidth = 6;
// //     const dashSpace = 4;
// //     final dashed = Path();

// //     for (final metric in path.computeMetrics()) {
// //       double dist = 0.0;
// //       while (dist < metric.length) {
// //         final next = min(dashWidth, metric.length - dist);
// //         dashed.addPath(metric.extractPath(dist, dist + next), Offset.zero);
// //         dist += dashWidth + dashSpace;
// //       }
// //     }

// //     canvas.drawPath(dashed, paint);
// //   }

// //   void _drawArrowHead(Canvas canvas, Path path, Paint paint) {
// //     final metrics = path.computeMetrics().toList();
// //     if (metrics.isEmpty) return;

// //     final lastMetric = metrics.last;
// //     final lastTangent = lastMetric.getTangentForOffset(lastMetric.length);
// //     if (lastTangent == null) return;

// //     final position = lastTangent.position;
// //     final angle = lastTangent.angle;

// //     canvas.save();
// //     canvas.translate(position.dx, position.dy);
// //     canvas.rotate(angle);

// //     final arrowPath = Path();
// //     arrowPath.moveTo(0, 0);
// //     arrowPath.lineTo(-12, -6);
// //     arrowPath.lineTo(-12, 6);
// //     arrowPath.close();

// //     canvas.drawPath(arrowPath, paint);
// //     canvas.restore();
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// // }

// // class NextPage extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.black,
// //       body: Center(
// //         child: Text(
// //           "✅ You did it!",
// //           style: TextStyle(color: Colors.white, fontSize: 24),
// //         ),
// //       ),
// //     );
// //   }
// // }




// class TracePathPage extends StatefulWidget {
//   const TracePathPage({super.key});

//   @override
//   State<TracePathPage> createState() => _TracePathPageState();
// }

// class _TracePathPageState extends State<TracePathPage> {
//   final List<Path> paths = [];
//   int currentPathIndex = 0;
//   ui.Image? arrowhead;

//   @override
//   void initState() {
//     super.initState();
//     _loadArrowhead();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final size = MediaQuery.of(context).size;
//       setState(() {
//         paths.addAll(_generateAllPaths(size));
//       });
//     });
//   }

//   Future<void> _loadArrowhead() async {
//     final data = await rootBundle.load('/images/arrowhead1.png');
//     final list = Uint8List.view(data.buffer);
//     final codec = await ui.instantiateImageCodec(list);
//     final frame = await codec.getNextFrame();
//     setState(() {
//       arrowhead = frame.image;
//     });
//   }

//   List<Path> _generateAllPaths(Size size) {
//     final w = size.width;
//     final h = size.height;
//     return [
//       Path()..moveTo(w * 0.1, h * 0.2)..lineTo(w * 0.9, h * 0.2),
//       Path()..moveTo(w * 0.1, h * 0.3)..cubicTo(w * 0.3, h * 0.1, w * 0.7, h * 0.5, w * 0.9, h * 0.3),
//       Path()..moveTo(w * 0.1, h * 0.4)..quadraticBezierTo(w * 0.5, h * 0.1, w * 0.9, h * 0.4),
//       Path()..moveTo(w * 0.1, h * 0.5)..lineTo(w * 0.5, h * 0.6)..lineTo(w * 0.9, h * 0.5),
//       Path()..moveTo(w * 0.1, h * 0.6)..cubicTo(w * 0.2, h * 0.9, w * 0.8, h * 0.3, w * 0.9, h * 0.6),
//       Path()..moveTo(w * 0.1, h * 0.7)..quadraticBezierTo(w * 0.5, h * 0.9, w * 0.9, h * 0.7),
//       Path()..moveTo(w * 0.1, h * 0.8)..lineTo(w * 0.9, h * 0.85),
//       Path()..moveTo(w * 0.1, h * 0.9)..lineTo(w * 0.3, h * 0.85)..lineTo(w * 0.5, h * 0.95)..lineTo(w * 0.7, h * 0.9)..lineTo(w * 0.9, h * 0.95),
//       Path()..moveTo(w * 0.1, h * 0.2)..arcToPoint(Offset(w * 0.9, h * 0.2), radius: const Radius.circular(150)),
//       Path()..moveTo(w * 0.1, h * 0.3)..cubicTo(w * 0.4, h * 0.6, w * 0.6, h * 0.1, w * 0.9, h * 0.3),
//     ];
//   }

//   void _nextPath() {
//     setState(() {
//       currentPathIndex = (currentPathIndex + 1) % paths.length;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (paths.isEmpty || arrowhead == null) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     return Scaffold(
//       appBar: AppBar(title: const Text("Trace Path")),
//       body: CustomPaint(
//         painter: TracePainter(path: paths[currentPathIndex], ),
//         child: Container(),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _nextPath,
//         child: const Icon(Icons.navigate_next),
//       ),
//     );
//   }
// }

// class TracePainter extends CustomPainter {
//   final Path path;

//   TracePainter({required this.path});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 3
//       ..color = Colors.black;

//     // Center the path within the canvas
//     final bounds = path.getBounds();
//     final dx = (size.width - bounds.width) / 2 - bounds.left;
//     final dy = (size.height - bounds.height) / 2 - bounds.top;
//     final centeredPath = path.shift(Offset(dx, dy));

//     // Draw the dotted (dashed) path
//     _drawDashedPath(canvas, centeredPath, paint);

//     // Draw arrowhead at end of centered path
//     final metrics = centeredPath.computeMetrics().toList();
//     if (metrics.isNotEmpty) {
//       final lastMetric = metrics.last;
//       final length = lastMetric.length;
//       final pos = lastMetric.getTangentForOffset(length - 0.1);

//       if (pos != null) {
//         _drawArrowhead(canvas, pos.position, pos.angle);
//       }
//     }
//   }

//   void _drawArrowhead(Canvas canvas, Offset center, double angle) {
//     const arrowLength = 15.0;
//     final path = Path()
//       ..moveTo(center.dx, center.dy)
//       ..lineTo(
//         center.dx - arrowLength * cos(angle - pi / 6),
//         center.dy - arrowLength * sin(angle - pi / 6),
//       )
//       ..moveTo(center.dx, center.dy)
//       ..lineTo(
//         center.dx - arrowLength * cos(angle + pi / 6),
//         center.dy - arrowLength * sin(angle + pi / 6),
//       );

//     canvas.drawPath(
//       path,
//       Paint()
//         ..style = PaintingStyle.stroke
//         ..strokeWidth = 3
//         ..color = Colors.black,
//     );
//   }

//   void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
//     const dashWidth = 10.0;
//     const dashSpace = 5.0;
//     final Path dashedPath = Path();

//     for (final metric in path.computeMetrics()) {
//       double distance = 0.0;
//       while (distance < metric.length) {
//         final next = distance + dashWidth;
//         dashedPath.addPath(
//           metric.extractPath(distance, next.clamp(0, metric.length)),
//           Offset.zero,
//         );
//         distance += dashWidth + dashSpace;
//       }
//     }

//     canvas.drawPath(dashedPath, paint);
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }





// // class TracePathPage extends StatefulWidget {
// //   @override
// //   _TracePathPageState createState() => _TracePathPageState();
// // }

// // class _TracePathPageState extends State<TracePathPage> {
// //   final Path path = Path()
// //     ..moveTo(50, 100)
// //     ..quadraticBezierTo(150, 50, 250, 100)
// //     ..quadraticBezierTo(350, 150, 250, 200)
// //     ..quadraticBezierTo(150, 250, 50, 200);

// //   final Set<int> coveredSegments = {};
// //   List<Offset> pathPoints = [];
// //   double progress = 0.0;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _generatePathPoints();
// //   }

// //   void _generatePathPoints() {
// //     pathPoints.clear();
// //     final metrics = path.computeMetrics().first;
// //     final length = metrics.length;

// //     for (double i = 0; i < length; i += 5) {
// //       final pos = metrics.getTangentForOffset(i)!.position;
// //       pathPoints.add(pos);
// //     }
// //   }

// //   void _onPanUpdate(DragUpdateDetails details) {
// //     final touch = details.localPosition;

// //     for (int i = 0; i < pathPoints.length; i++) {
// //       if (!coveredSegments.contains(i) &&
// //           (touch - pathPoints[i]).distance < 15) {
// //         coveredSegments.add(i);
// //         break;
// //       }
// //     }

// //     setState(() {
// //       progress = coveredSegments.length / pathPoints.length;
// //       if (progress >= 1.0) {
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (_) => NextPage()),
// //         );
// //       }
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: GestureDetector(
// //         onPanUpdate: _onPanUpdate,
// //         child: CustomPaint(
// //           painter: PathPainter(path, progress),
// //           child: Container(),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class PathPainter extends CustomPainter {
// //   final Path path;
// //   final double progress;

// //   PathPainter(this.path, this.progress);

// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final Paint dashedPaint = Paint()
// //       ..color = Colors.grey
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 2;

// //     final Paint fillPaint = Paint()
// //       ..color = Colors.blue
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 4;

// //     _drawDashedPath(canvas, path, dashedPaint);

// //     // Fill traced portion
// //     final metric = path.computeMetrics().first;
// //     final filledPath =
// //         metric.extractPath(0, metric.length * progress.clamp(0, 1));
// //     canvas.drawPath(filledPath, fillPaint);
// //   }

// //   void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
// //     const double dashWidth = 6;
// //     const double dashSpace = 4;
// //     final Path dashedPath = Path();

// //     for (final metric in path.computeMetrics()) {
// //       double distance = 0.0;
// //       while (distance < metric.length) {
// //         final next = min(dashWidth, metric.length - distance);
// //         dashedPath.addPath(
// //             metric.extractPath(distance, distance + next), Offset.zero);
// //         distance += dashWidth + dashSpace;
// //       }
// //     }

// //     canvas.drawPath(dashedPath, paint);
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// // }

// // class NextPage extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //         body: Center(
// //       child: Text("🎉 You traced the full path!", style: TextStyle(fontSize: 24)),
// //     ));
// //   }
// // }
// // class TracePathScreen extends StatefulWidget {
// //   @override
// //   _TracePathScreenState createState() => _TracePathScreenState();
// // }

// // class _TracePathScreenState extends State<TracePathScreen>
// //     with SingleTickerProviderStateMixin {
// //   double progress = 0.0;
// //   List<Offset> userPoints = [];
// //   late AnimationController _controller;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _controller =
// //         AnimationController(vsync: this, duration: Duration(seconds: 4))
// //           ..repeat();
// //   }

// //   @override
// //   void dispose() {
// //     _controller.dispose();
// //     super.dispose();
// //   }

// //   void _handlePanUpdate(DragUpdateDetails details) {
// //     setState(() {
// //       userPoints.add(details.localPosition);
// //       // TODO: Check how much path is covered
// //       // Update `progress` accordingly
// //       // If fully covered, navigate
// //       if (progress >= 1.0) {
// //         Navigator.push(
// //             context, MaterialPageRoute(builder: (_) => NextScreen()));
// //       }
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       body: GestureDetector(
// //         onPanUpdate: _handlePanUpdate,
// //         child: CustomPaint(
// //           painter: PathPainter(progress, _controller),
// //           child: Container(),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class PathPainter extends CustomPainter {
// //   final double progress;
// //   final Animation<double> animation;

// //   PathPainter(this.progress, this.animation) : super(repaint: animation);

// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final center = size.center(Offset.zero);
// //     final radius = 100.0;

// //     final dottedPaint = Paint()
// //       ..color = Colors.grey
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 2;

// //     final fillPaint = Paint()
// //       ..color = Colors.blue
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 4;

// //     final path = Path()..addArc(
// //         Rect.fromCircle(center: center, radius: radius), 0, 2 * pi);

// //     // Draw dotted path
// //     _drawDottedPath(canvas, path, dottedPaint);

// //     // Draw progress fill
// //     final pathMetric = path.computeMetrics().first;
// //     final extractPath = pathMetric.extractPath(0, pathMetric.length * progress);
// //     canvas.drawPath(extractPath, fillPaint);

// //     // Draw rotating arrow
// //     final angle = animation.value * 2 * pi;
// //     final arrowX = center.dx + radius * cos(angle);
// //     final arrowY = center.dy + radius * sin(angle);
// //     final arrowPaint = Paint()..color = Colors.red;
// //     canvas.drawCircle(Offset(arrowX, arrowY), 5, arrowPaint);
// //   }

// //   void _drawDottedPath(Canvas canvas, Path path, Paint paint) {
// //     final dashLength = 5;
// //     final spaceLength = 5;
// //     final pathMetrics = path.computeMetrics();

// //     for (final metric in pathMetrics) {
// //       double distance = 0.0;
// //       while (distance < metric.length) {
// //         final extractPath =
// //             metric.extractPath(distance, distance + dashLength);
// //         canvas.drawPath(extractPath, paint);
// //         distance += dashLength + spaceLength;
// //       }
// //     }
// //   }

// //   @override
// //   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// // }

// // class NextScreen extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(body: Center(child: Text("Next Screen")));
// //   }
// // }