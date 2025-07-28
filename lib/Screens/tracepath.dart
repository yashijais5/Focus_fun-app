

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/screens/game_selction.dart';



class TracePathPage extends StatefulWidget {
  @override
  _TracePathPageState createState() => _TracePathPageState();
}

class _TracePathPageState extends State<TracePathPage> {
  final Path path = Path();
  final List<Offset> pathPoints = [];
  final Set<int> tracedPoints = {};
  bool hasTouched = false;

  @override
  void initState() {
    super.initState();
  }

 void _generateSimplePath(Size size) {
  path.reset();

  final double w = size.width;
  final double h = size.height;

  // Start from left-center
  path.moveTo(w * 0.1, h * 0.5);

  // Create 3 wavy curves left to right
  path.quadraticBezierTo(w * 0.3, h * 0.3, w * 0.5, h * 0.5);
  path.quadraticBezierTo(w * 0.7, h * 0.7, w * 0.9, h * 0.5);

  pathPoints.clear();
  for (final metric in path.computeMetrics()) {
    for (double i = 0; i < metric.length; i += 5) {
      final pos = metric.getTangentForOffset(i)!.position;
      pathPoints.add(pos);
    }
  }
}

  void _handleTouch(Offset touchPos) {
  bool touchedPath = false;

  for (int i = 0; i < pathPoints.length; i++) {
    if ((touchPos - pathPoints[i]).distance < 15) {
      tracedPoints.add(i);
      touchedPath = true;
    }
  }

  if (touchedPath && !hasTouched) {
    setState(() {
      hasTouched = true;
    });
  }

  // Debug (optional)
  // print("Traced: ${tracedPoints.length} / ${pathPoints.length}");

  // Relax threshold to 85% instead of 98%
  if (tracedPoints.length > pathPoints.length * 0.90) {
    Future.microtask(() {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => GameSelectionPage()),
      );
    });
  }

  setState(() {});
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (pathPoints.isEmpty) {
            _generateSimplePath(Size(constraints.maxWidth, constraints.maxHeight));
          }

          return GestureDetector(
            onPanUpdate: (details) => _handleTouch(details.localPosition),
            onTapDown: (details) => _handleTouch(details.localPosition),
            child: Stack(
              children: [
                CustomPaint(
                  size: Size.infinite,
                  painter: PathPainter(
                    path: path,
                    points: pathPoints,
                    tracedPoints: tracedPoints,
                  ),
                ),
                if (!hasTouched && pathPoints.isNotEmpty)
                  Positioned(
                    left: pathPoints.first.dx - 10,
                    top: max(pathPoints.first.dy - 60, 20),
                    child: Column(
                      children: const [
                        Text("👆", style: TextStyle(fontSize: 32, color: Colors.white)),
                        SizedBox(height: 10),
                        Text(
                          "Please trace this",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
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

  PathPainter({
    required this.path,
    required this.points,
    required this.tracedPoints,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final dashPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final tracedPaint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    _drawDashedPath(canvas, path, dashPaint);

   
   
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

class NextPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text(
          "✅ You did it!",
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}

// class TracePathPage extends StatefulWidget {
//   @override
//   _TracePathPageState createState() => _TracePathPageState();
// }

// class _TracePathPageState extends State<TracePathPage> {
//   final Path path = Path()
//     ..moveTo(50, 100)
//     ..quadraticBezierTo(150, 50, 250, 100)
//     ..quadraticBezierTo(350, 150, 250, 200)
//     ..quadraticBezierTo(150, 250, 50, 200);

//   final Set<int> coveredSegments = {};
//   List<Offset> pathPoints = [];
//   double progress = 0.0;

//   @override
//   void initState() {
//     super.initState();
//     _generatePathPoints();
//   }

//   void _generatePathPoints() {
//     pathPoints.clear();
//     final metrics = path.computeMetrics().first;
//     final length = metrics.length;

//     for (double i = 0; i < length; i += 5) {
//       final pos = metrics.getTangentForOffset(i)!.position;
//       pathPoints.add(pos);
//     }
//   }

//   void _onPanUpdate(DragUpdateDetails details) {
//     final touch = details.localPosition;

//     for (int i = 0; i < pathPoints.length; i++) {
//       if (!coveredSegments.contains(i) &&
//           (touch - pathPoints[i]).distance < 15) {
//         coveredSegments.add(i);
//         break;
//       }
//     }

//     setState(() {
//       progress = coveredSegments.length / pathPoints.length;
//       if (progress >= 1.0) {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => NextPage()),
//         );
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: GestureDetector(
//         onPanUpdate: _onPanUpdate,
//         child: CustomPaint(
//           painter: PathPainter(path, progress),
//           child: Container(),
//         ),
//       ),
//     );
//   }
// }

// class PathPainter extends CustomPainter {
//   final Path path;
//   final double progress;

//   PathPainter(this.path, this.progress);

//   @override
//   void paint(Canvas canvas, Size size) {
//     final Paint dashedPaint = Paint()
//       ..color = Colors.grey
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 2;

//     final Paint fillPaint = Paint()
//       ..color = Colors.blue
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 4;

//     _drawDashedPath(canvas, path, dashedPaint);

//     // Fill traced portion
//     final metric = path.computeMetrics().first;
//     final filledPath =
//         metric.extractPath(0, metric.length * progress.clamp(0, 1));
//     canvas.drawPath(filledPath, fillPaint);
//   }

//   void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
//     const double dashWidth = 6;
//     const double dashSpace = 4;
//     final Path dashedPath = Path();

//     for (final metric in path.computeMetrics()) {
//       double distance = 0.0;
//       while (distance < metric.length) {
//         final next = min(dashWidth, metric.length - distance);
//         dashedPath.addPath(
//             metric.extractPath(distance, distance + next), Offset.zero);
//         distance += dashWidth + dashSpace;
//       }
//     }

//     canvas.drawPath(dashedPath, paint);
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }

// class NextPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: Center(
//       child: Text("🎉 You traced the full path!", style: TextStyle(fontSize: 24)),
//     ));
//   }
// }
// class TracePathScreen extends StatefulWidget {
//   @override
//   _TracePathScreenState createState() => _TracePathScreenState();
// }

// class _TracePathScreenState extends State<TracePathScreen>
//     with SingleTickerProviderStateMixin {
//   double progress = 0.0;
//   List<Offset> userPoints = [];
//   late AnimationController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller =
//         AnimationController(vsync: this, duration: Duration(seconds: 4))
//           ..repeat();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   void _handlePanUpdate(DragUpdateDetails details) {
//     setState(() {
//       userPoints.add(details.localPosition);
//       // TODO: Check how much path is covered
//       // Update `progress` accordingly
//       // If fully covered, navigate
//       if (progress >= 1.0) {
//         Navigator.push(
//             context, MaterialPageRoute(builder: (_) => NextScreen()));
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: GestureDetector(
//         onPanUpdate: _handlePanUpdate,
//         child: CustomPaint(
//           painter: PathPainter(progress, _controller),
//           child: Container(),
//         ),
//       ),
//     );
//   }
// }

// class PathPainter extends CustomPainter {
//   final double progress;
//   final Animation<double> animation;

//   PathPainter(this.progress, this.animation) : super(repaint: animation);

//   @override
//   void paint(Canvas canvas, Size size) {
//     final center = size.center(Offset.zero);
//     final radius = 100.0;

//     final dottedPaint = Paint()
//       ..color = Colors.grey
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 2;

//     final fillPaint = Paint()
//       ..color = Colors.blue
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 4;

//     final path = Path()..addArc(
//         Rect.fromCircle(center: center, radius: radius), 0, 2 * pi);

//     // Draw dotted path
//     _drawDottedPath(canvas, path, dottedPaint);

//     // Draw progress fill
//     final pathMetric = path.computeMetrics().first;
//     final extractPath = pathMetric.extractPath(0, pathMetric.length * progress);
//     canvas.drawPath(extractPath, fillPaint);

//     // Draw rotating arrow
//     final angle = animation.value * 2 * pi;
//     final arrowX = center.dx + radius * cos(angle);
//     final arrowY = center.dy + radius * sin(angle);
//     final arrowPaint = Paint()..color = Colors.red;
//     canvas.drawCircle(Offset(arrowX, arrowY), 5, arrowPaint);
//   }

//   void _drawDottedPath(Canvas canvas, Path path, Paint paint) {
//     final dashLength = 5;
//     final spaceLength = 5;
//     final pathMetrics = path.computeMetrics();

//     for (final metric in pathMetrics) {
//       double distance = 0.0;
//       while (distance < metric.length) {
//         final extractPath =
//             metric.extractPath(distance, distance + dashLength);
//         canvas.drawPath(extractPath, paint);
//         distance += dashLength + spaceLength;
//       }
//     }
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
// }

// class NextScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(body: Center(child: Text("Next Screen")));
//   }
// }