import 'package:confetti/confetti.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/screens/homepage.dart';
import 'dots.dart'; // Ensure this file contains the ConnectTheDotsGame class and necessary methods

class ConnectDotsScreen extends StatefulWidget {
  const ConnectDotsScreen({super.key});

  @override
  State<ConnectDotsScreen> createState() => _ConnectDotsScreenState();
}

class _ConnectDotsScreenState extends State<ConnectDotsScreen> {
  late ConnectTheDotsGame _game;
  late ConfettiController _confettiController;
  bool isLevelComplete = false; // Flag to track if the level is complete

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));

    _game = ConnectTheDotsGame(onCompleted: () {
      _confettiController.play();

      // Set the flag to true when the level is completed
      setState(() {
        isLevelComplete = true;
      });

     
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Game
            Positioned.fill(child: GameWidget(game: _game)),

            // Top buttons (Back and Settings)
            Positioned(
              top: 40,
              left: 20,
              child: Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Homepage()));
                    },
                    child: const Icon(Icons.arrow_back),
                  ),
                  const SizedBox(width: 210),
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => const AlertDialog(
                          title: Text("Settings"),
                          content: Text("Settings options can go here."),
                        ),
                      );
                    },
                    child: const Icon(Icons.settings),
                  ),
                ],
              ),
            ),

            // Confetti
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: false,
                numberOfParticles: 30,
                gravity: 0.4,
              ),
            ),

            // Game Title + Shape Name
            SizedBox(height: 100),
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 25),
                child: Column(
                  children: [
                    Text(
                      "Connect the Dots",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ),

            // "Next Shape" button
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 150), // Move up from bottom
                child: ElevatedButton(
                  onPressed: isLevelComplete
                      ? () {
                          setState(() {
                            _game.nextShape();
                            isLevelComplete = false; // Reset flag after moving to the next shape
                          });
                        }
                      : null, // Disable the button if the level is not complete
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text("Next Shape"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}