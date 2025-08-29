
import 'package:flutter/material.dart';
import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_gameview.dart';
import 'package:focus_fun_app/screens/game_selction.dart';
//import '/screens/tracepath.dart';
//import 'package:flutter/services.dart';
//import '/Gamescreens/game_1.dart';
import '../Gamescreens/memorizeGame/components/views/loading_screen.dart';
//import 'package:task_1/Gamescreens/memorizeGame/memorize_game.dart';
//import 'package:task_1/QuizScreen/models/level.dart';
import '../Gamescreens/QuizScreen/quiz_screen.dart';
//import 'package:task_1/QuizScreen/services/quiz_data_loader.dart';
//import 'package:task_1/QuizScreen/views/start_screen.dart';
//import 'package:myapp/quizScreen/quiz_screen.dart';
import '/screens/create_profile.dart';
import '/screens/daily_task.dart';
import '/screens/homepage.dart';
import '/screens/login_screen.dart';
import '/screens/profile.dart';
import '/screens/program.dart';
import '/screens/question0.dart';
import '/screens/question1.dart';
import '/screens/signup_screen.dart';
import '/screens/question2.dart';
//import '/screens/scratch_card.dart';
import '/screens/timer_screen.dart';
import '/screens/welcome_screen.dart';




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
  static const String bubble_game='/bubble';
  static Map<String, WidgetBuilder> routes = {
    
    welcome: (context) => WelcomeScreen(), 
    home: (context) => Homepage(),
    program: (context) => Program(),
    dailyTask: (context) => DailyTask(),
    scratchCard: (context) =>GameSelectionPage(),
    question0: (context) => Question0(),
    question1: (context) => Question1(),
    question2: (context) => Question2(),
    createProfile: (context) => CreateProfilePage(),
    profile: (context) => ProfilePage(),
    // quizScreen: (context) => QuizScreen(),
    login: (context) => LoginScreen(),
    signup: (context) => SignupScreen(),
    
    game1_screen: (context) => LoadingScreen(),
    bubble_game: (context) => BubbleGameview(),
    time_screen: (context) => TimerScreen(),
    
  };

  
}
