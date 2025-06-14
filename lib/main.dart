import 'package:flutter/material.dart';
// import 'package:flutter_foreground_task/flutter_foreground_task.dart';
// import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:focus_fun_app/Screens/multitimer_screen.dart';
import 'package:focus_fun_app/Screens/onboarding_screen.dart';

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
      home: OnboardingScreen(),
      routes: {'/multi_timer': (context) => MultiTimerScreen()},
    );
  }
}
