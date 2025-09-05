import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MemoryGameResultScreen extends StatefulWidget {
  final int correctCount;
  final int wrongCount;
  final int totalStars;
  final int timeTaken;
  
  final VoidCallback onHome;
  final VoidCallback onRetry;
  const MemoryGameResultScreen({
    Key? key,
    required this.correctCount,
    required this.wrongCount,
    required this.totalStars,
    required this.timeTaken,
    required this.onRetry,
    required this.onHome,
  }) : super(key: key);

  @override
  State<MemoryGameResultScreen> createState() => _MemoryGameResultScreenState();
}

class _MemoryGameResultScreenState extends State<MemoryGameResultScreen> {
  @override
  Widget build(BuildContext context) {
    int totalQuestions = widget.correctCount + widget.wrongCount;
    double progress = totalQuestions > 0 ? widget.correctCount / totalQuestions : 0;

    final size = MediaQuery.of(context).size;
    final double horizontalPadding = size.width * 0.05;
    final double verticalPadding = size.height * 0.05;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF1E6), // Soft kids-friendly background
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Container(
          width: size.width,
          height: size.height,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/quiz_back.jpg"),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
                vertical: verticalPadding, horizontal: horizontalPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Top Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.replay, color: Colors.purple),
                      tooltip: 'Retry',
                      onPressed: widget.onRetry,
                      iconSize: size.width * 0.08,
                    ),
                    ElevatedButton(
                      onPressed: widget.onHome,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                        shape: const StadiumBorder(),
                        padding: EdgeInsets.symmetric(
                          horizontal: size.width * 0.05,
                          vertical: size.height * 0.012,
                        ),
                      ),
                      child: FittedBox(
                        child: Text(
                          'Home',
                          style: GoogleFonts.fredoka(
                            color: Colors.white,
                            fontSize: size.width * 0.045,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: size.height * 0.04),

                // Main Result Card
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  color: Colors.white.withOpacity(0.9),
                  margin: EdgeInsets.symmetric(horizontal: size.width * 0.03),
                  child: Padding(
                    padding: EdgeInsets.all(size.width * 0.05),
                    child: Column(
                      children: [
                        FittedBox(
                          child: Text(
                            "🎉 Memory Game Completed!",
                            style: GoogleFonts.comicNeue(
                              fontSize: size.width * 0.065,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(height: size.height * 0.02),

                        // Stars earned
                        FittedBox(
                          child: Text(
                            "⭐ You earned ${widget.totalStars} Stars!",
                            style: GoogleFonts.fredoka(
                              fontSize: size.width * 0.055,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                        ),
                        SizedBox(height: size.height * 0.015),

                        // Time taken
                        FittedBox(
                          child: Text(
                            "⏱ Time: ${widget.timeTaken} seconds",
                            style: GoogleFonts.comicNeue(
                                fontSize: size.width * 0.045,
                                color: Colors.black87),
                          ),
                        ),
                        SizedBox(height: size.height * 0.02),

                        // Progress bar
                        LayoutBuilder(
                          builder: (context, constraints) {
                            return Stack(
                              children: [
                                Container(
                                  width: constraints.maxWidth,
                                  height: size.height * 0.015,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                Container(
                                  width: constraints.maxWidth * progress,
                                  height: size.height * 0.015,
                                  decoration: BoxDecoration(
                                    color: Colors.greenAccent,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        SizedBox(height: size.height * 0.015),
                        FittedBox(
                          child: Text(
                            "${widget.correctCount} Correct / ${widget.wrongCount} Wrong",
                            style: GoogleFonts.comicNeue(
                                fontWeight: FontWeight.bold,
                                fontSize: size.width * 0.045),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: size.height * 0.04),

                // Retry & Home buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed:widget.onRetry ,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purpleAccent,
                          foregroundColor: Colors.white,
                          padding:
                              EdgeInsets.symmetric(vertical: size.height * 0.02),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: FittedBox(
                          child: Text("Retry",
                              style: GoogleFonts.fredoka(
                                  fontSize: size.width * 0.045)),
                        ),
                      ),
                    ),
                    SizedBox(width: size.width * 0.03),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: widget.onHome,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                          foregroundColor: Colors.white,
                          padding:
                              EdgeInsets.symmetric(vertical: size.height * 0.02),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: FittedBox(
                          child: Text("Back to Home",
                              style: GoogleFonts.fredoka(
                                  fontSize: size.width * 0.045)),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: size.height * 0.04),
              ],
            ),
          ),
        ),
      ),
    );
  }
}