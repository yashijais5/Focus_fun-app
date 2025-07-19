import 'package:flutter/material.dart';
//import 'package:task_1/Gamescreens/memorizeGame/level_screen.dart';

class HomeScreen extends StatelessWidget {
 

  //const HomeScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: _backgroundGradient(),
        width: double.infinity,
        height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _titleText(),
            const SizedBox(height: 40),

            // Instruction Text Box
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange, width: 2),
              ),
              child: const Text(
                'Complete Level to unlock New Mode',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3A2F87), // Purplish shade
                ),
              ),
            ),

            const SizedBox(height: 40),

            // PLAY Button
            GestureDetector(
              onTap: () {
               
              },
              child: Container(
                width: 160,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.blueAccent,
                      offset: Offset(0, 4),
                      blurRadius: 6,
                    ),
                  ],
                  gradient: const LinearGradient(
                    colors: [Color(0xFF30C830), Color(0xFF2BA62B)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  border: Border.all(
                    color: Color(0xFF0066CC),
                    width: 3,
                  ),
                ),
                child: const Center(
                  child: Text(
                    'PLAY',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _titleText() {
    return const Column(
      children: [
        Text(
          'FLIP',
          style: TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
            shadows: [Shadow(blurRadius: 4, color: Colors.black)],
          ),
        ),
        Text(
          '&',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
            shadows: [Shadow(blurRadius: 4, color: Colors.black)],
          ),
        ),
        Text(
          'Find',
          style: TextStyle(
            fontSize: 46,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
            shadows: [Shadow(blurRadius: 4, color: Colors.black)],
          ),
        ),
      ],
    );
  }

  BoxDecoration _backgroundGradient() {
    return const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF00204D),
          Color(0xFF0050AC),
          Color(0xFF00d4ff),
        ],
        stops: [0.0, 0.5, 1.0],
      ),
    );
  }
}
