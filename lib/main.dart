import 'package:flutter/material.dart';
import 'package:myapp/screens/multitimer_screen.dart';
import 'package:myapp/screens/onboarding_screen.dart';

void main() async {
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:OnboardingScreen(),
      routes: {
        '/multi_timer': (context) => MultiTimerScreen(),
      },
    );
  }
}