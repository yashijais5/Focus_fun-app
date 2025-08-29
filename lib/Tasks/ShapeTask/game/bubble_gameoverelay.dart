import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:confetti/confetti.dart';

/// 🎮 Game Over Overlay
class GameOverOverlay extends StatefulWidget {
  final VoidCallback onRestart;
  final VoidCallback onNext;

  const GameOverOverlay({
    super.key,
    required this.onRestart,
    required this.onNext,
  });

  @override
  State<GameOverOverlay> createState() => _GameOverOverlayState();
}

class _GameOverOverlayState extends State<GameOverOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
    _scale = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final shortestSide = size.shortestSide; // 📏 small-screen safe scaling
    final isSmall = shortestSide < 360;

    // Responsive scaling factors
    final baseFont = isSmall ? 0.8 : 1.0;
    final paddingScale = isSmall ? 0.7 : 1.0;
    final buttonScale = isSmall ? 0.85 : 1.0;

    return Center(
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          padding: EdgeInsets.all(28 * paddingScale),
          margin: const EdgeInsets.symmetric(horizontal: 16), // tighter on small screens
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFBABA), Color(0xFFFFE3E3)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                blurRadius: 8,
                color: Colors.black26,
                offset: Offset(3, 3),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "💔 Oops! Game Over",
                textAlign: TextAlign.center,
                style: GoogleFonts.fredoka(
                  fontSize: 32 * baseFont,
                  fontWeight: FontWeight.bold,
                  color: Colors.red.shade800,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Don’t worry, try again and you’ll win! 🌈",
                textAlign: TextAlign.center,
                style: GoogleFonts.baloo2(
                  fontSize: 18 * baseFont,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 20 * paddingScale),
              Wrap(
                spacing: 16 * buttonScale,
                runSpacing: 12, // allows stacking on tiny screens
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton.icon(
                    icon: const Icon(Icons.refresh, size: 22, color: Colors.white),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pinkAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 18 * buttonScale,
                        vertical: 12 * buttonScale,
                      ),
                      elevation: 5,
                    ),
                    onPressed: widget.onRestart,
                    label: Text(
                      "Retry",
                      style: GoogleFonts.fredoka(
                        fontSize: 20 * baseFont,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.arrow_forward, size: 22, color: Colors.white),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orangeAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 18 * buttonScale,
                        vertical: 12 * buttonScale,
                      ),
                      elevation: 5,
                    ),
                    onPressed: widget.onNext,
                    label: Text(
                      "Next",
                      style: GoogleFonts.fredoka(
                        fontSize: 20 * baseFont,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}



/// 🎉 Win Overlay
class WinOverlay extends StatefulWidget {
  final VoidCallback onRestart;
  const WinOverlay({super.key, required this.onRestart});

  @override
  State<WinOverlay> createState() => _WinOverlayState();
}

class _WinOverlayState extends State<WinOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late ConfettiController _confetti;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 600))
          ..forward();
    _scale = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);

    _confetti = ConfettiController(duration: const Duration(seconds: 3));
    _confetti.play();
  }

  @override
  void dispose() {
    _confetti.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          ConfettiWidget(
            confettiController: _confetti,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            numberOfParticles: 30,
          ),
          ScaleTransition(
            scale: _scale,
            child: Container(
              padding: const EdgeInsets.all(28),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFB2FF9E), Color(0xFF9BE7FF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [
                  BoxShadow(blurRadius: 10, color: Colors.black26, offset: Offset(3, 3))
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("🏆 You Win!",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.fredoka(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade800,
                      )),
                  const SizedBox(height: 12),
                  Text("Amazing job, superstar! 🌟🎉",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.baloo2(
                        fontSize: 22,
                        color: Colors.black87,
                      )),
                  const SizedBox(height: 22),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.replay, size: 26, color: Colors.white),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                      elevation: 6,
                    ),
                    onPressed: widget.onRestart,
                    label: Text("Play Again",
                        style: GoogleFonts.fredoka(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        )),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}






class HintOverlay extends StatefulWidget {
  final String hintText;
  final VoidCallback onClose;

  const HintOverlay({
    super.key,
    required this.hintText,
    required this.onClose,
  });

  @override
  State<HintOverlay> createState() => _HintOverlayState();
}

class _HintOverlayState extends State<HintOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _scaleAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.elasticOut);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(1, 0), // Slide from right
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black45, // semi-transparent background
      child: Center(
        child: SlideTransition(
          position: _slideAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              padding: const EdgeInsets.all(24),
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFfbc2eb), Color(0xFFa6c1ee)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 16,
                    spreadRadius: 4,
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "💡 Hint Time!",
                    style: GoogleFonts.fredoka(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple.shade900,
                      shadows: const [
                        Shadow(
                          blurRadius: 4,
                          color: Colors.white,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.hintText,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.baloo2(
                      fontSize: 22,
                      color: Colors.black87,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: widget.onClose,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orangeAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 6,
                    ),
                    child: Text(
                      "Got it! 🎉",
                      style: GoogleFonts.fredoka(fontSize: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// instruction_overlay.dart



class InstructionOverlay extends StatelessWidget {
  final String message;
  final VoidCallback onOk;

  const InstructionOverlay({
    super.key,
    required this.message,
    required this.onOk,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(24),
        margin: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.purple, Colors.blue, Colors.cyan],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 12,
              offset: const Offset(4, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🎮 Instruction icon
            const Icon(
              Icons.lightbulb_outline,
              size: 60,
              color: Colors.yellowAccent,
            ),
            const SizedBox(height: 12),

            // 📝 Message text
            Text(
              message,
              style: GoogleFonts.fredoka(
                textStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                ),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // 🎉 Play button
            ElevatedButton.icon(
              onPressed: onOk,
              icon: const Icon(Icons.play_arrow, size: 28),
              label: Text(
                "Let's Play!",
                style: GoogleFonts.fredoka(
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.pinkAccent,
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}