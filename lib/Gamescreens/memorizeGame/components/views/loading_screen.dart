import 'package:flutter/material.dart';
import 'package:task_1/Gamescreens/memorizeGame/home_screen.dart';
//import 'package:task_1/Gamescreens/memorizeGame/memorize_game.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: _backgroundGradient(),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _titleText(),
            SizedBox(height: screenHeight * 0.05),
            const Text(
              'Loading......',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: 220,
              height: 14,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              child: const ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                child: LinearProgressIndicator(
                  backgroundColor: Colors.transparent,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Colors.lightBlueAccent,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Play Find The everyday to get salvation!',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _titleText() {
    return Stack(
      alignment: Alignment.center,
      children: [
        // BACK Shadow effect
        Positioned(
          top: 2,
          child: Text(
            'FLIP ',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              foreground: Paint()..color = Colors.black,
            ),
          ),
        ),
        // FRONT Main Title
        Text(
          '& Find',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            foreground:
                Paint()
                  ..shader = const LinearGradient(
                    colors: [Color(0xFFFFC000), Color(0xFFFF8000)],
                  ).createShader(Rect.fromLTWH(0, 0, 200, 70)),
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
        colors: [Color(0xFF00204D), Color(0xFF0050AC), Color(0xFF00d4ff)],
        stops: [0.0, 0.5, 1.0],
      ),
    );
  }
}
