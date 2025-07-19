
import 'package:flutter/material.dart';
//import 'package:flutter/services.dart';
import 'package:task_1/Gamescreens/game_1.dart';
import 'package:task_1/Gamescreens/memorizeGame/loading_screen.dart';
//import 'package:task_1/Gamescreens/memorizeGame/memorize_game.dart';
//import 'package:task_1/QuizScreen/models/level.dart';
import 'package:task_1/QuizScreen/quiz_screen.dart';
//import 'package:task_1/QuizScreen/services/quiz_data_loader.dart';
//import 'package:task_1/QuizScreen/views/start_screen.dart';
//import 'package:myapp/quizScreen/quiz_screen.dart';
import 'package:task_1/screens/create_profile.dart';
import 'package:task_1/screens/daily_task.dart';
import 'package:task_1/screens/homepage.dart';
import 'package:task_1/screens/login_screen.dart';
import 'package:task_1/screens/profile.dart';
import 'package:task_1/screens/program.dart';
import 'package:task_1/screens/question0.dart';
import 'package:task_1/screens/question1.dart';
import 'package:task_1/screens/signup_screen.dart';
import 'package:task_1/screens/question2.dart';
import 'package:task_1/screens/scratch_card.dart';
import 'package:task_1/screens/timer_screen.dart';
import 'package:task_1/screens/welcome_screen.dart';




class AppRoutes {

  //  final String data = await rootBundle.loadString('questions.json');
  // final Map<String, dynamic> jsonResult = jsonDecode(data); 
    //  void levels() async {
    //    final List<Level> levels = await QuizDataLoader.loadLevels();
    //  }
    
  // final List<dynamic> levelList = jsonResult['levels']; 
  //  final List<Level> levels = levelList.map((e) => Level.fromJson(e)).toList();
  static const String home = '/home';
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
   static const String welcome = '/';
   static const String gamescreen1 = '/screen1';
    static const String game1_screen = '/game1';
  //static const String memorize_game = '/memorize';
  static const String time_screen = '/timer';
  static const String start_screen='/quiz1';

  static Map<String, WidgetBuilder> routes = {
    
    welcome: (context) => WelcomeScreen(), 
    home: (context) => Homepage(),
    program: (context) => Program(),
    dailyTask: (context) => DailyTask(),
    scratchCard: (context) => ScratchCard(),
    question0: (context) => Question0(),
    question1: (context) => Question1(),
    question2: (context) => Question2(),
    createProfile: (context) => CreateProfilePage(),
    profile: (context) => ProfilePage(),
    quizScreen: (context) => QuizScreen(),
    login: (context) => LoginScreen(),
    signup: (context) => SignupScreen(),
    gamescreen1: (context) => GameScreen(),
    game1_screen: (context) => LoadingScreen(),
    //memorize_game: (context) => MemorizeGame(),
    time_screen: (context) => TimerScreen(),
    
  };

  
}
