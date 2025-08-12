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


// //import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart'; // This is generated by FlutterFire CLI

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized(); // Required for async code in main
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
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
//       home: const HomePage(),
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





import 'package:firebase_core/firebase_core.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:focus_fun_app/Gamescreens/QuizScreen/models/level.dart';
import 'package:focus_fun_app/Gamescreens/QuizScreen/views/start_screen.dart';
import 'package:focus_fun_app/Gamescreens/flagGame/flaggameview.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/components/views/level_screen.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/models/memory_game.dart';
//import 'package:focus_fun_app/Gamescreens/puzzleGame/test_connect.dart';
import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_game.dart';
import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_gameview.dart';
//import 'package:focus_fun_app/Tasks/ShapeTask/seprate_shape_task.dart';
import 'package:focus_fun_app/screens/homepage.dart';
//import 'package:focus_fun_app/screens/welcome_screen.dart';
import 'package:focus_fun_app/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Gamescreens/puzzleGame/match_game.dart';
import 'Tasks/DragTask/seprate_shape_task.dart';
// import your other game start screens here
// import 'package:focus_fun_app/Gamescreens/MemoryGame/start_memory_game.dart';
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
const platform = MethodChannel("com.adsservice.focusfun");

Future<void> main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
   await Firebase.initializeApp();
   SharedPreferences prefs = await SharedPreferences.getInstance();
  bool hasSeenWelcome = prefs.getBool('welcome_seen') ?? false;
 

  

  //  String? launchGameRoute;
  // int launchGameDuration = 0;

   String initialRoute =
      WidgetsBinding.instance.platformDispatcher.defaultRouteName;

  // Remove leading slash if present
  if (initialRoute.startsWith('/')) {
    initialRoute = initialRoute.substring(1);
  }
  Widget startScreen;
  
    if (initialRoute.isNotEmpty && initialRoute != '/') {
    // App reopened with a specific game route from ReopenReceiver
    debugPrint("Launching game from ReopenReceiver: $initialRoute");
    startScreen = await loadGameScreen('/$initialRoute');
  }
  //  if (launchGameRoute != null && launchGameRoute.isNotEmpty) {
  //   // Launch directly into requested game with duration
  //   startScreen = await loadGameScreen(launchGameRoute, duration: launchGameDuration);
  // } 
  else {
  
      startScreen = hasSeenWelcome ? Homepage() : SplashScreen();
    }
  




  runApp(MyApp(startScreen: startScreen));
}
  


Future<String> getSavedRoute() async {
  try {
    final String route = await platform.invokeMethod("getSavedRoute");
    return route;
  } catch (e) {
    return '/';
  }
}
Future<Widget> loadGameScreen(String route, {int duration = 0}) async {
  switch (route) {
    case '/quiz_start':
      return await loadQuizStartScreen();
    case '/memory_start':
      return await loadMemoryStartScreen();
    case '/flag_start':
      return Flaggameview();  // Pass duration if needed
    case '/connect_puzzel':
      return GameWidget(game: MatchGame());
    case '/swipe_task':
      return BubbleGameview();
    case '/drag_task':
      return SeparateShapesVisualPage();
    default:
      return Homepage();
  }
}
Future<void> clearSavedRoute() async {
  try {
    await platform.invokeMethod("clearSavedRoute");
  } catch (e) {
    // Handle error
  }
}

Future<Widget> loadQuizStartScreen() async {
  final String data = await rootBundle.loadString('assets/questions.json');
  final Map<String, dynamic> jsonResult = jsonDecode(data);
  final List<dynamic> levelList = jsonResult['levels'];
  final List<Level> levels = levelList.map((e) => Level.fromJson(e)).toList();
  return StartScreen(levels: levels); // Quiz start screen
}

// Placeholder for memory game
Future<Widget> loadMemoryStartScreen() async {
  final jsonStr = await rootBundle.loadString('assets/rounds.json');

  final Map<String, dynamic> jsonMap = json.decode(jsonStr);
  final List<dynamic> levelList = jsonMap['levels'];

  final List<GameLevel> levels =  levelList.map((e) => GameLevel.fromJson(e)).toList();

  return LevelsScreen(allLevels: levels); // Replace with actual widget
}

// Placeholder for timer game
Future<Widget> loadTimerStartScreen() async {
  return Flaggameview(); // Replace with actual widget
}
Future<Widget> loadConnectStartScreen() async {
  return GameWidget(game: MatchGame()); // Replace with actual widget
}

Future<Widget> loadSwipeTaskScreen() async {
  return  BubbleGameview(); // Replace with actual widget
}
Future<Widget> loadDragTaskScreen() async {
  return SeparateShapesVisualPage(); // Replace with actual widget
}
class MyApp extends StatelessWidget {
  final Widget startScreen;
  const MyApp({super.key, required this.startScreen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FocusFun',
      home: startScreen,
      
    );
  }
}


// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_webrtc/flutter_webrtc.dart';
// import 'package:focus_fun_app/app_controller/screen_controller/signaling.dart';
// import 'package:get/get.dart';
// import 'package:uuid/uuid.dart';
// //import '../../signaling.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: 'Screen Mirroring App',
//       home: HomeScreen(),
//     );
//   }
// }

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

// class ChildScreen extends StatefulWidget {
//   @override
//   _ChildScreenState createState() => _ChildScreenState();
// }

// class _ChildScreenState extends State<ChildScreen> {
//   final Signaling _signaling = Signaling();
//   final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
//   final _uuid = Uuid();

//   String? _generatedCode;
//   bool _isAccepted = false;

//   @override
//   void initState() {
//     super.initState();
//     _remoteRenderer.initialize();
//     _signaling.onAddRemoteStream = (stream) {
//       _remoteRenderer.srcObject = stream;
//       setState(() {});
//     };
//     _generateCode();
//   }

//   Future<void> _generateCode() async {
//     String code = _uuid.v4().substring(0, 8).toUpperCase();
//     setState(() {
//       _generatedCode = code;
//     });

//     // Optional: save in 'sessions' collection to track active codes
//     await FirebaseFirestore.instance.collection('sessions').doc(code).set({
//       'status': 'pending',
//       'createdAt': Timestamp.now(),
//     });
//   }

//   Future<void> _startScreenSharing() async {
//     if (_generatedCode == null) return;
//     try {
//       await _signaling.createRoom(_remoteRenderer, _generatedCode!);
//       setState(() {
//         _isAccepted = true;
//       });
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to start screen sharing: $e');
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
//             Text('Code: ${_generatedCode ?? "Generating..."}',
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
//             SizedBox(height: 24),
//             if (!_isAccepted)
//               ElevatedButton(
//                 onPressed: _startScreenSharing,
//                 child: Text('Start Screen Sharing'),
//               ),
//             if (_isAccepted) Text('Streaming Screen...', style: TextStyle(fontSize: 16)),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _remoteRenderer.dispose();
//     _signaling.hangUp();

//     if (_generatedCode != null) {
//       FirebaseFirestore.instance.collection('sessions').doc(_generatedCode).delete();
//       FirebaseFirestore.instance.collection('rooms').doc(_generatedCode).delete();
//     }
//     super.dispose();
//   }
// }
// class ParentScreen extends StatefulWidget {
//   @override
//   _ParentScreenState createState() => _ParentScreenState();
// }

// class _ParentScreenState extends State<ParentScreen> {
//   final Signaling _signaling = Signaling();
//   final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
//   final TextEditingController _codeController = TextEditingController();

//   String? _error;

//   @override
//   void initState() {
//     super.initState();
//     _remoteRenderer.initialize();
//     _signaling.onAddRemoteStream = (stream) {
//       _remoteRenderer.srcObject = stream;
//       setState(() {});
//     };
//   }

//   Future<void> _connectToChild(String code) async {
//     try {
//       final normalizedCode = code.trim().toUpperCase();
//       await _signaling.joinRoom(normalizedCode, _remoteRenderer);
//       setState(() {
//         _error = null;
//       });
//     } catch (e) {
//       setState(() {
//         _error = 'Invalid Code or Connection Failed';
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Parent Device')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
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
//             ElevatedButton(
//               onPressed: () => _connectToChild(_codeController.text),
//               child: Text('Connect'),
//             ),
//             SizedBox(height: 20),
//             Expanded(
//               child: _remoteRenderer.srcObject == null
//                   ? Center(child: Text('Waiting for stream...'))
//                   : RTCVideoView(_remoteRenderer,
//                       objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _remoteRenderer.dispose();
//     _signaling.hangUp();
//     _codeController.dispose();
//     super.dispose();
//   }
// }