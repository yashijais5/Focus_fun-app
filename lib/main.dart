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
// import 'package:flutter/material.dart';
// import 'package:flame/game.dart';
// import 'package:task_1/Gamescreens/memorizeGame/components/views/memory_game.dart';
// import 'package:task_1/Gamescreens/memorizeGame/controllers/memory_game_controller.dart';
// import 'package:task_1/Gamescreens/memorizeGame/home_screen.dart';
// import 'package:task_1/Gamescreens/memorizeGame/memory_game.dart';
// import 'package:task_1/Gamescreens/memorizeGame/controllers/loader.dart';
// import 'screens/homepage.dart';
// import 'splash_screen.dart'; // adjust path if needed
// import 'package:shared_preferences/shared_preferences.dart';
// void main() {
//   runApp(MyApp());
// }

// import 'dart:convert';

// //import 'dart:convert';

// // // import 'package:flame/game.dart';
 
//  import 'package:flutter/material.dart';

// import 'package:focus_fun_app/Gamescreens/memorizeGame/components/views/level_screen.dart';
// import 'package:focus_fun_app/Gamescreens/memorizeGame/models/memory_game.dart';

//  import 'package:flutter/services.dart';

// import 'package:focus_fun_app/screens/homepage.dart';
// // import 'package:focus_fun_app/Tasks/QuickCount/models/level_data.dart';
// // //import 'package:focus_fun_app/Tasks/QuickCount/screens/game_screen.dart';
// // import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_game.dart';

// // import 'package:focus_fun_app/Tasks/ShapeTask/seprate_shape_task.dart';


// //import 'package:focus_fun_app/screens/parent_control.dart';


// //import 'package:focus_fun_app/Gamescreens/QuizScreen/views/start_screen.dart';

// //import 'package:focus_fun_app/Gamescreens/memorizeGame/memory_game.dart';
// // import 'package:focus_fun_app/Gamescreens/memorizeGame/models/memory_game.dart';
// // import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_game.dart';
// // import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_gameview.dart';
// // import 'package:focus_fun_app/screens/homepage.dart';
// // import 'package:focus_fun_app/Gamescreens/puzzleGame/test_connect.dart';
// // import 'package:focus_fun_app/screens/game_selction.dart';
// // import 'package:focus_fun_app/screens/hersection_test.dart';

// // import 'package:focus_fun_app/screens/level_section.dart';
// // import 'package:flame/components.dart';
// // import 'package:flame/input.dart';
// // import 'package:focus_fun_app/Gamescreens/puzzleGame/connect_puzzle_screen.dart';

// void main()  {
 
 
//   runApp(
//     MyApp()
//     ) ;  //GameWidget(game: ) // TracePathPage()
//      // SeparateShapesVisualPage() // TracePathPage()
    
//     //GameScreen(levelData: levels[0])
//      //GameWidget(game: BubbleGame()) 
//       ///SeparateShapesPage()   //VPNHomeScreen() //GameWidget(game: MatchGame())    //TracePathPage()  //GameSelectionPage()// DailyDealsPage()
// //GameSelectionPage()  //GameWidget(game: MatchGame()) ///LevelsScreen(allLevels: levels),

// }

// // void main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //   SharedPreferences prefs = await SharedPreferences.getInstance();
// //   bool hasSeenWelcome = prefs.getBool('welcome_seen') ?? false;

// //   runApp(MyApp(hasSeenWelcome: hasSeenWelcome));
// // }s

// class MyApp extends StatelessWidget {
//   //final bool hasSeenWelcome;

//   //const MyApp({super.key, required this.hasSeenWelcome});
//    Future<void> openMemorizeGame1(BuildContext context) async {
// // your logic here
//  final jsonStr = await rootBundle.loadString('assets/rounds.json');
// final Map<String, dynamic> jsonMap = json.decode(jsonStr);
//   final List<dynamic> levelList = jsonMap['levels'];

//   final List<GameLevel> levels =  levelList.map((e) => GameLevel.fromJson(e)).toList();

//   Navigator.push(context, MaterialPageRoute(builder: (context) => LevelsScreen(allLevels: levels)));
// }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Builder(
//         builder: (context) {
//           return Scaffold(body: 
//          Homepage() //BubbleGameview()
//           //Homepage(), //GameSelectionPage() //Flaggameview() //  TracePathPage()
//            //ElevatedButton(onPressed:()=> openMemorizeGame1(context), child: Text('Memory game'))
//           );
//         }
//       ),
//     );
//   }
// }





//import 'package:flutter/material.dart';
//import 'package:flutter/material.dart';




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


// import 'package:flutter/material.dart';
// import 'package:focus_fun_app/Tasks/TraceTask/curvy.dart';
// import 'package:focus_fun_app/Tasks/TraceTask/trace_game.dart';
// import 'package:focus_fun_app/screens/homepage.dart';
// //import 'package:firebase_core/firebase_core.dart';

// //import 'firebase_options.dart'; // This is generated by FlutterFire CLI

// void main()  {
  
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Firebase Init Example',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const  KidsGameCategoryPage()  //Homepage() //KidsGameCategoryPage() // ShapeTracingPage()
//     );
//   }
// }

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Firebase Initialized"),
//       ),
//       body: const Center(
//         child: Text("Firebase has been successfully initialized!"),
//       ),
//     );
//   }
// }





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
// const platform = MethodChannel("com.adsservice.focusfun");

// Future<void> main() async {
  
//   WidgetsFlutterBinding.ensureInitialized();
//    await Firebase.initializeApp();
//    SharedPreferences prefs = await SharedPreferences.getInstance();
//   bool hasSeenWelcome = prefs.getBool('welcome_seen') ?? false;
 

  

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
  


// Future<String> getSavedRoute() async {
//   try {
//     final String route = await platform.invokeMethod("getSavedRoute");
//     return route;
//   } catch (e) {
//     return '/';
//   }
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
// Future<void> clearSavedRoute() async {
//   try {
//     await platform.invokeMethod("clearSavedRoute");
//   } catch (e) {
//     // Handle error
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
//       home: widget.startScreen,
    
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






//import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
// import 'package:focus_fun_app/Gamescreens/memorizeGame/memorize_game.dart';
// import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_gameview.dart';
// import 'package:focus_fun_app/Tasks/TraceTask/shapes.dart';
import 'package:focus_fun_app/screens/homepage.dart';

//import 'package:focus_fun_app/screens/homepage.dart';


//import 'package:get/get.dart';

//import '../../signaling.dart';

void main()  {
  // WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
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




// class HomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Screen Mirroring')),
//       body: ListView(
//         children: [
//           ListTile(
//             title: Text('Screen Control'),
//             onTap: () => Get.to(() => ChildScreen()),
//           ),
//           ListTile(
//             title: Text('View Screen'),
//             onTap: () => Get.to(() => ParentScreen()),
//           ),
//         ],
//       ),
//     );
//   }
// }

//  // Your Signaling class

// class ChildScreen extends StatefulWidget {
//   @override
//   _ChildScreenState createState() => _ChildScreenState();
// }

// class _ChildScreenState extends State<ChildScreen> {
//   final Signaling _signaling = Signaling();
//   final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
//   final _uuid = Uuid();

//   String? _roomCode;
//   bool _isSharing = false;

//   @override
//   void initState() {
//     super.initState();
//     _remoteRenderer.initialize();
//     _signaling.onAddRemoteStream = (stream) {
//       _remoteRenderer.srcObject = stream;
//       setState(() {});
//     };
//     _generateRoomCode();
//   }

//   Future<void> _generateRoomCode() async {
//     String code = _uuid.v4().substring(0, 8).toUpperCase();
//     setState(() => _roomCode = code);
//     print("Generated room code: $code");
//   }

//   Future<void> _startScreenSharing() async {
//     if (_roomCode == null) return;
//     try {
//       await _signaling.createRoom(_remoteRenderer, _roomCode!);
//       setState(() => _isSharing = true);
//       print("Screen sharing started with code $_roomCode");
//     } catch (e) {
//       print("Error starting screen sharing: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Child Device')),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text('Room Code: ${_roomCode ?? "Generating..."}',
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
//             SizedBox(height: 24),
//             if (!_isSharing)
//               ElevatedButton(
//                   onPressed: _startScreenSharing,
//                   child: Text('Start Screen Sharing')),
//             if (_isSharing)
//               Text('Streaming Screen...', style: TextStyle(fontSize: 16)),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _remoteRenderer.dispose();
//     _signaling.hangUp();
//     super.dispose();
//   }
// }

// class ParentScreen extends StatefulWidget {
//   @override
//   _ParentScreenState createState() => _ParentScreenState();
// }

// class _ParentScreenState extends State<ParentScreen> {
//   final Signaling _signaling = Signaling();
//   final RTCVideoRenderer _renderer = RTCVideoRenderer();
//   final TextEditingController _codeController = TextEditingController();
//   String? _error;

//   @override
//   void initState() {
//     super.initState();
//     _renderer.initialize();
//     _signaling.onAddRemoteStream = (stream) {
//       _renderer.srcObject = stream;
//       setState(() {});
//     };
//   }

//   Future<void> _connect() async {
//     try {
//       final code = _codeController.text.trim().toUpperCase();
//       await _signaling.joinRoom(code, _renderer);
//       setState(() => _error = null);
//       print('Connected to child with code $code');
//     } catch (e) {
//       setState(() => _error = 'Invalid code or connection failed');
//       print('Connection failed: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Parent Device')),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             TextField(
//               controller: _codeController,
//               decoration: InputDecoration(
//                 labelText: 'Enter Code',
//                 errorText: _error,
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(onPressed: _connect, child: Text('Connect')),
//             SizedBox(height: 20),
//             Expanded(
//               child: _renderer.srcObject == null
//                   ? Center(child: Text('Waiting for screen...'))
//                   : RTCVideoView(_renderer, objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _renderer.dispose();
//     _signaling.hangUp();
//     _codeController.dispose();
//     super.dispose();
//   }
// }
// lib/main.dart
// import 'dart:async';
// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Screen Share WebRTC',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const HomePage(),
//     );
//   }
// }

// enum Role { none, sharer, viewer }

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   final _firestore = FirebaseFirestore.instance;

//   final _localRenderer = RTCVideoRenderer();
//   final _remoteRenderer = RTCVideoRenderer();

//   RTCPeerConnection? _pc;
//   MediaStream? _localStream;
//   String? _sessionCode;
//   Role _role = Role.none;

//   StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _candidatesSub;
//   StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _sessionSub;
//   bool _connecting = false;

//   @override
//   void initState() {
//     super.initState();
//     _initRenderers();
//   }

//   @override
//   void dispose() {
//     _cleanup();
//     super.dispose();
//   }

//   Future<void> _initRenderers() async {
//     await _localRenderer.initialize();
//     await _remoteRenderer.initialize();
//   }

//   Future<void> _cleanup() async {
//     await _candidatesSub?.cancel();
//     await _sessionSub?.cancel();
//     try {
//       await _localStream?.dispose();
//     } catch (_) {}
//     try {
//       _localRenderer.srcObject = null;
//       _remoteRenderer.srcObject = null;
//       await _localRenderer.dispose();
//       await _remoteRenderer.dispose();
//     } catch (_) {}
//     try {
//       await _pc?.close();
//     } catch (_) {}
//     _pc = null;
//     _sessionCode = null;
//     _role = Role.none;
//   }

//   Future<RTCPeerConnection> _createPeerConnection() async {
//     final config = {
//       'iceServers': [
//         {'urls': 'stun:stun.l.google.com:19302'}
//       ],
//       'sdpSemantics': 'unified-plan'
//     };

//     final pc = await createPeerConnection(config);

//     pc.onIceCandidate = (RTCIceCandidate? candidate) {
//       if (candidate == null || _sessionCode == null) return;
//       final candidatesRef =
//           _firestore.collection('sessions').doc(_sessionCode).collection('candidates');
//       candidatesRef.add({
//         'from': _role == Role.sharer ? 'sharer' : 'viewer',
//         'candidate': {
//           'candidate': candidate.candidate,
//           'sdpMid': candidate.sdpMid,
//           'sdpMLineIndex': candidate.sdpMLineIndex
//         },
//         'createdAt': FieldValue.serverTimestamp(),
//       });
//     };

//     pc.onTrack = (RTCTrackEvent event) {
//       if (event.streams.isNotEmpty) {
//         _remoteRenderer.srcObject = event.streams.first;
//       } else {
//         // Usually unnecessary; no fallback needed
//         print('Track received with no streams.');
//       }
//     };

//     return pc;
//   }

//   Future<MediaStream> _getDisplayMedia() async {
//     final constraints = {'video': true, 'audio': false};
//     return await navigator.mediaDevices.getDisplayMedia(constraints);
//   }

//   String _generateSessionCode([int length = 6]) {
//     const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
//     final rand = Random.secure();
//     return List.generate(length, (_) => chars[rand.nextInt(chars.length)]).join();
//   }

//   // Start screen sharing
//   Future<void> _startSharing() async {
//     setState(() => _connecting = true);
//     _role = Role.sharer;
//     _pc = await _createPeerConnection();

//     try {
//       _localStream = await _getDisplayMedia();
//     } catch (e) {
//       setState(() {
//         _connecting = false;
//         _role = Role.none;
//       });
//       ScaffoldMessenger.of(context)
//           .showSnackBar(SnackBar(content: Text('Screen capture failed: $e')));
//       return;
//     }

//     _localRenderer.srcObject = _localStream;
//     for (final t in _localStream!.getTracks()) {
//       await _pc!.addTrack(t, _localStream!);
//     }

//     final offer = await _pc!.createOffer();
//     await _pc!.setLocalDescription(offer);

//     final sessionCode = _generateSessionCode();
//     final sessionRef = _firestore.collection('sessions').doc(sessionCode);
//     await sessionRef.set({
//       'offer': {'type': offer.type, 'sdp': offer.sdp},
//       'createdAt': FieldValue.serverTimestamp(),
//       'status': 'waiting',
//     });

//     _sessionSub = sessionRef.snapshots().listen((snap) async {
//       final data = snap.data();
//       if (data == null) return;
//       final answer = data['answer'] as Map<String, dynamic>?;
//       if (answer != null && _pc != null) {
//         final remoteDesc = RTCSessionDescription(answer['sdp'], answer['type']);
//         final currentRemote = await _pc!.getRemoteDescription();
//         if (currentRemote == null) await _pc!.setRemoteDescription(remoteDesc);
//       }
//     });

//     _candidatesSub =
//         sessionRef.collection('candidates').snapshots().listen((snap) async {
//       for (final change in snap.docChanges) {
//         if (change.type == DocumentChangeType.added) {
//           final d = change.doc.data();
//           if (d == null) continue;
//           final from = d['from'] as String?;
//           if (from == 'sharer' && _role == Role.sharer) continue;
//           if (from == 'viewer' && _role == Role.viewer) continue;

//           final cand = d['candidate'] as Map<String, dynamic>?;
//           if (cand == null) continue;
//           final candidateStr = cand['candidate'] as String?;
//           if (candidateStr == null) continue;
//           final sdpMid = cand['sdpMid'] as String?;
//           final sdpMLineIndex = cand['sdpMLineIndex'];
//           final rtcCandidate = RTCIceCandidate(
//               candidateStr, sdpMid, sdpMLineIndex is int ? sdpMLineIndex : null);
//           try {
//             await _pc?.addCandidate(rtcCandidate);
//           } catch (_) {}
//         }
//       }
//     });

//     setState(() {
//       _sessionCode = sessionCode;
//       _connecting = false;
//     });
//   }

//   // Join as viewer
//   Future<void> _joinAsViewer(String code) async {
//     setState(() => _connecting = true);
//     _role = Role.viewer;

//     final sessionRef = _firestore.collection('sessions').doc(code);
//     final snap = await sessionRef.get();
//     if (!snap.exists) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(const SnackBar(content: Text('Session not found')));
//       setState(() {
//         _connecting = false;
//         _role = Role.none;
//       });
//       return;
//     }

//     _pc = await _createPeerConnection();

//     final data = snap.data()!;
//     final offer = data['offer'] as Map<String, dynamic>?;
//     if (offer == null) {
//       ScaffoldMessenger.of(context)
//           .showSnackBar(const SnackBar(content: Text('Offer missing in session')));
//       setState(() {
//         _connecting = false;
//         _role = Role.none;
//       });
//       return;
//     }

//     final offerDesc = RTCSessionDescription(offer['sdp'] as String, offer['type'] as String);
//     await _pc!.setRemoteDescription(offerDesc);

//     final answer = await _pc!.createAnswer();
//     await _pc!.setLocalDescription(answer);
//     await sessionRef.update({
//       'answer': {'type': answer.type, 'sdp': answer.sdp},
//       'status': 'connected'
//     });

//     _candidatesSub =
//         sessionRef.collection('candidates').snapshots().listen((snap) async {
//       for (final change in snap.docChanges) {
//         if (change.type == DocumentChangeType.added) {
//           final d = change.doc.data();
//           if (d == null) continue;
//           final from = d['from'] as String?;
//           if (from == 'viewer' && _role == Role.viewer) continue;
//           if (from == 'sharer' && _role == Role.sharer) continue;

//           final cand = d['candidate'] as Map<String, dynamic>?;
//           if (cand == null) continue;
//           final candidateStr = cand['candidate'] as String?;
//           if (candidateStr == null) continue;
//           final sdpMid = cand['sdpMid'] as String?;
//           final sdpMLineIndex = cand['sdpMLineIndex'];
//           final rtcCandidate = RTCIceCandidate(
//               candidateStr, sdpMid, sdpMLineIndex is int ? sdpMLineIndex : null);
//           try {
//             await _pc?.addCandidate(rtcCandidate);
//           } catch (_) {}
//         }
//       }
//     });

//     setState(() {
//       _sessionCode = code;
//       _connecting = false;
//     });
//   }

//   Future<void> _stopSession() async {
//     if (_sessionCode != null && _role == Role.sharer) {
//       try {
//         await _firestore.collection('sessions').doc(_sessionCode).delete();
//       } catch (_) {}
//     }
//     if (_localStream != null) {
//       for (final track in _localStream!.getTracks()) {
//         try {
//           track.stop();
//         } catch (_) {}
//       }
//     }

//     await _candidatesSub?.cancel();
//     await _sessionSub?.cancel();
//     _localRenderer.srcObject = null;
//     _remoteRenderer.srcObject = null;

//     try {
//       await _pc?.close();
//     } catch (_) {}

//     setState(() {
//       _pc = null;
//       _localStream = null;
//       _sessionCode = null;
//       _role = Role.none;
//     });
//   }

//   Future<void> _showJoinDialog() async {
//     final controller = TextEditingController();
//     final code = await showDialog<String?>(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text('Enter session code'),
//         content: TextField(controller: controller),
//         actions: [
//           TextButton(onPressed: () => Navigator.of(ctx).pop(null), child: const Text('Cancel')),
//           TextButton(onPressed: () => Navigator.of(ctx).pop(controller.text.trim()), child: const Text('Join')),
//         ],
//       ),
//     );
//     if (code != null && code.isNotEmpty) await _joinAsViewer(code);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final localPreview = SizedBox(
//         width: 160, height: 120, child: RTCVideoView(_localRenderer, mirror: true));
//     final remoteView = Expanded(child: Container(color: Colors.black87, child: RTCVideoView(_remoteRenderer)));

//     return Scaffold(
//       appBar: AppBar(title: const Text('Screen Share WebRTC')),
//       body: Column(
//         children: [
//           const SizedBox(height: 12),
//           Row(mainAxisAlignment: MainAxisAlignment.center, children: [
//             ElevatedButton(
//               onPressed: (_role == Role.none) ? _startSharing : null,
//               child: _connecting && _role == Role.sharer
//                   ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
//                   : const Text('Share Screen'),
//             ),
//             const SizedBox(width: 12),
//             ElevatedButton(
//               onPressed: (_role == Role.none) ? _showJoinDialog : null,
//               child: const Text('View Screen'),
//             ),
//             const SizedBox(width: 12),
//             ElevatedButton(
//               onPressed: (_role == Role.none) ? null : _stopSession,
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//               child: const Text('Stop'),
//             ),
//           ]),
//           const SizedBox(height: 8),
//           if (_sessionCode != null) Text('Session code: $_sessionCode', style: const TextStyle(fontSize: 16)),
//           const SizedBox(height: 8),
//           Expanded(
//             child: Stack(children: [
//               remoteView,
//               Positioned(top: 12, right: 12, child: ClipRRect(borderRadius: BorderRadius.circular(8), child: localPreview)),
//             ]),
//           ),
//           const SizedBox(height: 8),
//           Text('Role: ${_role == Role.sharer ? 'Sharing' : _role == Role.viewer ? 'Viewing' : 'None'}'),
//           const SizedBox(height: 12),
//         ],
//       ),
//     );
//   }
// }

// import 'dart:async';
// import 'dart:math';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/services.dart';




// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Screen Share WebRTC',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const HomePage(),
//     );
//   }
// }
// enum Role { none, sharer, viewer }

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   static const platform = MethodChannel('com.adsservice.focusfun');

//   final firestore = FirebaseFirestore.instance;
//   final _localRenderer = RTCVideoRenderer();
//   final _remoteRenderer = RTCVideoRenderer();

//   RTCPeerConnection? _pc;
//   String? _sessionCode;
//   Role _role = Role.none;
//   bool _connecting = false;
//   StreamSubscription? _candidatesSub;
//   StreamSubscription? _sessionSub;

//   @override
//   void initState() {
//     super.initState();
//     _initRenderers();
//   }

//   @override
//   void dispose() {
//     _cleanup();
//     super.dispose();
//   }

//   Future<void> _initRenderers() async {
//     await _localRenderer.initialize();
//     await _remoteRenderer.initialize();
//   }

//   Future<void> _cleanup() async {
//     await _candidatesSub?.cancel();
//     await _sessionSub?.cancel();
//     _localRenderer.srcObject = null;
//     _remoteRenderer.srcObject = null;
//     await _localRenderer.dispose();
//     await _remoteRenderer.dispose();
//     try {
//       await _pc?.close();
//     } catch (_) {}
//     _pc = null;
//     _sessionCode = null;
//     _role = Role.none;
//     setState(() {});
//   }

//   String _generateSessionCode([int length = 6]) {
//     const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
//     final rand = Random.secure();
//     return List.generate(length, (_) => chars[rand.nextInt(chars.length)]).join();
//   }

//   // -------------------- Core Functions --------------------
//   Future<void> _startSharing() async {
//     setState(() {
//       _role = Role.sharer;
//       _connecting = true;
//       _sessionCode = _generateSessionCode();
//     });

//     // Ask Android to start screen capture
//     final granted = await platform.invokeMethod('startScreenCapture');
//     if (granted != true) return;

//     // Initialize WebRTC track from MediaProjection (Android)
//     await platform.invokeMethod('initWebRTC');

//     _pc = await createPeerConnection({
//       'iceServers': [
//         {'urls': 'stun:stun.l.google.com:19302'}
//       ]
//     });

//     // Add local track (from Android)
//     final localStream = await navigator.mediaDevices.getUserMedia({'video': true});
//     _localRenderer.srcObject = localStream;
//     localStream.getTracks().forEach((track) => _pc!.addTrack(track, localStream));

//     final sessionRef = firestore.collection('sessions').doc(_sessionCode);

//     // Listen for ICE candidates
//     _pc!.onIceCandidate = (candidate) {
//       if (candidate != null) sessionRef.collection('candidates').add(candidate.toMap());
//     };

//     _candidatesSub = sessionRef.collection('candidates').snapshots().listen((snapshot) {
//       for (var change in snapshot.docChanges) {
//         if (change.type == DocumentChangeType.added) {
//           final data = change.doc.data()!;
//           _pc!.addCandidate(RTCIceCandidate(
//               data['candidate'], data['sdpMid'], data['sdpMLineIndex']));
//         }
//       }
//     });

//     // Offer / answer
//     final offer = await _pc!.createOffer();
//     await _pc!.setLocalDescription(offer);
//     await sessionRef.set({'offer': offer.toMap()});

//     _sessionSub = sessionRef.snapshots().listen((snapshot) async {
//       final data = snapshot.data();
//       if (data != null && data['answer'] != null) {
//         final answer = RTCSessionDescription(data['answer']['sdp'], data['answer']['type']);
//         await _pc!.setRemoteDescription(answer);
//         setState(() => _connecting = false);
//       }
//     });
//   }

//   Future<void> _joinSession(String code) async {
//     _pc = await createPeerConnection({
//       'iceServers': [
//         {'urls': 'stun:stun.l.google.com:19302'}
//       ]
//     });

//     _pc!.onTrack = (event) {
//       if (event.streams.isNotEmpty) _remoteRenderer.srcObject = event.streams[0];
//     };

//     final sessionRef = firestore.collection('sessions').doc(code);

//     _pc!.onIceCandidate = (candidate) {
//       if (candidate != null) sessionRef.collection('candidates').add(candidate.toMap());
//     };

//     _candidatesSub = sessionRef.collection('candidates').snapshots().listen((snapshot) {
//       for (var change in snapshot.docChanges) {
//         if (change.type == DocumentChangeType.added) {
//           final data = change.doc.data()!;
//           _pc!.addCandidate(RTCIceCandidate(
//               data['candidate'], data['sdpMid'], data['sdpMLineIndex']));
//         }
//       }
//     });

//     final sessionData = (await sessionRef.get()).data()!;
//     final offer = RTCSessionDescription(sessionData['offer']['sdp'], sessionData['offer']['type']);
//     await _pc!.setRemoteDescription(offer);

//     final answer = await _pc!.createAnswer();
//     await _pc!.setLocalDescription(answer);
//     await sessionRef.update({'answer': answer.toMap()});

//     setState(() => _connecting = false);
//   }

//   Future<void> _showJoinDialog() async {
//     String code = '';
//     await showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Enter Session Code'),
//         content: TextField(onChanged: (val) => code = val, decoration: const InputDecoration(hintText: 'Session Code')),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
//           ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);
//                 setState(() {
//                   _role = Role.viewer;
//                   _connecting = true;
//                   _sessionCode = code;
//                 });
//                 _joinSession(code);
//               },
//               child: const Text('Join')),
//         ],
//       ),
//     );
//   }

//   Future<void> _stopSession() async {
//     setState(() {
//       _connecting = false;
//       _role = Role.none;
//       _sessionCode = null;
//     });
//     await _cleanup();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final localPreview = SizedBox(width: 160, height: 120, child: RTCVideoView(_localRenderer, mirror: true));
//     final remoteView = Expanded(child: Container(color: Colors.black87, child: RTCVideoView(_remoteRenderer)));

//     return Scaffold(
//       appBar: AppBar(title: const Text('Screen Share WebRTC')),
//       body: Column(children: [
//         const SizedBox(height: 12),
//         Row(mainAxisAlignment: MainAxisAlignment.center, children: [
//           ElevatedButton(
//               onPressed: (_role == Role.none) ? _startSharing : null,
//               child: _connecting && _role == Role.sharer
//                   ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
//                   : const Text('Share Screen')),
//           const SizedBox(width: 12),
//           ElevatedButton(onPressed: (_role == Role.none) ? _showJoinDialog : null, child: const Text('View Screen')),
//           const SizedBox(width: 12),
//           ElevatedButton(
//               onPressed: (_role == Role.none) ? null : _stopSession,
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//               child: const Text('Stop')),
//         ]),
//         const SizedBox(height: 12),
//         if (_sessionCode != null)
//           Card(
//               margin: const EdgeInsets.symmetric(horizontal: 40),
//               color: Colors.blue.shade100,
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
//                   Text('Session Code: $_sessionCode', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//                   IconButton(icon: const Icon(Icons.copy), onPressed: () => Clipboard.setData(ClipboardData(text: _sessionCode!))),
//                 ]),
//               )),
//         const SizedBox(height: 12),
//         Expanded(
//           child: Stack(
//             children: [remoteView, if (_role == Role.sharer) Positioned(top: 12, right: 12, child: ClipRRect(borderRadius: BorderRadius.circular(8), child: localPreview))],
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text('Role: ${_role == Role.sharer ? 'Sharing' : _role == Role.viewer ? 'Viewing' : 'None'}'),
//         const SizedBox(height: 12),
//       ]),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'dart:core';
// import 'package:flutter_foreground_task/flutter_foreground_task.dart';
// import 'package:janus_client/janus_client.dart';
// //import 'package:screen_sharing_call/widgets/JanusScreenSharing.dart';
// import 'app_controller/screen_controller/confi.dart';
// import 'app_controller/screen_controller/januscreen.dart';


// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//   final String title;
//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   WebSocketJanusTransport? websocketTransport;
//   JanusClient? client;
//   JanusSession? session;
//   JanusVideoRoomPlugin? videoRoomPlugin;
//   int roomId = 1234;

//   @override
//   Widget build(BuildContext context) {
//     return WithForegroundTask(
//         child: Scaffold(
//       appBar: AppBar(
//         title: Text(widget.title),
//       ),
//       body: OrientationBuilder(
//         builder: (context, orientation) {
//           return Center(
//               child: Container(
//                   width: MediaQuery.of(context).size.width,
//                   color: Colors.white10,
//                   child: JanusScreenSharing(
//                     isPublisher: true,
//                     roomId: roomId,
//                     serverUrl: servermap['janus_ws']!,
//                     username: "customer",
//                   )));
//         },
//       ),
//     ));
//   }
// }


// import 'package:flutter/material.dart';
// import 'app_controller/screen_controller/childscreen.dart';
// import 'app_controller/screen_controller/parrent_scrren.dart';
// import 'screens/homepage.dart'; // Make sure the spelling matches

// void main() {
//   runApp(const ParentControlApp());
// }

// class ParentControlApp extends StatelessWidget {
//   const ParentControlApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Parent Control App',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       home: const Homepage(),
//     );
//   }
// }

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // You can generate a random channel code
//     final String channelCode = DateTime.now().millisecondsSinceEpoch.toString();

//     return Scaffold(
//       appBar: AppBar(title: const Text("Parent Control App")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             ElevatedButton(
//               child: const Text("Parent: Share Screen"),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => ParentScreenShare(channelCode: channelCode),
//                   ),
//                 );
//               },
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               child: const Text("Child: View Screen"),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const EnterChannelPage()),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class EnterChannelPage extends StatefulWidget {
//   const EnterChannelPage({super.key});

//   @override
//   _EnterChannelPageState createState() => _EnterChannelPageState();
// }

// class _EnterChannelPageState extends State<EnterChannelPage> {
//   final TextEditingController _controller = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Enter Channel Code")),
//       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: _controller,
//               decoration: const InputDecoration(labelText: "Channel Code"),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               child: const Text("Join as Child"),
//               onPressed: () {
//                 final code = _controller.text.trim();
//                 if (code.isNotEmpty) {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => ChildScreenView(channelCode: code),
//                     ),
//                   );
//                 }
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }