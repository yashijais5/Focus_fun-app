import 'package:flutter/material.dart';
import 'package:focus_fun_app/Screens/home_screen.dart';
import 'package:focus_fun_app/Screens/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:OnboardingScreen(),
      routes: {'/home': (context) => HomeScreen(),},
    );
  }
}
