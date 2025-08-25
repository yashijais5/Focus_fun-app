// // // paste into a file, e.g. lib/maze_trace_page.dart
// // import 'dart:collection';
// // import 'dart:math';
// // import 'package:confetti/confetti.dart';
// // import 'package:flutter/material.dart';

// // class MazeTracePage extends StatefulWidget {
// //   const MazeTracePage({Key? key}) : super(key: key);

// //   @override
// //   State<MazeTracePage> createState() => _MazeTracePageState();
// // }

// // class _MazeTracePageState extends State<MazeTracePage> {
// //   final List<List<String>> _mazesAscii = [
// //     // Maze 1
// //     [
// //       "###########",
// //       "#S     #  #",
// //       "# #### ### #",
// //       "#   #     #",
// //       "### ### ###",
// //       "#     #   #",
// //       "###########",
// //     ],
// //     // Maze 2
// //     [
// //       "###########",
// //       "#S   #    #",
// //       "### # ### #",
// //       "#   #   # #",
// //       "# ### ### #",
// //       "#     #  E#",
// //       "###########",
// //     ],
// //     // Maze 3
// //     [
// //       "###########",
// //       "#S   #   E#",
// //       "# ## # ## #",
// //       "#    #    #",
// //       "### #######",
// //       "#         #",
// //       "###########",
// //     ],
// //     // Maze 4
// //     [
// //       "###########",
// //       "#S        #",
// //       "# ####### #",
// //       "# #     # #",
// //       "# # ### # #",
// //       "#   #   #E#",
// //       "###########",
// //     ],
// //     // Maze 5
// //     [
// //       "###########",
// //       "#S   #    #",
// //       "### ### # #",
// //       "#     # # #",
// //       "##### # ###",
// //       "#     #  E#",
// //       "###########",
// //     ],
// //     // Maze 6
// //     [
// //       "###########",
// //       "#S        #",
// //       "# ####### #",
// //       "#     #   #",
// //       "### # ### #",
// //       "#   #   E #",
// //       "###########",
// //     ],
// //     // Maze 7
// //     [
// //       "###########",
// //       "#S  ###   #",
// //       "# #   # # #",
// //       "# ### # # #",
// //       "#   #   #E#",
// //       "###########",
// //       "###########",
// //     ],
// //     // Maze 8
// //     [
// //       "###########",
// //       "#S    #   #",
// //       "### # ### #",
// //       "#   #     #",
// //       "# ### ### #",
// //       "#     #  E#",
// //       "###########",
// //     ],
// //     // Maze 9
// //     [
// //       "###########",
// //       "#S   #    #",
// //       "# # ### # #",
// //       "# #   # # #",
// //       "# ### # ###",
// //       "#     #  E#",
// //       "###########",
// //     ],
// //     // Maze 10
// //     [
// //       "###########",
// //       "#S        #",
// //       "# ### ### #",
// //       "# #     # #",
// //       "# # ### # #",
// //       "#   #   #E#",
// //       "###########",
// //     ],
// //   ];

// //   int _currentIndex = 0;
// //   late List<List<int>> _grid; // 1 = wall, 0 = path
// //   late Offset _startCell;
// //   late Offset _endCell;
// //   List<Offset> _pathCells = []; // sequence of grid coordinates for solution
// //   List<Offset> _pathCenters = []; // screen coordinates for centers
// //   Set<int> _tracedIndices = {};
// //   bool _completed = false;
// //    bool _mazeLoaded = false; 
// //   late ConfettiController _confettiController;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _confettiController = ConfettiController(duration: const Duration(milliseconds: 1400));
// //   }

// //   @override
// //   void dispose() {
// //     _confettiController.dispose();
// //     super.dispose();
// //   }
  
  
// //   void _loadMaze(BuildContext context) {
// //     final ascii = _mazesAscii[_currentIndex];
// //     final rows = ascii.length;
// //     final cols = ascii[0].length;
// //     _grid = List.generate(rows, (_) => List<int>.filled(cols, 1));
// //     _startCell = Offset.zero;
// //     _endCell = Offset.zero;

// //     for (int r = 0; r < rows; r++) {
// //       final line = ascii[r];
// //       for (int c = 0; c < line.length; c++) {
// //         final ch = line[c];
// //         if (ch == '#') {
// //           _grid[r][c] = 1;
// //         } else if (ch == ' ' || ch == '0') {
// //           _grid[r][c] = 0;
// //         } else if (ch == 'S') {
// //           _grid[r][c] = 0;
// //           _startCell = Offset(r.toDouble(), c.toDouble());
// //         } else if (ch == 'E') {
// //           _grid[r][c] = 0;
// //           _endCell = Offset(r.toDouble(), c.toDouble());
// //         } else {
// //           _grid[r][c] = 1;
// //         }
// //       }
// //     }

// //     // Fallback if not found: pick first/last open
// //     if (_startCell == Offset.zero) {
// //       outer:
// //       for (int r = 0; r < rows; r++) {
// //         for (int c = 0; c < cols; c++) {
// //           if (_grid[r][c] == 0) {
// //             _startCell = Offset(r.toDouble(), c.toDouble());
// //             break outer;
// //           }
// //         }
// //       }
// //     }
// //     if (_endCell == Offset.zero) {
// //       outer:
// //       for (int r = rows - 1; r >= 0; r--) {
// //         for (int c = cols - 1; c >= 0; c--) {
// //           if (_grid[r][c] == 0) {
// //             _endCell = Offset(r.toDouble(), c.toDouble());
// //             break outer;
// //           }
// //         }
// //       }
// //     }

// //     // find solution path (BFS)
// //     _pathCells = _bfsPath(_grid, _startCell, _endCell);
// //     // clear progress
// //     _tracedIndices.clear();
// //     _completed = false;
// //   }
// //    @override
// //   void didChangeDependencies() {
// //     super.didChangeDependencies();
// //     if (!_mazeLoaded) {
// //       _loadMaze(context);
// //       _mazeLoaded = true;
// //     }
// //   }
// //   List<Offset> _bfsPath(List<List<int>> grid, Offset start, Offset end) {
// //     final rows = grid.length;
// //     final cols = grid[0].length;
// //     final startR = start.dx.toInt();
// //     final startC = start.dy.toInt();
// //     final endR = end.dx.toInt();
// //     final endC = end.dy.toInt();
// //     final visited = List.generate(rows, (_) => List<bool>.filled(cols, false));
// //     final parent = List.generate(rows, (_) => List<Offset?>.filled(cols, null));
// //     final q = Queue<Offset>();
// //     q.add(Offset(startR.toDouble(), startC.toDouble()));
// //     visited[startR][startC] = true;

// //     final dirs = [
// //       Offset(1, 0),
// //       Offset(-1, 0),
// //       Offset(0, 1),
// //       Offset(0, -1),
// //     ];

// //     while (q.isNotEmpty) {
// //       final cur = q.removeFirst();
// //       final r = cur.dx.toInt();
// //       final c = cur.dy.toInt();
// //       if (r == endR && c == endC) {
// //         // reconstruct
// //         List<Offset> path = [];
// //         Offset? curP = cur;
// //         while (curP != null) {
// //           path.add(curP);
// //           curP = parent[curP.dx.toInt()][curP.dy.toInt()];
// //         }
// //         return path.reversed.toList();
// //       }
// //       for (final d in dirs) {
// //         final nr = r + d.dx.toInt();
// //         final nc = c + d.dy.toInt();
// //         if (nr >= 0 && nr < rows && nc >= 0 && nc < cols && !visited[nr][nc] && grid[nr][nc] == 0) {
// //           visited[nr][nc] = true;
// //           parent[nr][nc] = cur;
// //           q.add(Offset(nr.toDouble(), nc.toDouble()));
// //         }
// //       }
// //     }
// //     return []; // no path
// //   }
 
// //   void _onPan(Offset localPos, Size size) {
// //     if (_pathCells.isEmpty) return;
// //     // ensure path centers computed
// //     if (_pathCenters.isEmpty) return;
// //     // find closest path index
// //     for (int i = 0; i < _pathCenters.length; i++) {
// //       final d = (_pathCenters[i] - localPos).distance;
// //       if (d < max(24.0, _cellSize(size) * 0.35)) {
// //         _tracedIndices.add(i);
// //       }
// //     }
// //     // check completion
// //     if (!_completed && _tracedIndices.length >= (_pathCenters.length * 0.85).ceil()) {
// //       _completed = true;
// //       _confettiController.play();
// //       // after short delay move to next maze
// //       Future.delayed(const Duration(milliseconds: 900), () {
// //         setState(() {
// //           _currentIndex = (_currentIndex + 1) % _mazesAscii.length;
// //           _pathCenters = [];
// //           _loadMaze(context);
// //         });
// //       });
// //     }
// //     setState(() {});
// //   }

// //   double _cellSize(Size size) {
// //     final rows = _grid.length;
// //     final cols = _grid[0].length;
// //     final cw = size.width / cols;
// //     final ch = size.height / rows;
// //     return min(cw, ch);
// //   }

// //   void _computePathCenters(Size size) {
// //     _pathCenters = [];
// //     if (_grid.isEmpty) return;
// //     final rows = _grid.length;
// //     final cols = _grid[0].length;
// //     final cell = _cellSize(size);
// //     // compute drawing origin to center the maze
// //     final totalW = cols * cell;
// //     final totalH = rows * cell;
// //     final offsetX = (size.width - totalW) / 2;
// //     final offsetY = (size.height - totalH) / 2 - 20; // nudge up a bit
// //     for (final cellCoord in _pathCells) {
// //       final r = cellCoord.dx.toInt();
// //       final c = cellCoord.dy.toInt();
// //       final center = Offset(offsetX + (c + 0.5) * cell, offsetY + (r + 0.5) * cell);
// //       _pathCenters.add(center);
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     // Load maze if not loaded or changed
// //     if (_grid == null || _grid.isEmpty) {
// //       _loadMaze(context);
// //     }

// //     return Scaffold(
// //       backgroundColor: const Color(0xFF0F1724),
// //       appBar: AppBar(title: const Text('Kids Maze Trace')),
// //       body: LayoutBuilder(
// //         builder: (context, bc) {
// //           final size = bc.biggest;
// //           // compute grid if not already
// //           if (_grid.isEmpty) {
// //             _loadMaze(context);
// //           }
// //           // compute _pathCenters for current size
// //           _computePathCenters(size);

// //           return GestureDetector(
// //             onPanUpdate: (d) => _onPan(d.localPosition, size),
// //             onTapDown: (d) => _onPan(d.localPosition, size),
// //             child: Stack(
// //               children: [
// //                 CustomPaint(
// //                   size: size,
// //                   painter: _MazePainter(
// //                     ascii: _mazesAscii[_currentIndex],
// //                     grid: _grid,
// //                     pathCenters: _pathCenters,
// //                     tracedIndices: _tracedIndices,
// //                     completed: _completed,
// //                   ),
// //                 ),
// //                 // confetti
// //                 Align(
// //                   alignment: Alignment.topCenter,
// //                   child: ConfettiWidget(
// //                     confettiController: _confettiController,
// //                     blastDirectionality: BlastDirectionality.explosive,
// //                     shouldLoop: false,
// //                     colors: const [Colors.red, Colors.green, Colors.blue, Colors.orange, Colors.purple],
// //                     numberOfParticles: 20,
// //                     gravity: 0.2,
// //                   ),
// //                 ),
// //                 // info
// //                 Positioned(
// //                   right: 12,
// //                   top: 12,
// //                   child: Container(
// //                     padding: const EdgeInsets.all(8),
// //                     decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(8)),
// //                     child: Text('Maze ${_currentIndex + 1}/10', style: const TextStyle(color: Colors.white)),
// //                   ),
// //                 ),
// //                 Positioned(
// //                   left: 12,
// //                   top: 12,
// //                   child: TextButton.icon(
// //                     style: TextButton.styleFrom(backgroundColor: Colors.white12),
// //                     onPressed: () {
// //                       setState(() {
// //                         _currentIndex = (_currentIndex + 1) % _mazesAscii.length;
// //                         _pathCenters = [];
// //                         _loadMaze(context);
// //                       });
// //                     },
// //                     icon: const Icon(Icons.skip_next, color: Colors.white),
// //                     label: const Text('Skip', style: TextStyle(color: Colors.white)),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }

// // class _MazePainter extends CustomPainter {
// //   final List<String> ascii;
// //   final List<List<int>> grid;
// //   final List<Offset> pathCenters;
// //   final Set<int> tracedIndices;
// //   final bool completed;

// //   _MazePainter({
// //     required this.ascii,
// //     required this.grid,
// //     required this.pathCenters,
// //     required this.tracedIndices,
// //     required this.completed,
// //   });

// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     if (grid.isEmpty) return;
// //     final rows = grid.length;
// //     final cols = grid[0].length;
// //     final cellW = min(size.width / cols, size.height / rows);
// //     final totalW = cols * cellW;
// //     final totalH = rows * cellW;
// //     final offsetX = (size.width - totalW) / 2;
// //     final offsetY = (size.height - totalH) / 2 - 20;

// //     // background soft
// //     final bgPaint = Paint()..shader = const LinearGradient(colors: [Color(0xFF0F1724), Color(0xFF0B1220)]).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
// //     canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

// //     // draw walls
// //     final wallPaint = Paint()..color = Colors.blueGrey.shade900;
// //     for (int r = 0; r < rows; r++) {
// //       for (int c = 0; c < cols; c++) {
// //         if (grid[r][c] == 1) {
// //           final left = offsetX + c * cellW;
// //           final top = offsetY + r * cellW;
// //           final rect = Rect.fromLTWH(left + 2, top + 2, cellW - 4, cellW - 4);
// //           canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(6)), wallPaint);
// //         }
// //       }
// //     }

// //     // draw faint guideline (optional) - comment out to hide hints
// //     final guidePaint = Paint()
// //       ..color = Colors.white.withOpacity(0.06)
// //       ..style = PaintingStyle.stroke
// //       ..strokeWidth = 8
// //       ..strokeCap = StrokeCap.round;
// //     if (pathCenters.isNotEmpty) {
// //       final path = Path();
// //       path.moveTo(pathCenters[0].dx, pathCenters[0].dy);
// //       for (int i = 1; i < pathCenters.length; i++) {
// //         path.lineTo(pathCenters[i].dx, pathCenters[i].dy);
// //       }
// //       canvas.drawPath(path, guidePaint);
// //     }

// //     // draw traced portion
// //     if (tracedIndices.isNotEmpty) {
// //       final tracedPaint = Paint()
// //         ..color = Colors.amberAccent
// //         ..style = PaintingStyle.stroke
// //         ..strokeWidth = cellW * 0.35
// //         ..strokeCap = StrokeCap.round
// //         ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

// //       final tracedPath = Path();
// //       final sorted = tracedIndices.toList()..sort();
// //       bool started = false;
// //       for (final idx in sorted) {
// //         if (idx < pathCenters.length) {
// //           final p = pathCenters[idx];
// //           if (!started) {
// //             tracedPath.moveTo(p.dx, p.dy);
// //             started = true;
// //           } else {
// //             tracedPath.lineTo(p.dx, p.dy);
// //           }
// //         }
// //       }
// //       canvas.drawPath(tracedPath, tracedPaint);
// //     }

// //     // draw start and end markers
// //     if (pathCenters.isNotEmpty) {
// //       final start = pathCenters.first;
// //       final end = pathCenters.last;
// //       final startPaint = Paint()..color = Colors.greenAccent;
// //       final endPaint = Paint()..color = Colors.redAccent;
// //       canvas.drawCircle(start, cellW * 0.22, startPaint);
// //       canvas.drawCircle(end, cellW * 0.22, endPaint);

// //       // arrow at end (white)
// //       final metricsPath = Path();
// //       metricsPath.moveTo(end.dx, end.dy); // just use small V
// //       final arrow = Path()
// //         ..moveTo(end.dx, end.dy)
// //         ..lineTo(end.dx - cellW * 0.5 * cos(pi / 6), end.dy - cellW * 0.5 * sin(pi / 6))
// //         ..moveTo(end.dx, end.dy)
// //         ..lineTo(end.dx - cellW * 0.5 * cos(-pi / 6), end.dy - cellW * 0.5 * sin(-pi / 6));
// //       final arrowPaint = Paint()
// //         ..color = Colors.white
// //         ..style = PaintingStyle.stroke
// //         ..strokeWidth = 4.0
// //         ..strokeCap = StrokeCap.round;
// //       canvas.drawPath(arrow, arrowPaint);
// //     }

// //     // overlay message
// //     if (completed) {
// //       final textPainter = TextPainter(
// //         text: TextSpan(
// //           text: 'Well done!',
// //           style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
// //         ),
// //         textDirection: TextDirection.ltr,
// //       )..layout();
// //       textPainter.paint(canvas, Offset(size.width / 2 - textPainter.width / 2, 30));
// //     }
// //   }

// //   @override
// //   bool shouldRepaint(covariant _MazePainter oldDelegate) {
// //     return oldDelegate.tracedIndices != tracedIndices || oldDelegate.completed != completed || oldDelegate.pathCenters.length != pathCenters.length;
// //   }
// // }

// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:confetti/confetti.dart';
// import 'package:google_fonts/google_fonts.dart';







// class MazeTracePage extends StatefulWidget {
//   const MazeTracePage({Key? key}) : super(key: key);

//   @override
//   State<MazeTracePage> createState() => _MazeTracePageState();
// }

// class _MazeTracePageState extends State<MazeTracePage> {
//   int _currentIndex = 0;
//   List<Offset> tracedPoints = [];
//   late List<List<String>> _mazesAscii;
//   late ConfettiController _confettiController;
// bool _celebrating = false;
//   @override
//   void initState() {
//     super.initState();
//     _mazesAscii = _generateMazes();
//     _loadMaze();
//       _confettiController =
//       ConfettiController(duration: const Duration(seconds: 2));
//   }
//    @override
//   void dispose() {
//   _confettiController.dispose();
//   super.dispose();
// }
//   void _loadMaze() {
//     tracedPoints.clear();
//     if (_currentIndex < 0 || _currentIndex >= _mazesAscii.length) {
//       _currentIndex = 0; // Safe index guard
//     }
//     setState(() {});
//   }
 

//   void _onPan(Offset localPosition, Size size) {
//     final maze = _mazesAscii[_currentIndex];
//     final rows = maze.length;
//     final cols = maze[0].length;

//     // Fit maze in available space
//     double cellSize = min(size.width / cols, size.height / rows);
//     double offsetX = (size.width - cols * cellSize) / 2;
//     double offsetY = (size.height - rows * cellSize) / 2;

//     // Only add points if inside maze bounds
//     if (localPosition.dx >= offsetX &&
//         localPosition.dx <= offsetX + cols * cellSize &&
//         localPosition.dy >= offsetY &&
//         localPosition.dy <= offsetY + rows * cellSize) {
//       setState(() {
//         tracedPoints.add(localPosition);
//       });
//     }
//   }

//   void _nextMaze() {
//     setState(() {
//       _currentIndex = (_currentIndex + 1) % _mazesAscii.length;
//       _loadMaze();
//     });
//   }

//   void _previousMaze() {
//     setState(() {
//       _currentIndex =
//           (_currentIndex - 1 + _mazesAscii.length) % _mazesAscii.length;
//       _loadMaze();
//     });
//   }

//   List<List<String>> _generateMazes() {
//     return [
//       [
//         "###########",
//         "#S     #  #",
//         "# ### ### #",
//         "#   #   # #",
//         "### ### # #",
//         "#     #  E#",
//         "###########",
//       ],
//       [
//         "###########",
//         "#S #     E#",
//         "# ### ### #",
//         "#   #   # #",
//         "# ### ### #",
//         "#     #   #",
//         "###########",
//       ],
//       [
//         "###########",
//         "#S   #    #",
//         "# ## ### ##",
//         "#    #    #",
//         "### #### ##",
//         "#     #  E#",
//         "###########",
//       ],
//       [
//         "###########",
//         "#S   #   E#",
//         "# ### ### #",
//         "# #     # #",
//         "# ### ### #",
//         "#   #     #",
//         "###########",
//       ],
//       [
//         "###########",
//         "#S     #  #",
//         "### ### ## #",
//         "#     #   #",
//         "# ### ### #",
//         "#   #   E #",
//         "###########",
//       ],
//       [
//         "###########",
//         "#S  #     #",
//         "# ## ### ##",
//         "#    #    #",
//         "### ### ###",
//         "#   #   E #",
//         "###########",
//       ],
//       [
//         "###########",
//         "#S #   #  #",
//         "# ### ### #",
//         "#   #     #",
//         "### ### ###",
//         "#   #   E #",
//         "###########",
//       ],
//       [
//         "###########",
//         "#S   #   E#",
//         "### ### ###",
//         "#     #   #",
//         "# ### ### #",
//         "#   #     #",
//         "###########",
//       ],
//       [
//         "###########",
//         "#S     #  #",
//         "# ## ### ##",
//         "#    #    #",
//         "# ### ### #",
//         "#   #   E #",
//         "###########",
//       ],
//       [
//         "###########",
//         "#S  #     #",
//         "# ## ### ##",
//         "#    #    #",
//         "# ### ### #",
//         "#   #   E #",
//         "###########",
//       ],
//     ];
//   }
//   void _checkReachedEnd(Size size) {
//   final maze = _mazesAscii[_currentIndex];
//   final rows = maze.length;
//   final cols = maze[0].length;
//   double cellSize = min(size.width / cols, size.height / rows);
//   double offsetX = (size.width - cols * cellSize) / 2;
//   double offsetY = (size.height - rows * cellSize) / 2;

//   for (int y = 0; y < rows; y++) {
//     for (int x = 0; x < cols; x++) {
//       if (maze[y][x] == 'E') {
//         final rect = Rect.fromLTWH(
//           offsetX + x * cellSize,
//           offsetY + y * cellSize,
//           cellSize,
//           cellSize,
//         );
//         if (tracedPoints.isNotEmpty &&
//             rect.contains(tracedPoints.last) &&
//             !_celebrating) {
//           _celebrating = true;
//           _confettiController.play();
//           Future.delayed(const Duration(seconds: 2), () {
//             _celebrating = false;
//             _nextMaze();
//           });
//         }
//       }
//     }
//   }
// }

//   @override
// Widget build(BuildContext context) {
//   final maze = _mazesAscii[_currentIndex];

//   return Scaffold(
//     backgroundColor: Colors.lightBlue[100],
//     appBar: AppBar(
//       backgroundColor: Colors.pinkAccent,
//       elevation: 6,
//       title: Text(
//         "Maze ${_currentIndex + 1} / ${_mazesAscii.length}",
//         style: GoogleFonts.fredoka(
//           fontSize: 24,
//           color: Colors.white,
//         ),
//       ),
//       centerTitle: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//       ),
//     ),
//     body: SafeArea(
//       child: Column(
//         children: [
//           Expanded(
//             child: Container(
//               margin: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(20),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black26,
//                     blurRadius: 6,
//                     offset: Offset(0, 3),
//                   )
//                 ],
//               ),
//               child: LayoutBuilder(
//                 builder: (context, constraints) {
//                   return Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       GestureDetector(
//                         onPanUpdate: (details) {
//                           _onPan(details.localPosition, constraints.biggest);
//                           _checkReachedEnd(constraints.biggest);
//                         },
//                         child: CustomPaint(
//                           size: Size.infinite,
//                           painter: MazePainter(
//                             maze,
//                             tracedPoints,
//                           ),
//                         ),
//                       ),
//                       ConfettiWidget(
//                         confettiController: _confettiController,
//                         blastDirectionality: BlastDirectionality.explosive,
//                         numberOfParticles: 30,
//                         gravity: 0.4,
//                       ),
//                     ],
//                   );
//                 },
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.only(bottom: 12, top: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.orangeAccent,
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
//                     textStyle: GoogleFonts.balooBhaijaan2(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                     elevation: 5,
//                   ),
//                   onPressed: _previousMaze,
//                   child: const Text("⬅ Back"),
//                 ),
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.greenAccent,
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
//                     textStyle: GoogleFonts.balooBhaijaan2(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                     elevation: 5,
//                   ),
//                   onPressed: _nextMaze,
//                   child: const Text("Next ➡"),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }
// }

// class MazePainter extends CustomPainter {
//   final List<String> maze;
//   final List<Offset> tracedPoints;

//   MazePainter(this.maze, this.tracedPoints);

//   @override
//   void paint(Canvas canvas, Size size) {
//     final rows = maze.length;
//     final cols = maze[0].length;

//     final cellSize = min(size.width / cols, size.height / rows);
//     final offsetX = (size.width - cols * cellSize) / 2;
//     final offsetY = (size.height - rows * cellSize) / 2;

//     final wallPaint = Paint()
//       ..color = Colors.deepPurple
//       ..style = PaintingStyle.fill;
//     final startPaint = Paint()..color = Colors.green;
//     final endPaint = Paint()..color = Colors.red;

//     // Draw maze
//     for (int y = 0; y < rows; y++) {
//       for (int x = 0; x < cols; x++) {
//         final rect = Rect.fromLTWH(
//           offsetX + x * cellSize,
//           offsetY + y * cellSize,
//           cellSize,
//           cellSize,
//         );
//         if (maze[y][x] == '#') {
//           canvas.drawRect(rect, wallPaint);
//         } else if (maze[y][x] == 'S') {
//           canvas.drawRect(rect, startPaint);
//         } else if (maze[y][x] == 'E') {
//           canvas.drawRect(rect, endPaint);
//         }
//       }
//     }

//     // Draw traced path
//     final tracePaint = Paint()
//       ..color = Colors.orange
//       ..strokeWidth = cellSize * 0.3
//       ..style = PaintingStyle.stroke
//       ..strokeCap = StrokeCap.round;

//     for (int i = 0; i < tracedPoints.length - 1; i++) {
//       canvas.drawLine(tracedPoints[i], tracedPoints[i + 1], tracePaint);
//     }
//   }

//   @override
//   bool shouldRepaint(covariant MazePainter oldDelegate) => true;
// }

import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;
    //show Image, ImageByteFormat, Paragraph, ParagraphBuilder, ParagraphConstraints, ParagraphStyle, TextStyle, PictureRecorder;

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

//import 'package:flutter_application_12/new game/level.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MazeGame extends FlameGame with TapDetector, HasCollisionDetection {
  // ---------- Levels ----------
  int level = 1;
  final int maxLevels = 8;

  // ---------- Maze ----------
  late Maze _maze;
  late double cellSize;
  late double wallWidth;
  final double outerPadding = 16;
  late Rect mazeRect;

  // ---------- Collision mask ----------
  ui.Image? _collisionMask;
  ByteData? _maskBytes;
  int? _maskWidth, _maskHeight;

  // ---------- Start / End ----------
  late Offset _startPx;
  late Offset _endPx;
  final double endRadius = 16;

  // ---------- Player ----------
  late Offset _playerPos;
  Offset? _moveDir;
  final double _playerSpeed = 50;
  final double _probeStepMin = 1.0;

  // ---------- Timer ----------
  final double _levelTimeSec = 60; // 15 seconds
  double _timeLeft = 15;

  // ---------- Keys & Doors ----------
  late List<Offset> _keyPositions;
  Set<int> _collectedKeys = {};
  final int _numKeys = 3; // total keys per level
  final double _keyRadius = 10.0;

  // ---------- UI / State ----------
  final Random _rng = Random();
  bool _levelTransitioning = false;
  final double _backButtonSize = 44.0;
  late Rect _backButtonRect;
  SpriteComponent? background;

  @override
  Future<void> onLoad() async {
    await _loadLevel(level, rebuild: false);
  }

  Future<void> _loadLevel(int lvl, {required bool rebuild}) async {
    _levelTransitioning = false;

    // Reset timer
    _timeLeft = _levelTimeSec;

    // Background
    background?.removeFromParent();
    background = SpriteComponent()
      ..sprite = await loadSprite('background4.png')
      ..size = size
      ..anchor = Anchor.topLeft
      ..position = Vector2.zero();
    add(background!);

    // Maze size per level
    final sizeList = [
      const Size(4, 4),
      const Size(5, 5),
      const Size(6, 6),
      const Size(7, 7),
      const Size(8, 8),
      const Size(9, 9),
      const Size(10, 10),
    ];
    final idx = (lvl - 1).clamp(0, sizeList.length - 1);
    final cols = sizeList[idx].width.toInt();
    final rows = sizeList[idx].height.toInt();

    _maze = MazeGenerator.generate(cols, rows, _rng);

    final shortest = min(size.x, size.y);
    final idealCell = shortest / (cols + 4);
    cellSize = idealCell.clamp(22.0, 48.0);
    wallWidth = max(2.0, cellSize * 0.12);

    final mazeW = cols * cellSize;
    final mazeH = rows * cellSize;
    final left = (size.x - mazeW) / 2;
    final top = (size.y - mazeH) / 2 + 40;
    mazeRect = Rect.fromLTWH(left, top, mazeW, mazeH);

    _backButtonRect = Rect.fromLTWH(16, 16, _backButtonSize, _backButtonSize);

    _preparePoints();
    await _buildCollisionMask();

    _playerPos = _startPx;
    _moveDir = null;
  }

  void _preparePoints() {
    Offset cellCenter(int c, int r) => Offset(
          mazeRect.left + c * cellSize + cellSize / 2,
          mazeRect.top + r * cellSize + cellSize / 2,
        );

    _startPx = cellCenter(0, 0);
    _endPx = cellCenter(_maze.cols - 1, _maze.rows - 1);

    // Place keys randomly in cells except start and end
    _keyPositions = [];
    _collectedKeys.clear();
    final rng = Random();
    while (_keyPositions.length < _numKeys) {
      final c = rng.nextInt(_maze.cols);
      final r = rng.nextInt(_maze.rows);
      final pos = cellCenter(c, r);
      if ((pos - _startPx).distance < cellSize * 1.5) continue;
      if ((pos - _endPx).distance < cellSize * 1.5) continue;
      if (!_keyPositions.contains(pos)) _keyPositions.add(pos);
    }
  }

  Future<void> _buildCollisionMask() async {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder, Rect.fromLTWH(0, 0, size.x, size.y));

    final wallPaintMask = Paint()..color = const Color(0xFF000000);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), wallPaintMask);

    final corridorPaintMask = Paint()..color = const Color(0xFFFFFFFF);
    canvas.drawRect(mazeRect, corridorPaintMask);

    final wallPaint = Paint()..color = const Color(0xFF000000);

    Rect wallRectH(int c, int r) {
      final x = mazeRect.left + c * cellSize;
      final y = mazeRect.top + r * cellSize;
      return Rect.fromLTWH(x, y - wallWidth / 2, cellSize, wallWidth);
    }

    Rect wallRectV(int c, int r) {
      final x = mazeRect.left + c * cellSize;
      final y = mazeRect.top + r * cellSize;
      return Rect.fromLTWH(x - wallWidth / 2, y, wallWidth, cellSize);
    }

    // Outer border
    canvas.drawRect(
      Rect.fromLTWH(mazeRect.left - wallWidth / 2, mazeRect.top - wallWidth / 2,
          mazeRect.width + wallWidth, wallWidth),
      wallPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(mazeRect.left - wallWidth / 2, mazeRect.bottom - wallWidth / 2,
          mazeRect.width + wallWidth, wallWidth),
      wallPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(mazeRect.left - wallWidth / 2, mazeRect.top - wallWidth / 2,
          wallWidth, mazeRect.height + wallWidth),
      wallPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(mazeRect.right - wallWidth / 2, mazeRect.top - wallWidth / 2,
          wallWidth, mazeRect.height + wallWidth),
      wallPaint,
    );

    // Inner walls
    for (int r = 0; r < _maze.rows; r++) {
      for (int c = 0; c < _maze.cols; c++) {
        final cell = _maze.cell(c, r);
        if (cell.top) canvas.drawRect(wallRectH(c, r), wallPaint);
        if (cell.left) canvas.drawRect(wallRectV(c, r), wallPaint);
        if (cell.right) canvas.drawRect(wallRectV(c + 1, r), wallPaint);
        if (cell.bottom) canvas.drawRect(wallRectH(c, r + 1), wallPaint);
      }
    }

    final picture = recorder.endRecording();
    final img = await picture.toImage(size.x.toInt(), size.y.toInt());
    _collisionMask = img;
    _maskWidth = img.width;
    _maskHeight = img.height;
    _maskBytes = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
  }

  bool _isWalkablePixel(Offset world) {
    final bytes = _maskBytes;
    if (bytes == null || _maskWidth == null || _maskHeight == null) return true;

    final x = world.dx.round().clamp(0, _maskWidth! - 1);
    final y = world.dy.round().clamp(0, _maskHeight! - 1);
    final idx = (y * _maskWidth! + x) * 4;

    final r = bytes.getUint8(idx);
    final g = bytes.getUint8(idx + 1);
    final b = bytes.getUint8(idx + 2);
    final luminance = (0.2126 * r + 0.7152 * g + 0.0722 * b);

    return luminance > 64;
  }

  bool _isWalkable(Offset world) {
    final double playerRadius = cellSize * 0.18;
    final double safeMargin = 4.0;
    final double sampleStep = max(1.0, playerRadius / 1);

    for (double dx = -playerRadius - safeMargin; dx <= playerRadius + safeMargin; dx += sampleStep) {
      for (double dy = -playerRadius - safeMargin; dy <= playerRadius + safeMargin; dy += sampleStep) {
        final check = world + Offset(dx, dy);
        if (!_isWalkablePixel(check)) return false;
      }
    }
    return true;
  }

  @override
  void onTapDown(TapDownInfo info) {
    if (_levelTransitioning) return;

    final tap = info.eventPosition.global.toOffset();
    if (_backButtonRect.contains(tap)) {
      _onBackButtonPressed();
      return;
    }

    final dx = tap.dx - _playerPos.dx;
    final dy = tap.dy - _playerPos.dy;
    if (dx.abs() > dy.abs()) {
      _moveDir = dx > 0 ? const Offset(1, 0) : const Offset(-1, 0);
    } else {
      _moveDir = dy > 0 ? const Offset(0, 1) : const Offset(0, -1);
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (_levelTransitioning) return;

    _timeLeft -= dt;
    if (_timeLeft <= 0) {
      restartLevel();
      return;
    }

    if (_moveDir != null) {
      final double frameDist = max(_playerSpeed * dt, _probeStepMin);
      const double probeSize = 3.0;
      final int steps = max(1, (frameDist / probeSize).ceil());
      final Offset stepVec = _moveDir! * (frameDist / steps);

      for (int i = 0; i < steps; i++) {
        final next = _playerPos + stepVec;
        if (_isWalkable(next)) {
          _playerPos = next;

          // Collect keys
          for (int i = 0; i < _keyPositions.length; i++) {
            if (!_collectedKeys.contains(i) &&
                (_playerPos - _keyPositions[i]).distance <= _keyRadius + cellSize * 0.22) {
              _collectedKeys.add(i);
            }
          }

          // Win check
          if (_collectedKeys.length == _numKeys &&
              (_playerPos - _endPx).distance <= endRadius + 4) {
            _onLevelCompleted();
            break;
          }
        } else {
          _moveDir = null;
          break;
        }
      }
    }
  }

  void _onLevelCompleted() {
    if (_levelTransitioning) return;
    _levelTransitioning = true;
    _moveDir = null;
    overlays.add('congrats');
    Future.delayed(const Duration(seconds: 2), () async {
      overlays.remove('congrats');
      await nextLevel();
    });
  }

  Future<void> restartLevel() async {
    await _loadLevel(level, rebuild: true);
  }

  Future<void> nextLevel() async {
    if (level < maxLevels) {
      level++;
    } else {
      level = 1;
      overlays.add('completed');
      Future.delayed(const Duration(seconds: 3), () {
        overlays.remove('completed');
      });
    }
    await _loadLevel(level, rebuild: true);
  }

  void _onBackButtonPressed() {
    if (navigatorKey.currentContext != null) {
      Navigator.of(navigatorKey.currentContext!).maybePop();
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    _drawMaze(canvas);
    _drawLevelLabel(canvas);
    _drawStartEnd(canvas);
    _drawBackButton(canvas);
    _drawPlayer(canvas);
  }

  void _drawLevelLabel(Canvas canvas) {
    final text = 'Level $level';
    final ts = ui.TextStyle(color: Colors.white, fontSize: 16);
    final ps = ui.ParagraphStyle(textAlign: TextAlign.center);
    final pb = ui.ParagraphBuilder(ps)..pushStyle(ts)..addText(text);
    final p = pb.build()..layout(ui.ParagraphConstraints(width: size.x));
    canvas.drawParagraph(p, Offset(0, 75));
  }

  void _drawMaze(Canvas canvas) {
    final corridorPaint = Paint()..color = const Color(0xFFEFF3FA);
    canvas.drawRect(mazeRect, corridorPaint);

    final wallPaint = Paint()..color = const Color(0xFF1F2937);

    Rect wallRectH(int c, int r) {
      final x = mazeRect.left + c * cellSize;
      final y = mazeRect.top + r * cellSize;
      return Rect.fromLTWH(x, y - wallWidth / 2, cellSize, wallWidth);
    }

    Rect wallRectV(int c, int r) {
      final x = mazeRect.left + c * cellSize;
      final y = mazeRect.top + r * cellSize;
      return Rect.fromLTWH(x - wallWidth / 2, y, wallWidth, cellSize);
    }

    // Outer border
    canvas.drawRect(
      Rect.fromLTWH(mazeRect.left - wallWidth / 2, mazeRect.top - wallWidth / 2,
          mazeRect.width + wallWidth, wallWidth),
      wallPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(mazeRect.left - wallWidth / 2, mazeRect.bottom - wallWidth / 2,
          mazeRect.width + wallWidth, wallWidth),
      wallPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(mazeRect.left - wallWidth / 2, mazeRect.top - wallWidth / 2,
          wallWidth, mazeRect.height + wallWidth),
      wallPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(mazeRect.right - wallWidth / 2, mazeRect.top - wallWidth / 2,
          wallWidth, mazeRect.height + wallWidth),
      wallPaint,
    );

    for (int r = 0; r < _maze.rows; r++) {
      for (int c = 0; c < _maze.cols; c++) {
        final cell = _maze.cell(c, r);
        if (cell.top) canvas.drawRect(wallRectH(c, r), wallPaint);
        if (cell.left) canvas.drawRect(wallRectV(c, r), wallPaint);
        if (cell.right) canvas.drawRect(wallRectV(c + 1, r), wallPaint);
        if (cell.bottom) canvas.drawRect(wallRectH(c, r + 1), wallPaint);
      }
    }
  }

  void _drawStartEnd(Canvas canvas) {
    final startPaint = Paint()..color = Colors.green;
    final endPaint = Paint()
      ..color = (_collectedKeys.length == _numKeys) ? Colors.red : Colors.grey;

    canvas.drawCircle(_startPx, endRadius * 0.8, startPaint);
    canvas.drawCircle(_endPx, endRadius, endPaint);
  }

  void _drawBackButton(Canvas canvas) {
    final paint = Paint()..color = Colors.blue;
    canvas.drawRect(_backButtonRect, paint);
  }

  void _drawPlayer(Canvas canvas) {
    final playerPaint = Paint()..color = const Color(0xFFEF4444);
    canvas.drawCircle(_playerPos, cellSize * 0.18, playerPaint);

    if (_moveDir != null) {
      final tip = _playerPos + _moveDir! * (cellSize * 0.18);
      final line = Paint()
        ..color = Colors.white
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(_playerPos, tip, line);
    }

    // Draw keys
    final keyPaint = Paint()..color = const Color(0xFFFFD700);
    for (int i = 0; i < _keyPositions.length; i++) {
      if (!_collectedKeys.contains(i)) {
        canvas.drawCircle(_keyPositions[i], _keyRadius, keyPaint);
      }
    }

    // Draw timer
    final timerText = _timeLeft.ceil().toString();
    final ts = ui.TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold);
    final ps = ui.ParagraphStyle(textAlign: TextAlign.center);
    final pb = ui.ParagraphBuilder(ps)..pushStyle(ts)..addText('⏱ $timerText s');
    final p = pb.build()..layout(ui.ParagraphConstraints(width: size.x));
    canvas.drawParagraph(p, Offset(-130, 130));

    // Draw key HUD
    final keyText = 'Keys: ${_collectedKeys.length}/$_numKeys';
    final kts = ui.TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold);
    final kpb = ui.ParagraphBuilder(ps)..pushStyle(kts)..addText(keyText);
    final kp = kpb.build()..layout(ui.ParagraphConstraints(width: size.x));
    canvas.drawParagraph(kp, const Offset(10, 100));
  }
}

// --------------------------- Maze Generator ---------------------------
class MazeCell {
  bool top = true, left = true, bottom = true, right = true;
}

class Maze {
  final int cols, rows;
  late List<List<MazeCell>> _cells;

  Maze(this.cols, this.rows) {
    _cells = List.generate(rows, (_) => List.generate(cols, (_) => MazeCell()));
  }

  MazeCell cell(int c, int r) => _cells[r][c];
}

class MazeGenerator {
  static Maze generate(int cols, int rows, Random rng) {
    final maze = Maze(cols, rows);
    final visited = List.generate(rows, (_) => List.generate(cols, (_) => false));

    void dfs(int c, int r) {
      visited[r][c] = true;
      final dirs = ['U', 'D', 'L', 'R']..shuffle(rng);
      for (final dir in dirs) {
        int nc = c, nr = r;
        switch (dir) {
          case 'U':
            nr = r - 1;
            break;
          case 'D':
            nr = r + 1;
            break;
          case 'L':
            nc = c - 1;
            break;
          case 'R':
            nc = c + 1;
            break;
        }
        if (nc < 0 || nc >= cols || nr < 0 || nr >= rows) continue;
        if (visited[nr][nc]) continue;

        final current = maze.cell(c, r);
        final next = maze.cell(nc, nr);

        switch (dir) {
          case 'U':
            current.top = false;
            next.bottom = false;
            break;
          case 'D':
            current.bottom = false;
            next.top = false;
            break;
          case 'L':
            current.left = false;
            next.right = false;
            break;
          case 'R':
            current.right = false;
            next.left = false;
            break;
        }

        dfs(nc, nr);
      }
    }

    dfs(0, 0);
    return maze;
  }
}



// class MazeCell {
//   bool top = true, right = true, bottom = true, left = true;
//   bool visited = false;
// }

// class Maze {
//   final int cols, rows;
//   final List<MazeCell> grid;
//   final List<vm.Vector2> solutionPath; // cell coords
//   Maze(this.cols, this.rows, this.grid, this.solutionPath);

//   MazeCell cell(int c, int r) => grid[r * cols + c];
// }

// class MazeGenerator {
//   // Generates a simple maze biased for easier kid play and a direct solution path.
//   static Maze generate(int cols, int rows, Random rng) {
//     final grid = List.generate(cols * rows, (_) => MazeCell());
//     int index(int c, int r) => r * cols + c;

//     // DFS carve with bias towards right/down
//     void carve(int c, int r) {
//       grid[index(c, r)].visited = true;

//       final dirs = [
//         vm.Vector2(1, 0),  // right
//         vm.Vector2(0, 1),  // down
//         vm.Vector2(-1, 0), // left
//         vm.Vector2(0, -1), // up
//       ]..shuffle(rng);

//       for (final d in dirs) {
//         final nc = c + d.x.toInt();
//         final nr = r + d.y.toInt();
//         if (nc >= 0 && nc < cols && nr >= 0 && nr < rows && !grid[index(nc, nr)].visited) {
//           if (d.x == 1) {
//             grid[index(c, r)].right = false;
//             grid[index(nc, nr)].left = false;
//           } else if (d.x == -1) {
//             grid[index(c, r)].left = false;
//             grid[index(nc, nr)].right = false;
//           } else if (d.y == 1) {
//             grid[index(c, r)].bottom = false;
//             grid[index(nc, nr)].top = false;
//           } else if (d.y == -1) {
//             grid[index(c, r)].top = false;
//             grid[index(nc, nr)].bottom = false;
//           }
//           carve(nc, nr);
//         }
//       }
//     }

//     carve(0, 0);

//     // Increase openings to reduce dead-ends (kid friendly)
//     final openings = max(2, (cols * rows / 3).round());  // Increased openings for easier paths
//     for (int i = 0; i < openings; i++) {
//       final rc = rng.nextInt(max(1, cols - 1));
//       final rr = rng.nextInt(max(1, rows - 1));
//       grid[index(rc, rr)].right = false;
//       grid[index(rc + 1, rr)].left = false;
//     }

//     // Direct and simple solution path (mostly right/down, making it easier)
//     final solutionPath = <vm.Vector2>[];
//     var c = 0, r = 0;
//     solutionPath.add(vm.Vector2(c.toDouble(), r.toDouble()));
//     int guard = cols * rows * 3;  // Reduce guard to speed up the solution path
//     while ((c != cols - 1 || r != rows - 1) && guard-- > 0) {
//       final cell = grid[index(c, r)];
//       final options = <List<int>>[];
//       if (!cell.right && c < cols - 1) options.add([c + 1, r]);
//       if (!cell.bottom && r < rows - 1) options.add([c, r + 1]);
//       if (options.isEmpty) {
//         final neighbors = <List<int>>[];
//         if (!cell.left && c > 0) neighbors.add([c - 1, r]);
//         if (!cell.top && r > 0) neighbors.add([c, r - 1]);
//         if (!cell.right && c < cols - 1) neighbors.add([c + 1, r]);
//         if (!cell.bottom && r < rows - 1) neighbors.add([c, r + 1]);
//         if (neighbors.isEmpty) break;
//         final n = neighbors[rng.nextInt(neighbors.length)];
//         c = n[0];
//         r = n[1];
//       } else {
//         final n = options[rng.nextInt(options.length)];
//         c = n[0];
//         r = n[1];
//       }
//       solutionPath.add(vm.Vector2(c.toDouble(), r.toDouble()));
//     }

//     return Maze(cols, rows, grid, solutionPath);
//   }
// }
