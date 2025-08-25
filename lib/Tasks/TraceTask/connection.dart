import 'package:confetti/confetti.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import 'dots.dart';
//import 'package:flutter_application_12/game.dart'; // Make sure this file contains the getter!

class ConnectDotsScreen extends StatefulWidget {
  const ConnectDotsScreen({super.key});

  @override
  State<ConnectDotsScreen> createState() => _ConnectDotsScreenState();
}

class _ConnectDotsScreenState extends State<ConnectDotsScreen> {
  late ConnectTheDotsGame _game;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));

    _game = ConnectTheDotsGame(onCompleted: () {
      _confettiController.play();

      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) {
          setState(() {
            _game.nextShape();
          });
        }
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

             Positioned(
            top: 40,
            left: 20,
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _game.currentShapeIndex =
                          (_game.currentShapeIndex - 1 + _game.shapes.length) %
                              _game.shapes.length;
                      _game.drawnEdges.clear();
                      //_game.edgeProgress.clear();
                      _game.resetShapeState();
                    });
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
            SizedBox(
              height: 100,
            ),
            // Game Title + Shape Name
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
                  onPressed: () {
                    setState(() {
                      _game.nextShape();
                    });
                  },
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