
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class GameHud extends StatefulWidget {
  final int score;
  final int level;

   GameHud({super.key, required this.score, required this.level});

  @override
  State<GameHud> createState() => _GameHudState();
}

class _GameHudState extends State<GameHud> with TickerProviderStateMixin {
  late AnimationController _cloudController;
  late AnimationController _balloonController;
  late AnimationController _starController;
  late AnimationController _scoreBounceController;
  late AnimationController _bgController;

  late Animation<double> _scoreScale;
  int _oldScore = 0;

  @override
  void initState() {
    super.initState();

    // Clouds move slowly
    _cloudController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();

    // Balloons float up & down
    _balloonController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);

    // Stars twinkle (scale animation)
    _starController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    // Bounce effect for score panel
    _scoreBounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _scoreScale = Tween<double>(begin: 1.0, end: 1.2)
        .chain(CurveTween(curve: Curves.elasticOut))
        .animate(_scoreBounceController);

    // Background rainbow animation
    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _cloudController.dispose();
    _balloonController.dispose();
    _starController.dispose();
    _scoreBounceController.dispose();
    _bgController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant GameHud oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Check if score changed → trigger bounce
    if (widget.score != _oldScore) {
      _oldScore = widget.score;
      _scoreBounceController.forward(from: 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _bgController,
      builder: (context, child) {
        final colors = [
          Colors.pink,
          Colors.orange,
          Colors.yellow,
          Colors.green,
          Colors.blue,
          Colors.purple,
        ];

        // Shift gradient over time
        final shift = (_bgController.value * colors.length).floor() % colors.length;
        final gradientColors = [
          colors[shift],
          colors[(shift + 1) % colors.length],
          colors[(shift + 2) % colors.length],
        ];

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
            ),
          ),
          child: Stack(
            children: [
              // === BACKGROUND DECORATIONS ===
              AnimatedBuilder(
                animation: _cloudController,
                builder: (context, _) {
                  return Positioned(
                    top: 40,
                    left: MediaQuery.of(context).size.width *
                        (_cloudController.value * 1.2 - 0.2),
                    child: _buildCloud(),
                  );
                },
              ),
              AnimatedBuilder(
                animation: _balloonController,
                builder: (context, _) {
                  return Positioned(
                    bottom: 20 + 30 * _balloonController.value,
                    right: 30,
                    child: _buildBalloon(),
                  );
                },
              ),
              AnimatedBuilder(
                animation: _starController,
                builder: (context, _) {
                  return Positioned(
                    top: 100,
                    right: 50,
                    child: Transform.scale(
                      scale: 0.8 + 0.2 * _starController.value,
                      child: _buildStar(),
                    ),
                  );
                },
              ),

              // === HUD PANELS ===
              Column(
                children: [
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Score panel with bounce
                      ScaleTransition(
                        scale: _scoreScale,
                        child: _buildPanel(
                          icon: FontAwesomeIcons.star,
                          title: "Score",
                          value: widget.score.toString(),
                          color: Colors.orange.shade400,
                        ),
                      ),
                      // Level panel (static)
                      _buildPanel(
                        icon: FontAwesomeIcons.bullseye,
                        title: "Level",
                        value: widget.level.toString(),
                        color: Colors.blue.shade400,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // === Helper to build HUD panel ===
  Widget _buildPanel({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(25),
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 4))
        ],
      ),
      child: Column(
        children: [
          FaIcon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 6),
          Text(
            title,
            style: GoogleFonts.fredoka(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.baloo2(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // === Decorations ===
  Widget _buildCloud() {
    return FaIcon(FontAwesomeIcons.cloud,
        size: 70, color: Colors.white.withOpacity(0.9));
  }

  Widget _buildBalloon() {
    return FaIcon(FontAwesomeIcons.solidFaceSmile,
        size: 60, color: Colors.pinkAccent.withOpacity(0.9));
  }

  Widget _buildStar() {
    return FaIcon(FontAwesomeIcons.solidStar,
        size: 50, color: Colors.yellow.shade600);
  }
}


// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class GameHud extends StatefulWidget {
//   final int score;
//   final int level;
//   final int lives;
//   final int timeLeft; // ⏳ add timer
//   final VoidCallback onHint; // 🔍 callback when hint button pressed

//   const GameHud({
//     Key? key,
//     required this.score,
//     required this.level,
//     required this.lives,
//     required this.timeLeft,
//     required this.onHint,
//   }) : super(key: key);

//   @override
//   State<GameHud> createState() => _GameHudState();
// }

// class _GameHudState extends State<GameHud> with TickerProviderStateMixin {
//   late AnimationController _cloudController;
//   late AnimationController _balloonController;
//   late AnimationController _starController;
//   final Random _random = Random();

//   @override
//   void initState() {
//     super.initState();

//     _cloudController =
//         AnimationController(vsync: this, duration: const Duration(seconds: 40))
//           ..repeat();
//     _balloonController =
//         AnimationController(vsync: this, duration: const Duration(seconds: 15))
//           ..repeat();
//     _starController =
//         AnimationController(vsync: this, duration: const Duration(seconds: 5))
//           ..repeat(reverse: true);
//   }

//   @override
//   void dispose() {
//     _cloudController.dispose();
//     _balloonController.dispose();
//     _starController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         /// 🌤️ Floating Clouds
//         AnimatedBuilder(
//           animation: _cloudController,
//           builder: (context, child) {
//             return Positioned(
//               top: 50,
//               left: MediaQuery.of(context).size.width *
//                   (_cloudController.value - 0.5),
//               child: Icon(Icons.cloud,
//                   size: 80, color: Colors.white.withOpacity(0.7)),
//             );
//           },
//         ),

//         /// 🎈 Floating Balloon
//         AnimatedBuilder(
//           animation: _balloonController,
//           builder: (context, child) {
//             return Positioned(
//               bottom:
//                   MediaQuery.of(context).size.height * _balloonController.value,
//               left: 50 + 100 * sin(_balloonController.value * 2 * pi),
//               child: Icon(Icons.circle,
//                   size: 50, color: Colors.redAccent.withOpacity(0.8)),
//             );
//           },
//         ),

//         /// ✨ Twinkling Star
//         AnimatedBuilder(
//           animation: _starController,
//           builder: (context, child) {
//             return Positioned(
//               top: 100,
//               right: 40,
//               child: Opacity(
//                 opacity: _starController.value,
//                 child: Icon(Icons.star,
//                     size: 40, color: Colors.yellowAccent.withOpacity(0.9)),
//               ),
//             );
//           },
//         ),

//         /// 🌟 HUD Panels + Hint Button
//         Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _buildPanel("⭐ Score", widget.score.toString(),
//                     Colors.orangeAccent),
//                 _buildPanel("🎮 Level", widget.level.toString(),
//                     Colors.lightBlue),
//                 _buildPanel("❤️ Lives", widget.lives.toString(), Colors.pink),
//                 _buildPanel("⏳ Time", "${widget.timeLeft}s", Colors.green),
//               ],
//             ),

//             const SizedBox(height: 10),

//             /// 🔍 Hint button overlay
//             Align(
//               alignment: Alignment.center,
//               child: ElevatedButton.icon(
//                 onPressed: widget.onHint,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.purple,
//                   foregroundColor: Colors.white,
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(20)),
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//                 ),
//                 icon: const Icon(Icons.lightbulb, size: 24),
//                 label: Text(
//                   "Show Hint",
//                   style: GoogleFonts.fredoka(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }

//   /// 🎨 HUD Panel Builder with Google Fonts
//   Widget _buildPanel(String title, String value, Color color) {
//     return Container(
//       margin: const EdgeInsets.all(8),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.9),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: color.withOpacity(0.5),
//             blurRadius: 8,
//             offset: const Offset(3, 3),
//           )
//         ],
//       ),
//       child: Column(
//         children: [
//           Text(title,
//               style: GoogleFonts.fredoka(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               )),
//           const SizedBox(height: 4),
//           Text(value,
//               style: GoogleFonts.baloo2(
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               )),
//         ],
//       ),
//     );
//   }
// }
