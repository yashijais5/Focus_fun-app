





// import 'dart:async';

// import 'package:firebase_core/firebase_core.dart';
// import 'package:flame/game.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'dart:convert';
// import 'package:flutter/services.dart' show rootBundle;
// import 'package:focus_fun_app/Gamescreens/QuizScreen/models/level.dart';
// import 'package:focus_fun_app/Gamescreens/QuizScreen/views/start_screen.dart';
// import 'package:focus_fun_app/Gamescreens/flagGame/flaggameview.dart';
// import 'package:focus_fun_app/Gamescreens/memorizeGame/components/views/level_screen.dart';
// import 'package:focus_fun_app/Gamescreens/memorizeGame/models/memory_game.dart';
// import 'package:focus_fun_app/Gamescreens/puzzleGame/game_page.dart';
// //import 'package:focus_fun_app/Gamescreens/puzzleGame/test_connect.dart';

// import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_gameview.dart';
// //import 'package:focus_fun_app/Tasks/ShapeTask/seprate_shape_task.dart';
// import 'package:focus_fun_app/screens/homepage.dart';
// //import 'package:focus_fun_app/screens/welcome_screen.dart';
// import 'package:focus_fun_app/splash_screen.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import 'Gamescreens/puzzleGame/match_game.dart';
// import 'Tasks/DragTask/seprate_shape_task.dart';
// // import your other game start screens here
// // import 'package:focus_fun_app/Gamescreens/MemoryGame/start_memory_game.dart';
// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
// //const platform = MethodChannel("com.adsservice.focusfun");

// Future<void> main() async {
  
//   WidgetsFlutterBinding.ensureInitialized();
//    await Firebase.initializeApp();
//    SharedPreferences prefs = await SharedPreferences.getInstance();
//   bool hasSeenWelcome = prefs.getBool('welcome_seen') ?? false;
//    await SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);

  

//   //  String? launchGameRoute;
//   // int launchGameDuration = 0;

//    String initialRoute =
//       WidgetsBinding.instance.platformDispatcher.defaultRouteName;

//   // Remove leading slash if present

//   Widget startScreen;
//     if (initialRoute.startsWith('/')) {
//     initialRoute = initialRoute.substring(1);
//   }
  
    
//   //  if (launchGameRoute != null && launchGameRoute.isNotEmpty) {
//   //   // Launch directly into requested game with duration
//   //   startScreen = await loadGameScreen(launchGameRoute, duration: launchGameDuration);
//   // } 


//     if (initialRoute.isNotEmpty && initialRoute != '/') {
//     // App reopened with a specific game route from ReopenReceiver
//     debugPrint("Launching game from ReopenReceiver: $initialRoute");
//     startScreen = await loadGameScreen('/$initialRoute');
//   }
//   else {
  
//       startScreen = hasSeenWelcome ? Homepage() : SplashScreen();
//     }
  
//   runApp(MyApp(startScreen: startScreen));
// }
  



// Future<Widget> loadGameScreen(String route, {int duration = 0}) async {
//      SharedPreferences prefs = await SharedPreferences.getInstance();
//   bool hasSeenWelcome = prefs.getBool('welcome_seen') ?? false;
//   switch (route) {
//     case '/quiz_start':
//       return await loadQuizStartScreen();
//     case '/memory_start':
//       return await loadMemoryStartScreen();
//     case '/flag_start':
//       return Flaggameview();  // Pass duration if needed
//     case '/connect_puzzel':
//       return GameWidget(game: MatchGame());
//     case '/swipe_task':
//       return BubbleGameview();
//     case '/drag_task':
//       return SeparateShapesVisualPage();
//     default:
//       return  hasSeenWelcome ? Homepage() : SplashScreen();
//   }
// }


// Future<Widget> loadQuizStartScreen() async {
//   final String data = await rootBundle.loadString('assets/questions.json');
//   final Map<String, dynamic> jsonResult = jsonDecode(data);
//   final List<dynamic> levelList = jsonResult['levels'];
//   final List<Level> levels = levelList.map((e) => Level.fromJson(e)).toList();
//   return GameWrapper( title:'Quiz Game' ,  child: StartScreen(levels: levels)); // Quiz start screen
// }

// // Placeholder for memory game
// Future<Widget> loadMemoryStartScreen() async {
//   final jsonStr = await rootBundle.loadString('assets/rounds.json');

//   final Map<String, dynamic> jsonMap = json.decode(jsonStr);
//   final List<dynamic> levelList = jsonMap['levels'];

//   final List<GameLevel> levels =  levelList.map((e) => GameLevel.fromJson(e)).toList();

//   return GameWrapper( title: 'Memorize Game',child: LevelsScreen(allLevels: levels)); // Replace with actual widget
// }

// // Placeholder for timer game
// Future<Widget> loadTimerStartScreen() async {
//   return GameWrapper(title:'FlagGame' ,child: Flaggameview()); // Replace with actual widget
// }
// Future<Widget> loadConnectStartScreen() async {
//   return GameWrapper(child: GamePage(), title: 'Connect Puzzel');// Replace with actual widget
// }

// Future<Widget> loadSwipeTaskScreen() async {
//   return  GameWrapper(child: BubbleGameview(), title: "Swipe Task"); // Replace with actual widget
// }
// Future<Widget> loadDragTaskScreen() async {
//   return GameWrapper(child: SeparateShapesVisualPage(), title: 'Drag Task'); // Replace with actual widget
// }
// class MyApp extends StatefulWidget {
//   final Widget startScreen;
//   const MyApp({super.key, required this.startScreen});

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   late List<Level> levels = [];
//   late List<GameLevel> glevel = [];

//   @override
//   void initState() {
//     super.initState();
//     // Call async functions, but don't make initState async
//     loadQuizStartScreen();
//     openMemorizeGame1();
//   }

//   Future<void> loadQuizStartScreen() async {
//     final String data = await rootBundle.loadString('assets/questions.json');
//     final Map<String, dynamic> jsonResult = jsonDecode(data);
//     final List<dynamic> levelList = jsonResult['levels'];

//     final List<Level> parsedLevels =
//         levelList.map((e) => Level.fromJson(e)).toList();

//     setState(() {
//       levels = parsedLevels;
//     });
//   }

//   Future<void> openMemorizeGame1() async {
//     final jsonStr = await rootBundle.loadString('assets/rounds.json');
//     final Map<String, dynamic> jsonMap = json.decode(jsonStr);
//     final List<dynamic> levelList = jsonMap['levels'];

//     final List<GameLevel> parsedGameLevels =
//         levelList.map((e) => GameLevel.fromJson(e)).toList();

//     setState(() {
//       glevel = parsedGameLevels;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'FocusFun',
//       home:widget.startScreen,
    
//     );
//   }
// }




// class GameWrapper extends StatefulWidget {
//   final Widget child;
//   final String title;

//   const GameWrapper({super.key, required this.child, required this.title});

//   @override
//   State<GameWrapper> createState() => _GameWrapperState();
// }

// class _GameWrapperState extends State<GameWrapper> {
//   static const platform = MethodChannel("com.adsservice.focusfun");

//   Timer? _timer;
//   int remaining = 0;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _loadDurationAndStart();
//     });
//   }

//   Future<void> _loadDurationAndStart() async {
//     // 👇 Get duration from Android Intent extras
//     int duration = 10; // default
//     try {
//       final args = ModalRoute.of(context)?.settings.arguments as Map?;
//       if (args != null && args["duration"] != null) {
//         duration = args["duration"];
//       }
//     } catch (_) {}

//     setState(() {
//       remaining = duration;
//     });

//     _timer = Timer.periodic(const Duration(seconds: 1), (t) {
//       if (!mounted) return;
//       setState(() {
//         remaining--;
//       });
//       if (remaining <= 0) {
//         _timer?.cancel();
//         _minimizeApp(); // 👈 Auto minimize when finished
//       }
//     });
//   }

//   Future<void> _minimizeApp() async {
//     try {
//       await platform.invokeMethod("minimizeApp");
//     } catch (e) {
//       debugPrint("Failed to minimize app: $e");
//     }
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("${widget.title}  ⏳ $remaining s"),
//       ),
//       body: Stack(
//         children: [
//           // ✅ The actual game UI
//           Positioned.fill(child: widget.child),

//           // ✅ Overlay timer in corner
//           Positioned(
//             right: 16,
//             top: 16,
//             child: CircleAvatar(
//               backgroundColor: Colors.deepPurple,
//               child: Text(
//                 "$remaining",
//                 style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }







import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/firebase_options.dart';
// import 'package:focus_fun_app/Gamescreens/memorizeGame/memorize_game.dart';
// import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_gameview.dart';
// import 'package:focus_fun_app/Tasks/TraceTask/shapes.dart';
import 'package:focus_fun_app/screens/homepage.dart';



void main() async  {
   WidgetsFlutterBinding.ensureInitialized();
   await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      title: 'Screen Mirroring App',
      home: Homepage()
    );
  }
}
  


