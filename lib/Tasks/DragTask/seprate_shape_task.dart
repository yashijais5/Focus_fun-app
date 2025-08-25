


import 'dart:async';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';



class SeparateShapesVisualPage extends StatefulWidget {
  @override
  _SeparateShapesVisualPageState createState() => _SeparateShapesVisualPageState();
}

class _SeparateShapesVisualPageState extends State<SeparateShapesVisualPage>
    with TickerProviderStateMixin {
  late ConfettiController _confettiController;
  late Timer _cloudTimer;
  double _cloudOffset1 = 0;
  double _cloudOffset2 = -300;

  final List<ShapeItem> allShapes = [
   ShapeItem(type: 'circle', color: Colors.red),
  ShapeItem(type: 'triangle', color: Colors.green),
  ShapeItem(type: 'square', color: Colors.blue),
  ShapeItem(type: 'oval', color: Colors.orange),
  ShapeItem(type: 'star', color: Colors.purple),
  ShapeItem(type: 'pentagon', color: Colors.teal),
  ShapeItem(type: 'hexagon', color: Colors.pink),
  ShapeItem(type: 'heart', color: Colors.redAccent),
  ShapeItem(type: 'diamond', color: Colors.indigo),
  ShapeItem(type: 'parallelogram', color: Colors.brown),
  ShapeItem(type: 'cross', color: Colors.cyan),
  ];

  late List<ShapeItem> currentShapes;
  Map<String, ShapeItem?> sortedShapes = {};

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    loadNewShapes();

    _cloudTimer = Timer.periodic(Duration(milliseconds: 30), (_) {
      setState(() {
        _cloudOffset1 += 0.4;
        _cloudOffset2 += 0.3;
        if (_cloudOffset1 > MediaQuery.of(context).size.width + 200) _cloudOffset1 = -200;
        if (_cloudOffset2 > MediaQuery.of(context).size.width + 200) _cloudOffset2 = -200;
      });
    });
  }

  void loadNewShapes() {
    setState(() {
      final shuffled = List<ShapeItem>.from(allShapes)..shuffle();
      currentShapes = shuffled.take(4).toList();
      sortedShapes = {for (var item in currentShapes) item.type: null};
    });
  }

  void handleDrop(ShapeItem item, String targetShape) {
    if (item.type == targetShape && sortedShapes[targetShape] == null) {
      setState(() {
        currentShapes.remove(item);
        sortedShapes[targetShape] = item;
        if (currentShapes.isEmpty) {
          _confettiController.play();
          _showSuccessDialog();
        }
      });
    } else {
      wrongFeedback();
    }
  }

  void wrongFeedback() {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.error,
      animType: AnimType.scale,
      title: "😵 Oops!",
      desc: "That shape doesn’t match!",
      btnOkOnPress: () {},
      btnOkColor: Colors.redAccent,
    ).show();
  }

  void _showSuccessDialog() {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.success,
      animType: AnimType.bottomSlide,
      title: "🎉 Awesome!",
      desc: "You matched all shapes correctly!",
      btnOkText: "Next ▶️",
      btnOkOnPress: loadNewShapes,
      btnOkColor: Colors.green,
    ).show();
  }

  void _showSettingsPopup() {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.infoReverse,
      animType: AnimType.rightSlide,
      title: "⚙️ Settings",
      body: Column(
        children: [
          SwitchListTile(
            title: Text("🔊 Sound", style: GoogleFonts.fredoka(fontSize: 18)),
            value: true,
            onChanged: (val) {},
          ),
          SwitchListTile(
            title: Text("🎵 Music", style: GoogleFonts.fredoka(fontSize: 18)),
            value: true,
            onChanged: (val) {},
          ),
          SizedBox(height: 10),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pinkAccent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              Navigator.pop(context);
              loadNewShapes();
            },
            icon: Icon(Icons.refresh, color: Colors.white),
            label: Text("Restart Game", style: GoogleFonts.fredoka(color: Colors.white)),
          ),
        ],
      ),
      btnOkOnPress: () {},
    ).show();
  }

  Widget buildDraggableShape(ShapeItem item) {
    return Draggable<ShapeItem>(
      data: item,
      feedback: Transform.scale(
        scale: 1.2,
        child: shapeWidget(item.type, item.color, size: 70),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: shapeWidget(item.type, item.color, size: 70)),
      child: shapeWidget(item.type, item.color, size: 70),
    );
  }

  Widget buildDropTarget(String type) {
    final placedShape = sortedShapes[type];
    return DragTarget<ShapeItem>(
      onWillAccept: (item) => true,
      onAccept: (item) => handleDrop(item, type),
      builder: (context, candidateData, rejectedData) {
        return AnimatedContainer(
          duration: Duration(milliseconds: 200),
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: candidateData.isNotEmpty ? Colors.yellow[200] : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.black26, width: 2),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5, spreadRadius: 2)],
          ),
          child: placedShape != null
              ? shapeWidget(type, placedShape.color, size: 70)
              : shapeOutline(type),
        );
      },
    );
  }

  @override
  void dispose() {
    _cloudTimer.cancel();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(
        elevation: 0,
        title: Text("👉 Match the Shapes", style: GoogleFonts.fredoka(fontSize: 22)),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
        actions: [
          IconButton(icon: Icon(Icons.settings), onPressed: _showSettingsPopup),
        ],
      ),
      body: Stack(
        children: [
          Positioned(left: _cloudOffset1, top: 50, child: Image.asset('assets/images/cloud.webp', width: 120)),
          Positioned(left: _cloudOffset2, top: 120, child: Image.asset('assets/images/cloud.webp', width: 160)),

          Column(
            children: [
              SizedBox(height: 20),
              Text("🧩 Drag each shape into the matching outline!",
                  style: GoogleFonts.comicNeue(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),

              Wrap(spacing: 15, runSpacing: 15, children: currentShapes.map(buildDraggableShape).toList()),

             Spacer(),

              Padding(
                padding: const EdgeInsets.all(36.0),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 20,
                  runSpacing: 20,
                  children: sortedShapes.keys.map(buildDropTarget).toList(),
                ),
              ),
              SizedBox(height: 30),
            ],
          ),

          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2,
              emissionFrequency: 0.05,
              numberOfParticles: 25,
              gravity: 0.3,
            ),
          ),
          SizedBox(height:70)
        ],
      ),
    );
  }
/// 🎨 Draws filled shape
Widget shapeWidget(String type, Color color, {double size = 70}) {
  switch (type) {
    case 'circle':
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      );
    case 'square':
      return Container(
        width: size,
        height: size,
        color: color,
      );
    case 'oval':
      return Container(
        width: size * 1.2,
        height: size,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(size / 2),
        ),
      );
    case 'triangle':
      return CustomPaint(
        size: Size(size, size),
        painter: TrianglePainter(color),
      );
    case 'star':
      return CustomPaint(
        size: Size(size, size),
        painter: StarPainter(color),
      );
      case 'pentagon':
      return CustomPaint(size: Size(size, size), painter: PentagonPainter(color));
    case 'hexagon':
      return CustomPaint(size: Size(size, size), painter: HexagonPainter(color));
    case 'heart':
      return CustomPaint(size: Size(size, size), painter: HeartPainter(color));
    case 'diamond':
      return CustomPaint(size: Size(size, size), painter: DiamondPainter(color));
    case 'parallelogram':
      return CustomPaint(size: Size(size, size), painter: ParallelogramPainter(color));
    case 'cross':
      return CustomPaint(size: Size(size, size), painter: CrossPainter(color));
    default:
      return SizedBox(width: size, height: size);
  }
}

/// 🎯 Outlined version for drop targets
Widget shapeOutline(String type, {double size = 70}) {
  switch (type) {
    case 'circle':
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey, width: 2),
        ),
      );
    case 'square':
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 2),
        ),
      );
    case 'oval':
      return Container(
        width: size * 1.2,
        height: size,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(size / 2),
          border: Border.all(color: Colors.grey, width: 2),
        ),
      );
    case 'triangle':
      return CustomPaint(
        size: Size(size, size),
        painter: TrianglePainter(Colors.grey, outline: true),
      );
    case 'star':
      return CustomPaint(
        size: Size(size, size),
        painter: StarPainter(Colors.grey, outline: true),
      );
      case 'pentagon':
      return CustomPaint(size: Size(size, size), painter: PentagonPainter(Colors.grey, outline: true));
    case 'hexagon':
      return CustomPaint(size: Size(size, size), painter: HexagonPainter(Colors.grey, outline: true));
    case 'heart':
      return CustomPaint(size: Size(size, size), painter: HeartPainter(Colors.grey, outline: true));
    case 'diamond':
      return CustomPaint(size: Size(size, size), painter: DiamondPainter(Colors.grey, outline: true));
    case 'parallelogram':
      return CustomPaint(size: Size(size, size), painter: ParallelogramPainter(Colors.grey, outline: true));
    case 'cross':
      return CustomPaint(size: Size(size, size), painter: CrossPainter(Colors.grey, outline: true));
    default:
      return SizedBox(width: size, height: size);
  }
}


}

class ShapeItem {
  final String type;
  final Color color;

  ShapeItem({required this.type, required this.color});
}

class TrianglePainter extends CustomPainter {
  final Color color;
  final bool outline;

  TrianglePainter(this.color, {this.outline = false});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = outline ? PaintingStyle.stroke : PaintingStyle.fill
      ..strokeWidth = 2;

    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(0, size.height)
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class StarPainter extends CustomPainter {
  final Color color;
  final bool outline;

  StarPainter(this.color, {this.outline = false});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = outline ? PaintingStyle.stroke : PaintingStyle.fill
      ..strokeWidth = 2;

    final path = Path();
    double outerRadius = size.width / 2;
    double innerRadius = outerRadius / 2.5;
    Offset center = Offset(size.width / 2, size.height / 2);

    for (int i = 0; i < 10; i++) {
      double angle = pi / 5 * i;
      double radius = i.isEven ? outerRadius : innerRadius;
      double x = center.dx + radius * cos(angle - pi / 2);
      double y = center.dy + radius * sin(angle - pi / 2);
      if (i == 0)
        path.moveTo(x, y);
      else
        path.lineTo(x, y);
    }

    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
class PentagonPainter extends CustomPainter {
  final Color color;
  final bool outline;
  PentagonPainter(this.color, {this.outline = false});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = outline ? PaintingStyle.stroke : PaintingStyle.fill
      ..strokeWidth = 2;
    final path = Path();
    for (int i = 0; i < 5; i++) {
      double angle = (pi * 2 / 5) * i - pi / 2;
      double x = size.width / 2 + cos(angle) * size.width / 2;
      double y = size.height / 2 + sin(angle) * size.height / 2;
      if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(path, paint);
  }
  @override bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class HexagonPainter extends CustomPainter {
  final Color color;
  final bool outline;
  HexagonPainter(this.color, {this.outline = false});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = outline ? PaintingStyle.stroke : PaintingStyle.fill
      ..strokeWidth = 2;
    final path = Path();
    for (int i = 0; i < 6; i++) {
      double angle = (pi * 2 / 6) * i - pi / 2;
      double x = size.width / 2 + cos(angle) * size.width / 2;
      double y = size.height / 2 + sin(angle) * size.height / 2;
      if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
    }
    path.close();
    canvas.drawPath(path, paint);
  }
  @override bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class HeartPainter extends CustomPainter {
  final Color color;
  final bool outline;
  HeartPainter(this.color, {this.outline = false});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = outline ? PaintingStyle.stroke : PaintingStyle.fill
      ..strokeWidth = 2;
    final path = Path();
    path.moveTo(size.width / 2, size.height * 0.75);
    path.cubicTo(size.width * 1.2, size.height * 0.4, size.width * 0.8, 0,
        size.width / 2, size.height * 0.3);
    path.cubicTo(size.width * 0.2, 0, -size.width * 0.2, size.height * 0.4,
        size.width / 2, size.height * 0.75);
    canvas.drawPath(path, paint);
  }
  @override bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class DiamondPainter extends CustomPainter {
  final Color color;
  final bool outline;
  DiamondPainter(this.color, {this.outline = false});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = outline ? PaintingStyle.stroke : PaintingStyle.fill
      ..strokeWidth = 2;
    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height / 2)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(0, size.height / 2)
      ..close();
    canvas.drawPath(path, paint);
  }
  @override bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class ParallelogramPainter extends CustomPainter {
  final Color color;
  final bool outline;
  ParallelogramPainter(this.color, {this.outline = false});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = outline ? PaintingStyle.stroke : PaintingStyle.fill
      ..strokeWidth = 2;
    final path = Path()
      ..moveTo(size.width * 0.25, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width * 0.75, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }
  @override bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class CrossPainter extends CustomPainter {
  final Color color;
  final bool outline;
  CrossPainter(this.color, {this.outline = false});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = outline ? PaintingStyle.stroke : PaintingStyle.fill
      ..strokeWidth = 2;
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(w * 0.35, 0)
      ..lineTo(w * 0.65, 0)
      ..lineTo(w * 0.65, h * 0.35)
      ..lineTo(w, h * 0.35)
      ..lineTo(w, h * 0.65)
      ..lineTo(w * 0.65, h * 0.65)
      ..lineTo(w * 0.65, h)
      ..lineTo(w * 0.35, h)
      ..lineTo(w * 0.35, h * 0.65)
      ..lineTo(0, h * 0.65)
      ..lineTo(0, h * 0.35)
      ..lineTo(w * 0.35, h * 0.35)
      ..close();
    canvas.drawPath(path, paint);
  }
  @override bool shouldRepaint(CustomPainter oldDelegate) => false;
}


