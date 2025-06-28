
import 'package:flutter/material.dart';
import 'package:focus_fun_app/Screens/create_profile.dart';
import 'package:focus_fun_app/Screens/daily_task.dart';
import 'package:focus_fun_app/Screens/homepage.dart';
import 'package:focus_fun_app/Screens/login_screen.dart';
import 'package:focus_fun_app/Screens/profile.dart';
import 'package:focus_fun_app/Screens/program.dart';
import 'package:focus_fun_app/Screens/question0.dart';
import 'package:focus_fun_app/Screens/question1.dart';
import 'package:focus_fun_app/Screens/question2.dart';
import 'package:focus_fun_app/Screens/scratch_card.dart';
import 'package:focus_fun_app/Screens/signup_screen.dart';
import 'package:focus_fun_app/quizScreen/quiz_screen.dart';


class AppRoutes {
  static const String home = '/';
  static const String program = '/program';
  static const String dailyTask = '/daily_task';
  static const String scratchCard = '/scratch_card';
  static const String question0 = '/question0';
  static const String question1 = '/question1';
  static const String question2 = '/question2';
  static const String createProfile  = '/create_profile';
  static const String profile = '/profile';
  static const String quizScreen = '/quizs';
  static const String login = '/login';
  static const String signup = '/signup';

  static Map<String, WidgetBuilder> routes = {
    home: (context) => Homepage(),
    program: (context) =>Program(),
    dailyTask: (context) => DailyTask(),
    scratchCard: (context) => ScratchCard(),
    question0: (context) => Question0(),
    question1: (context) => Question1(),
    question2: (context) => Question2(),
    createProfile: (context) => CreateProfilePage(),
    profile: (context) => ProfilePage(),
    quizScreen: (context) => QuizScreen(),
    login: (context) => LoginScreen(),
    signup: (context) => SignupScreen()
  };
}
