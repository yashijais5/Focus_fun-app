import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';
class TimesUpOverlay extends StatefulWidget {
  final VoidCallback onRetry;
  final VoidCallback onNext;

  const TimesUpOverlay({
    super.key,
    required this.onRetry,
    required this.onNext,
  });

  @override
  State<TimesUpOverlay> createState() => _TimesUpOverlayState();
}

class _TimesUpOverlayState extends State<TimesUpOverlay> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final shortestSide = size.shortestSide;
    final isSmall = shortestSide < 360; // e.g. older iPhones, tiny Androids

    // Scaling factors
    final fontScale = isSmall ? 0.75 : 1.0;
    final paddingScale = isSmall ? 0.7 : 1.0;
    final emojiSize = isSmall ? 50.0 : 70.0;
    final emojiFont = isSmall ? 26.0 : 36.0;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Center(
        child: Container(
          padding: EdgeInsets.all(24 * paddingScale),
          margin: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orangeAccent.shade200, Colors.pinkAccent.shade100],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: const Offset(3, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Top playful emojis
              Wrap(
                spacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  _buildEmojiCircle("⏰", emojiSize, emojiFont),
                  _buildEmojiCircle("⌛", emojiSize, emojiFont),
                  _buildEmojiCircle("🎯", emojiSize, emojiFont),
                ],
              ).animate().scale(duration: 800.ms, curve: Curves.elasticOut)
                .shake(duration: 700.ms, hz: 2),

              SizedBox(height: 20 * paddingScale),

              // Main title
              Text(
                "Time’s Up!",
                style: GoogleFonts.fredoka(
                  fontSize: 40 * fontScale,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  decoration: TextDecoration.none,
                  shadows: const [
                    Shadow(
                      color: Colors.black45,
                      blurRadius: 4,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 600.ms),

              SizedBox(height: 12 * paddingScale),

              // Encouraging message
              Text(
                "Try again, you got this! 💪✨",
                style: GoogleFonts.poppins(
                  fontSize: 18 * fontScale,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  decoration: TextDecoration.none,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3),

              SizedBox(height: 24 * paddingScale),

              // Buttons row (responsive with Wrap)
              Wrap(
                spacing: 16 * paddingScale,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: widget.onRetry,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 22 * paddingScale,
                        vertical: 12 * paddingScale,
                      ),
                    ),
                    child: Text(
                      "Retry",
                      style: GoogleFonts.poppins(
                        fontSize: 18 * fontScale,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ).animate().slideX(begin: -1, duration: 400.ms),
                  ElevatedButton(
                    onPressed: widget.onNext,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 22 * paddingScale,
                        vertical: 12 * paddingScale,
                      ),
                    ),
                    child: Text(
                      "Next",
                      style: GoogleFonts.poppins(
                        fontSize: 18 * fontScale,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ).animate().slideX(begin: 1, duration: 400.ms),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Each emoji in a playful gradient circle (responsive size)
  Widget _buildEmojiCircle(String emoji, double size, double fontSize) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Colors.yellow.shade400, Colors.orange.shade300],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 6,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          emoji,
          style: TextStyle(
            fontSize: fontSize,
            decoration: TextDecoration.none,
          ),
        ).animate()
         .scale(duration: 700.ms, curve: Curves.elasticOut)
         .rotate(duration: 600.ms, curve: Curves.easeInOut),
      ),
    );
  }
}


class RightAnswerOverlay extends StatelessWidget {
  final VoidCallback onNext;

  const RightAnswerOverlay({super.key, required this.onNext});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.green.shade100,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withOpacity(0.4),
                blurRadius: 15,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 🎉 Fun icons row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("⭐", style: TextStyle(fontSize: 40,
                 decoration: TextDecoration.none,
                  )),
                  const SizedBox(width: 10),
                  const Text("🎉", style: TextStyle(fontSize: 40,
                 decoration: TextDecoration.none,
                  )),
                  const SizedBox(width: 10),
                  const Text("✨", style: TextStyle(fontSize: 40,
                 decoration: TextDecoration.none,
                  )),
                ],
              ).animate().slideY(begin: -1, duration: 600.ms),
      
              const SizedBox(height: 12),
      
              // Main celebration icon
              const Icon(Icons.celebration, color: Colors.orange, size: 90)
                  .animate()
                  .scale(duration: 600.ms, curve: Curves.elasticOut),
      
              const SizedBox(height: 16),
      
              // Text with emojis
              Text(
                "Yay! 🎊 Correct Answer 🎯",
                textAlign: TextAlign.center,
                style: GoogleFonts.fredoka(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade800,
                 decoration: TextDecoration.none,
      
                ),
              )
                  .animate()
                  .fadeIn(duration: 700.ms)
                  .slideY(begin: -0.5, curve: Curves.easeOutBack),
      
              const SizedBox(height: 20),
      
              // Extra cute row of playful icons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text("🐥", style: TextStyle(fontSize: 36,
                 decoration: TextDecoration.none,
                  )),
                  SizedBox(width: 12),
                  Text("🌟", style: TextStyle(fontSize: 36,
                 decoration: TextDecoration.none,
                  )),
                  SizedBox(width: 12),
                  Text("🥳", style: TextStyle(fontSize: 36,
                 decoration: TextDecoration.none,
                  )),
                ],
              ).animate().scale(delay: 200.ms, duration: 500.ms),
      
              const SizedBox(height: 25),
      
              // Next button
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: onNext,
                icon: const Icon(Icons.arrow_forward, size: 26),
                label: const Text(
                  "Next",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ).animate().scale(delay: 400.ms, duration: 500.ms),
            ],
          ),
        ),
      ),
    );
  }
}




class WrongAnswerOverlay extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onRetry;

  const WrongAnswerOverlay({
    super.key,
    required this.onNext,
    required this.onRetry,
  });

  @override
  State<WrongAnswerOverlay> createState() => _WrongAnswerOverlayState();
}

class _WrongAnswerOverlayState extends State<WrongAnswerOverlay> {
  final List<String> _wrongEmojis = ["🙈", "😅", "💔", "🍭", "🎈"];
  final Random _random = Random();

  @override
  Widget build(BuildContext context) {
    String emoji = _wrongEmojis[_random.nextInt(_wrongEmojis.length)];

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.pink.shade200, Colors.red.shade200],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.red.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(4, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Main emoji in circle
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.yellow.shade100,
                shape: BoxShape.circle,
              ),
              child: Text(
                emoji,
                style: const TextStyle(
                  fontSize: 80,
                  decoration: TextDecoration.none,
                ),
              )
                  .animate()
                  .scale(duration: 500.ms, curve: Curves.elasticOut)
                  .shake(duration: 800.ms, hz: 3, curve: Curves.easeInOut),
            ),

            const SizedBox(height: 20),

            // Main message
            Text(
              "Oops! Wrong Answer 😅",
              textAlign: TextAlign.center,
              style: GoogleFonts.fredoka(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.red.shade900,
                decoration: TextDecoration.none,
              ),
            ),

            const SizedBox(height: 16),

            // Encouraging text
            Text(
              "Try again, you got this! 💪✨",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.white,
                decoration: TextDecoration.none,
              ),
            ),

            const SizedBox(height: 20),

            // Playful emoji row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _smallEmoji("💔"),
                const SizedBox(width: 12),
                _smallEmoji("🍭"),
                const SizedBox(width: 12),
                _smallEmoji("🎈"),
              ],
            ).animate().scale(delay: 200.ms, duration: 500.ms),

            const SizedBox(height: 28),

            // Buttons row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: widget.onRetry,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28, vertical: 14),
                  ),
                  child: Text(
                    "Retry",
                    style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        decoration: TextDecoration.none),
                  ),
                ).animate().slideX(begin: -1, duration: 400.ms),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: widget.onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28, vertical: 14),
                  ),
                  child: Text(
                    "Next",
                    style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        decoration: TextDecoration.none),
                  ),
                ).animate().slideX(begin: 1, duration: 400.ms),
              ],
            )
          ],
        ),
      ),
    );
  }

  // Small playful emoji circles
  Widget _smallEmoji(String emoji) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.yellow.shade200,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Text(
        emoji,
        style: const TextStyle(fontSize: 36, decoration: TextDecoration.none),
      ),
    );
  }
}

class FeedbackOverlay1 extends StatelessWidget {
  final int score;
  final VoidCallback onRetry;
  final VoidCallback onNext;

  const FeedbackOverlay1({
    super.key,
    required this.score,
    required this.onRetry,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade400, Colors.purple.shade300],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 12,
              offset: const Offset(4, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Score Card
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.orange.shade300, Colors.yellow.shade300],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 8,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: Colors.white, size: 32),
                  const SizedBox(width: 10),
                  Text(
                    "$score",
                    style: GoogleFonts.fredoka(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

            const SizedBox(height: 24),

            // Fun emoji row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _emojiCircle("🎉"),
                const SizedBox(width: 12),
                _emojiCircle("✨"),
                const SizedBox(width: 12),
                _emojiCircle("🥳"),
              ],
            ).animate().scale(delay: 200.ms, duration: 500.ms),

            const SizedBox(height: 28),

            // Buttons row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: onRetry,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  ),
                  child: Text(
                    "Retry",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ).animate().slideX(begin: -1, duration: 400.ms),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: onNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  ),
                  child: Text(
                    "Next",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ).animate().slideX(begin: 1, duration: 400.ms),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Small emoji circle
  Widget _emojiCircle(String emoji) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.yellow.shade200,
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 4,
            offset: Offset(2, 2),
          ),
        ],
      ),
      child: Text(
        emoji,
        style: const TextStyle(fontSize: 36, decoration: TextDecoration.none),
      ),
    );
  }
}