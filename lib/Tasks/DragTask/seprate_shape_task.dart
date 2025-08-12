// import 'package:flutter/material.dart';
// import 'package:confetti/confetti.dart';
// import 'dart:math';

// class SeparateShapesPage extends StatefulWidget {
//   @override
//   _SeparateShapesPageState createState() => _SeparateShapesPageState();
// }

// class _SeparateShapesPageState extends State<SeparateShapesPage> {
//   late ConfettiController _confettiController;

//   final List<ShapeItem> unsortedShapes = [
//     ShapeItem(type: 'circle', color: Colors.red),
//     ShapeItem(type: 'triangle', color: Colors.green),
//     ShapeItem(type: 'square', color: Colors.blue),
//     ShapeItem(type: 'oval', color: Colors.orange),
//     ShapeItem(type: 'star', color: Colors.purple),
//     ShapeItem(type: 'circle', color: Colors.redAccent),
//     ShapeItem(type: 'triangle', color: Colors.teal),
//     ShapeItem(type: 'square', color: Colors.indigo),
//     ShapeItem(type: 'oval', color: Colors.amber),
//     ShapeItem(type: 'star', color: Colors.deepPurpleAccent),
//   ];

//   final Map<String, List<ShapeItem>> sortedShapes = {
//     'circle': [],
//     'triangle': [],
//     'square': [],
//     'oval': [],
//     'star': [],
//   };

//   @override
//   void initState() {
//     super.initState();
//     _confettiController = ConfettiController(duration: const Duration(seconds: 3));
//   }

//   void handleDrop(ShapeItem item, String target) {
//     setState(() {
//       if (item.type == target) {
//         unsortedShapes.remove(item);
//         sortedShapes[target]!.add(item);
//         if (unsortedShapes.isEmpty) {
//           _confettiController.play();
//         }
//       }
//     });
//   }

//   Widget buildDraggableShape(ShapeItem item) {
//     return Draggable<ShapeItem>(
//       data: item,
//       feedback: shapeWidget(item.type, item.color, isDragging: true),
//       childWhenDragging: Opacity(opacity: 0.3, child: shapeWidget(item.type, item.color)),
//       child: shapeWidget(item.type, item.color),
//     );
//   }

//   Widget shapeWidget(String type, Color color, {bool isDragging = false}) {
//     switch (type) {
//       case 'circle':
//         return Container(
//           width: 60,
//           height: 60,
//           decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//         );
//       case 'square':
//         return Container(
//           width: 60,
//           height: 60,
//           color: color,
//         );
//       case 'triangle':
//         return CustomPaint(
//           size: Size(60, 60),
//           painter: TrianglePainter(color),
//         );
//       case 'oval':
//         return Container(
//           width: 60,
//           height: 40,
//           decoration: BoxDecoration(
//             color: color,
//             borderRadius: BorderRadius.circular(30),
//           ),
//         );
//       case 'star':
//         return CustomPaint(
//           size: Size(60, 60),
//           painter: StarPainter(color),
//         );
//       default:
//         return Container();
//     }
//   }

//   Widget buildDropTarget(String shapeType) {
//     return DragTarget<ShapeItem>(
//       onAccept: (item) => handleDrop(item, shapeType),
//       builder: (context, candidateData, rejectedData) {
//         return Container(
//           height: 100,
//           width: 100,
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.black, width: 2),
//             color: candidateData.isNotEmpty ? Colors.yellow[100] : Colors.grey[200],
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(shapeType.toUpperCase()),
//               SizedBox(height: 8),
//               Text('${sortedShapes[shapeType]?.length ?? 0}'),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   @override
//   void dispose() {
//     _confettiController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Separate the Shapes'),
//       ),
//       body: Stack(
//         children: [
//           Column(
//             children: [
//               SizedBox(height: 20),
//               Text('🧩 Drag the shapes into the correct boxes', style: TextStyle(fontSize: 18)),
//               SizedBox(height: 20),
//               Wrap(
//                 spacing: 10,
//                 runSpacing: 10,
//                 children: unsortedShapes.map((item) => buildDraggableShape(item)).toList(),
//               ),
//               Spacer(),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 10),
//                 child: Wrap(
//                   alignment: WrapAlignment.center,
//                   spacing: 10,
//                   runSpacing: 10,
//                   children: sortedShapes.keys.map((shape) => buildDropTarget(shape)).toList(),
//                 ),
//               ),
//               SizedBox(height: 40),
//             ],
//           ),
//           Align(
//             alignment: Alignment.topCenter,
//             child: ConfettiWidget(
//               confettiController: _confettiController,
//               blastDirection: pi / 2,
//               maxBlastForce: 20,
//               minBlastForce: 5,
//               emissionFrequency: 0.05,
//               numberOfParticles: 20,
//               gravity: 0.3,
//               shouldLoop: false,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class ShapeItem {
//   final String type;
//   final Color color;

//   ShapeItem({required this.type, required this.color});
// }

// class TrianglePainter extends CustomPainter {
//   final Color color;
//   TrianglePainter(this.color);

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()..color = color;
//     final path = Path()
//       ..moveTo(size.width / 2, 0)
//       ..lineTo(0, size.height)
//       ..lineTo(size.width, size.height)
//       ..close();
//     canvas.drawPath(path, paint);
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }

// class StarPainter extends CustomPainter {
//   final Color color;
//   StarPainter(this.color);

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()..color = color;
//     final path = Path();

//     double centerX = size.width / 2;
//     double centerY = size.height / 2;
//     double radius = size.width / 2;

//     for (int i = 0; i < 5; i++) {
//       double angle = (pi / 2) + (i * 2 * pi / 5);
//       double x = centerX + radius * cos(angle);
//       double y = centerY - radius * sin(angle);
//       if (i == 0) {
//         path.moveTo(x, y);
//       } else {
//         path.lineTo(x, y);
//       }
//     }

//     path.close();
//     canvas.drawPath(path, paint);
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }


import 'dart:async';

import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';

import 'drag_popup.dart';

class SeparateShapesVisualPage extends StatefulWidget {
  @override
  _SeparateShapesVisualPageState createState() => _SeparateShapesVisualPageState();
}

class _SeparateShapesVisualPageState extends State<SeparateShapesVisualPage> {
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
  
  ];

  late List<ShapeItem> currentShapes;

  Map<String, ShapeItem?> sortedShapes = {};

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    loadNewShapes();

      _cloudTimer = Timer.periodic(Duration(milliseconds: 10), (_) {
      setState(() {
        _cloudOffset1 += 0.5;
        _cloudOffset2 += 0.5;
        if (_cloudOffset1 > MediaQuery.of(context).size.width + 200)
          _cloudOffset1 = -200;
        if (_cloudOffset2 > MediaQuery.of(context).size.width + 200)
          _cloudOffset2 = -200;
      });
    });
  }

  void loadNewShapes() {
    setState(() {
      final shuffled = List<ShapeItem>.from(allShapes)..shuffle();
      currentShapes = shuffled.take(4).toList();
      sortedShapes = {
        for (var item in currentShapes) item.type: null,
      };
    });
  }

  void handleDrop(ShapeItem item, String targetShape) {
    setState(() {
      if (item.type == targetShape && sortedShapes[targetShape] == null) {
        currentShapes.remove(item);
        sortedShapes[targetShape] = item;

        if (currentShapes.isEmpty) {
          _confettiController.play();
        }
      }
    });
  }

  Widget buildDraggableShape(ShapeItem item) {
    return Draggable<ShapeItem>(
      data: item,
      feedback: shapeWidget(item.type, item.color, size: 60),
      childWhenDragging: Opacity(opacity: 0.3, child: shapeWidget(item.type, item.color, size: 60)),
      child: shapeWidget(item.type, item.color, size: 60),
    );
  }

  Widget buildDropTarget(String type) {
    return DragTarget<ShapeItem>(
      onWillAccept: (item) => item?.type == type,
      onAccept: (item) => handleDrop(item, type),
      builder: (context, candidateData, rejectedData) {
        final placedShape = sortedShapes[type];
        return Container(
          width: 80,
          height: 80,
          padding: EdgeInsets.all(4),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            color: candidateData.isNotEmpty ? Colors.yellow[100] : Colors.white,
          ),
          child: placedShape != null
              ? shapeWidget(type, placedShape.color, size: 70)
              : shapeOutline(type),
        );
      },
    );
  }

  Widget shapeOutline(String type) {
    switch (type) {
      case 'circle':
        return Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black26, width: 2),
          ),
        );
      case 'square':
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black26, width: 2),
          ),
        );
      case 'oval':
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.black26, width: 2),
          ),
        );
      case 'triangle':
        return CustomPaint(size: Size(70, 70), painter: TrianglePainter(Colors.black26, outline: true));
      case 'star':
        return CustomPaint(size: Size(70, 70), painter: StarPainter(Colors.black26, outline: true));
      default:
        return SizedBox();
    }
  }

  Widget shapeWidget(String type, Color color, {double size = 60}) {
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
          width: size,
          height: size * 0.6,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(size / 2)),
        );
      case 'triangle':
        return CustomPaint(size: Size(size, size), painter: TrianglePainter(color));
      case 'star':
        return CustomPaint(size: Size(size, size), painter: StarPainter(color));
      default:
        return SizedBox();
    }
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
      appBar: AppBar(title: Text(
  '👉 Drag the colorful Shapes ',
  textAlign: TextAlign.center,
  
  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple),
),
actions: [InkWell(onTap: ()=> showDialog(context: context, builder: (context)=>SettingsPopup()),
  child: Icon(Icons.settings))],),
      body: Stack(
        children: [
             Container(color: Colors.lightBlue[100]),
          Positioned(
            left: _cloudOffset1,
            top: 50,
            child: Image.asset('assets/images/cloud.webp', width: 120),
          ),
          Positioned(
            left: _cloudOffset2,
            top: 120,
            child: Image.asset('assets/images/cloud.webp', width: 180),
          ),
          Column(
            children: [
              SizedBox(height: 16),
              Text('🧩 Drag each shape into the matching outline!', style: TextStyle(fontSize: 18)),
              SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: currentShapes.map((item) => buildDraggableShape(item)).toList(),
              ),
              Spacer(),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                runSpacing: 20,
                children: sortedShapes.keys.map((type) => buildDropTarget(type)).toList(),
              ),
              SizedBox(height: 20),
              if (currentShapes.isEmpty)
                ElevatedButton(
                  onPressed: loadNewShapes,
                  child: Text('🎉 Next Shapes'),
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
              numberOfParticles: 20,
              gravity: 0.3,
            ),
          ),
        ],
      ),
    );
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


// class SeparateShapesPage extends StatefulWidget {
//   @override
//   _SeparateShapesPageState createState() => _SeparateShapesPageState();
// }

// class _SeparateShapesPageState extends State<SeparateShapesPage>
//     with SingleTickerProviderStateMixin {
//   late ConfettiController _confettiController;
//   late Timer _cloudTimer;
//   double _cloudOffset1 = 0;
//   double _cloudOffset2 = -300;

//   final List<ShapeItem> unsortedShapes = [
//     ShapeItem(type: 'circle', color: Colors.red),
//     ShapeItem(type: 'triangle', color: Colors.green),
//     ShapeItem(type: 'square', color: Colors.blue),
//     ShapeItem(type: 'oval', color: Colors.orange),
//     ShapeItem(type: 'star', color: Colors.purple),
//   ];

//   final Map<String, List<ShapeItem>> sortedShapes = {
//     'circle': [],
//     'triangle': [],
//     'square': [],
//     'oval': [],
//     'star': [],
//   };

//   @override
//   void initState() {
//     super.initState();
//     _confettiController =
//         ConfettiController(duration: const Duration(seconds: 3));

//     _cloudTimer = Timer.periodic(Duration(milliseconds: 30), (_) {
//       setState(() {
//         _cloudOffset1 += 0.5;
//         _cloudOffset2 += 0.5;
//         if (_cloudOffset1 > MediaQuery.of(context).size.width + 200)
//           _cloudOffset1 = -200;
//         if (_cloudOffset2 > MediaQuery.of(context).size.width + 200)
//           _cloudOffset2 = -200;
//       });
//     });
//   }

//   void handleDrop(ShapeItem item, String target) {
//     setState(() {
//       if (item.type == target) {
//         unsortedShapes.remove(item);
//         sortedShapes[target]!.add(item);
//         if (unsortedShapes.isEmpty) {
//           _confettiController.play();
//         }
//       }
//     });
//   }

//   Widget buildDraggableShape(ShapeItem item) {
//     return Draggable<ShapeItem>(
//       data: item,
//       feedback: shapeWidget(item.type, item.color, isDragging: true),
//       childWhenDragging:
//           Opacity(opacity: 0.3, child: shapeWidget(item.type, item.color)),
//       child: shapeWidget(item.type, item.color),
//     );
//   }

//   Widget shapeWidget(String type, Color color, {bool isDragging = false}) {
//     switch (type) {
//       case 'circle':
//         return Container(
//           width: 60,
//           height: 60,
//           decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//         );
//       case 'square':
//         return Container(
//           width: 60,
//           height: 60,
//           color: color,
//         );
//       case 'triangle':
//         return CustomPaint(size: Size(60, 60), painter: TrianglePainter(color));
//       case 'oval':
//         return Container(
//           width: 60,
//           height: 40,
//           decoration:
//               BoxDecoration(color: color, borderRadius: BorderRadius.circular(30)),
//         );
//       case 'star':
//         return CustomPaint(size: Size(60, 60), painter: StarPainter(color));
//       default:
//         return Container();
//     }
//   }

//   Widget buildDropTarget(String shapeType) {
//     return DragTarget<ShapeItem>(
//       onAccept: (item) => handleDrop(item, shapeType),
//       builder: (context, candidateData, rejectedData) {
//         return Container(
//           height: 100,
//           width: 100,
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.black, width: 2),
//             color: candidateData.isNotEmpty ? Colors.yellow[100] : Colors.grey[200],
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(shapeType.toUpperCase()),
//               SizedBox(height: 8),
//               Text('${sortedShapes[shapeType]?.length ?? 0}'),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   @override
//   void dispose() {
//     _cloudTimer.cancel();
//     _confettiController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Container(color: Colors.lightBlue[100]),
//           Positioned(
//             left: _cloudOffset1,
//             top: 50,
//             child: Image.asset('assets/cloud.png', width: 120),
//           ),
//           Positioned(
//             left: _cloudOffset2,
//             top: 120,
//             child: Image.asset('assets/cloud.png', width: 180),
//           ),
//           Column(
//             children: [
//               SizedBox(height: 60),
//               Text('☁️ Drag the shapes into the correct boxes',
//                   style: TextStyle(fontSize: 18, color: Colors.white)),
//               SizedBox(height: 20),
//               Wrap(
//                 spacing: 10,
//                 runSpacing: 10,
//                 children:
//                     unsortedShapes.map((item) => buildDraggableShape(item)).toList(),
//               ),
//               Spacer(),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 10),
//                 child: Wrap(
//                   alignment: WrapAlignment.center,
//                   spacing: 10,
//                   runSpacing: 10,
//                   children: sortedShapes.keys
//                       .map((shape) => buildDropTarget(shape))
//                       .toList(),
//                 ),
//               ),
//               SizedBox(height: 40),
//             ],
//           ),
//           Align(
//             alignment: Alignment.topCenter,
//             child: ConfettiWidget(
//               confettiController: _confettiController,
//               blastDirection: pi / 2,
//               maxBlastForce: 20,
//               minBlastForce: 5,
//               emissionFrequency: 0.05,
//               numberOfParticles: 20,
//               gravity: 0.3,
//               shouldLoop: false,
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

// class ShapeItem {
//   final String type;
//   final Color color;
//   ShapeItem({required this.type, required this.color});
// }

// class TrianglePainter extends CustomPainter {
//   final Color color;
//   TrianglePainter(this.color);
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()..color = color;
//     final path = Path()
//       ..moveTo(size.width / 2, 0)
//       ..lineTo(0, size.height)
//       ..lineTo(size.width, size.height)
//       ..close();
//     canvas.drawPath(path, paint);
//   }
//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }

// class StarPainter extends CustomPainter {
//   final Color color;
//   StarPainter(this.color);
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()..color = color;
//     final path = Path();
//     double centerX = size.width / 2;
//     double centerY = size.height / 2;
//     double radius = size.width / 2;
//     for (int i = 0; i < 5; i++) {
//       double angle = (pi / 2) + (i * 2 * pi / 5);
//       double x = centerX + radius * cos(angle);
//       double y = centerY - radius * sin(angle);
//       if (i == 0) {
//         path.moveTo(x, y);
//       } else {
//         path.lineTo(x, y);
//       }
//     }
//     path.close();
//     canvas.drawPath(path, paint);
//   }
//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }
