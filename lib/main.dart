// import 'package:flutter/material.dart';
// import 'package:task_1/screens/welcome_screen.dart';
// import 'package:task_1/screens/homepage.dart';
//  // fixed filename

// // 
// import 'package:shared_preferences/shared_preferences.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   final prefs = await SharedPreferences.getInstance();
//   final shouldResume = prefs.getBool('resume_home') ?? false;

//   // Reset flag after reading it
//   if (shouldResume) {
//     await prefs.setBool('resume_home', false);
//   }

//   runApp(MyApp(shouldResume: shouldResume));
// }

// class MyApp extends StatelessWidget {
//   final bool shouldResume;

//   const MyApp({super.key, required this.shouldResume});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: shouldResume ? Homepage() : WelcomeScreen(), // Default flow
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:task_1/Routes/route.dart';
// //import 'package:task_1/routes.dart'; // Make sure this path matches your file location

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   final prefs = await SharedPreferences.getInstance();
//   final resumeRoute = prefs.getString('resume_route');

//   // Clear after reading
//   if (resumeRoute != null) {
//     await prefs.remove('resume_route');
//   }

//   runApp(MyApp(resumeRoute: resumeRoute));
// }

// class MyApp extends StatelessWidget {
//   final String? resumeRoute;

//   const MyApp({super.key, this.resumeRoute});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Your App',
//       debugShowCheckedModeBanner: false,
//       initialRoute: resumeRoute ?? AppRoutes.signup, // Start from stored route or default
//       routes: AppRoutes.routes, // Centralized route map
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// //import 'package:task_1//Routes/routes.dart';
// import 'package:task_1/Routes/route.dart'; // Make sure this imports AppRoutes

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   final prefs = await SharedPreferences.getInstance();
//   final resumeRoute = prefs.getString('resume_screen');

//   // Clear it after using
//   if (resumeRoute != null) {
//     await prefs.remove('resume_screen');
//   }

//   runApp(MyApp(initialRoute: resumeRoute ?? AppRoutes.welcome));
// }

// class MyApp extends StatelessWidget {
//   final String initialRoute;

//   const MyApp({super.key, required this.initialRoute});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Task 1',
//       debugShowCheckedModeBanner: false,
//       initialRoute: initialRoute,
//       routes: AppRoutes.routes,
//     );
//   }
// }

//port 'dart:convert';
//import 'package:task_1/Gamescreens/memorizeGame/loading_screen.dart';
//import 'package:task_1/screens/homepage.dart';
//port 'package:flutter/material.dart';
//port 'package:flutter/services.dart';
//import 'package:shared_preferences/shared_preferences.dart';
//import 'package:flame/game.dart';
// import 'package:flame/game.dart';
// import 'package:flutter/material.dart';
// import 'package:task_1/Gamescreens/memorizeGame/components/views/memory_game.dart';
//import 'package:task_1/Gamescreens/memorizeGame/test.dart';
//import 'package:task_1/Gamescreens/memorizeGame/test2.dart';
//import 'package:task_1/screens/program.dart';
//import 'package:task_1/screens/question0.dart';
//import 'package:task_1/screens/question1.dart';
//port 'package:task_1/QuizScreen/models/level.dart';
//import 'package:shared_preferences/shared_preferences.dart';
//import 'package:task_1/QuizScreen/models/level.dart';
//import 'package:task_1/QuizScreen/views/start_screen.dart';
//port 'package:task_1/Routes/route.dart';
//import 'package:task_1/screens/welcome_screen.dart';
//import 'package:task_1/Routes/route.dart';

// void main() {
   
//    //const platform = MethodChannel('com.yourcompany.reopen');

// // Future<String> getInitialRouteFromNative() async {
// //   try {
// //     final String? route = await platform.invokeMethod<String>('getSavedRoute');
// //     return route ?? '/'; // fallback route if null
// //   } on PlatformException catch (e) {
// //     print("Failed to get initial route: '${e.message}'.");
// //     return '/';
// //   }
// // }
//   // final prefs = await SharedPreferences.getInstance();
//   // final initialRoute = prefs.getString('game_route') ?? AppRoutes.welcome;
//   //final  intialRoute=AppRoutes.welcome;
//    //final String initialRoute = await getInitialRouteFromNative();
//   // Load levels from JSON
//   // final String data = await rootBundle.loadString('questions.json');
//   // final Map<String, dynamic> jsonResult = jsonDecode(data); 

//   // final List<dynamic> levelList = jsonResult['levels']; 
//   //  final List<Level> levels = levelList.map((e) => Level.fromJson(e)).toList();
//    runApp( MyApp( ));
// }

// class MyApp extends StatelessWidget {
//     MyApp({super.key});
  
//   late final MemoryGame game;
//   int level = 1; // You can change this or load from shared preferences
//   bool? lastFeedback; 
//   @override
//   Widget build(BuildContext context) {
//      //game = MemoryGame(level: level, onFeedback: las);
//     return MaterialApp(
//       title: 'Task 1',
//       debugShowCheckedModeBanner: false,
//       home:Scaffold(
//         body:GameWidget(game: game)
      
//       //Question1()
      
      
//   //      initialRoute: AppRoutes.welcome, // Android will override this if restarted
//   //      routes: AppRoutes.routes,
//   //       onUnknownRoute: (_) => MaterialPageRoute(
//   //   builder: (_) => WelcomeScreen(), // Fallback if route fails
//   // ),
//       //  onGenerateRoute: (settings) {
//       //   switch (settings.name) {
//       //     case AppRoutes.quizScreen:
//       //       return MaterialPageRoute(
//       //         builder: (_) => StartScreen(levels: levels),
//       //       );
//       //     default:
//       //       final builder = AppRoutes.routes[settings.name];
//       //       if (builder != null) {
//       //         return MaterialPageRoute(builder: builder);
//       //       }
//       //       // fallback
//       //       return MaterialPageRoute(builder: (_) => const Scaffold(
//       //         body: Center(child: Text("Route not found")),
//       //       ));
//       //   }
//       // },
//       )
//     );
//   }
// }
import 'package:flutter/material.dart';
// import 'package:flame/game.dart';
// import 'package:task_1/Gamescreens/memorizeGame/components/views/memory_game.dart';
// import 'package:task_1/Gamescreens/memorizeGame/controllers/memory_game_controller.dart';
// import 'package:task_1/Gamescreens/memorizeGame/home_screen.dart';
// import 'package:task_1/Gamescreens/memorizeGame/memory_game.dart';
// import 'package:task_1/Gamescreens/memorizeGame/controllers/loader.dart';
import 'package:task_1/screens/homepage.dart';
import 'package:task_1/splash_screen.dart'; // adjust path if needed
import 'package:shared_preferences/shared_preferences.dart';
// void main() {
//   runApp(MyApp());
// }



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool hasSeenWelcome = prefs.getBool('welcome_seen') ?? false;

  runApp(MyApp(hasSeenWelcome: hasSeenWelcome));
}

class MyApp extends StatelessWidget {
  final bool hasSeenWelcome;

  const MyApp({super.key, required this.hasSeenWelcome});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: hasSeenWelcome ? Homepage() : SplashScreen(),
    );
  }
}




// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   late MemoryGame game;
//   int level = 1; // You can change this or load from shared preferences
//   bool? lastFeedback; 
//   String start='start';// null = no feedback yet

//   @override
//   void initState() {
//     super.initState();
//     game = MemoryGame(
//       level: level,
//       onFeedback:handleFeedback ,
//     );
//   }

//   void handleFeedback(bool success, String start ) async {
//     setState(() {
//       lastFeedback = success;
//       start=start;
//     });

//     // Wait for a second and then reset the game
//     await Future.delayed(const Duration(seconds: 1));
//     game.reset();
//     setState(() {
//       lastFeedback = null;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Memory Game',
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         body: Stack(
//           children: [
//             GameWidget(game: game),
//             if (lastFeedback != null)
//               Center(
//                 child: Container(
//                   padding: const EdgeInsets.all(30),
//                   decoration: BoxDecoration(
//                     color: lastFeedback! ? Colors.green.withOpacity(0.9) : Colors.red.withOpacity(0.9),
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//                   child: Text(
//                     lastFeedback! ? 'Correct!' : 'Wrong!',
//                     style: const TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               )
//           ],
//         ),
//       ),
//     );
//   }
// }