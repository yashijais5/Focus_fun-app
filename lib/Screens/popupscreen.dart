
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/services.dart';
import 'package:focus_fun_app/Gameflow/game_runner.dart';
import 'package:focus_fun_app/Gameflow/gameflow.dart';
import 'package:focus_fun_app/Gamescreens/flagGame/flaggameview.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/components/views/level_screen.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/models/memory_game.dart';

//import 'package:focus_fun_app/main.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Gamescreens/QuizScreen/models/level.dart';
import '../Gamescreens/QuizScreen/views/start_screen.dart';
import 'game_selction.dart';
//import 'homepage.dart';
class PopupScreen extends StatefulWidget {
  const PopupScreen({super.key});

  @override
  State<PopupScreen> createState() => _PopupScreenState();
}

class _PopupScreenState extends State<PopupScreen> {
  final List<int> timerOptions = [60, 15, 30, 40]; // seconds
  late int selectedTimerSec;
  static const platform = MethodChannel("com.adsservice.focusfun");
  final Map<String, String> gameNameMap = {
    '/quiz_start': 'Quiz',
    '/memory_start': 'Memory Game',
    '/swipe_task': 'Swipe Task',
    '/connect_puzzel': 'Connect Puzzle',
    '/drag_task': 'Drag Task',
    '/flag_start': 'Flag Game',
  };

  final List<String> defaultGames = [
    '/quiz_start',
    '/memory_start',
    '/swipe_task',
    '/connect_puzzel',
    '/drag_task',
    '/flag_start',
  ];

  late List<bool> selected;

  String gameSource = 'Default'; // Default or Selected
  List<String> selectedGamesFromPage = [];
  String? selectedTask;

  @override
  void initState() {
    super.initState();
    selectedTimerSec = timerOptions[0];
    selected = List<bool>.filled(defaultGames.length, true);
  }

 
  Future<void> _navigateToGameSelection() async {
    final result = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(builder: (_) => GameSelectionPage()),
    );

    if (result != null) {
      final List<String> games = List<String>.from(result['selectedGames'] ?? []);
      final String? task = result['selectedTask'];

      setState(() {
        selectedGamesFromPage = games;
        selectedTask = task;
        if (games.isNotEmpty && task != null) {
          gameSource = 'Selected';
        } else {
          gameSource = 'Default';
        }
      });
    } else {
      // User cancelled selection (back pressed)
      setState(() {
        gameSource = 'Default';
      });
    }
  }
  
  Future<bool> checkAndRequestPermissions(BuildContext context) async {
    try {
      final bool granted = await platform.invokeMethod("checkAndRequestPermissions");
      if (!granted) {
        await showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => AlertDialog(
            title: const Text("Permissions Required"),
            content: const Text("This app requires 'Appear on top' and 'Alarm' permissions."),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text("Retry"),
              ),
            ],
          ),
        );
      }
      return granted;
    } catch (e) {
      print("Permission check failed: $e");
      return false;
    }
  }
        
   Future<void> _startLoop() async {
  final granted = await checkAndRequestPermissions(context);
  if (!granted) return;

  // Build the chosen game list
  final chosen = <String>[];
  if (gameSource == 'Default') {
    for (int i = 0; i < defaultGames.length; i++) {
      if (selected[i]) chosen.add(defaultGames[i]);
    }
  } else {
    chosen.addAll(selectedGamesFromPage);
  }

  if (chosen.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pick at least one game.')),
    );
    return;
  }

  // For now: every game uses same timer; could be expanded for per-game times
  final durations = List<int>.filled(chosen.length, selectedTimerSec);
  const pauseSeconds = 15; // pause between games before reopening

  try {
    await platform.invokeMethod('scheduleGameLoop', {
      'games': chosen,
      'durations': durations,
      'pauseSeconds': pauseSeconds,
    });

    // Immediately minimize after scheduling
    await platform.invokeMethod('minimizeApp');
   
  } catch (e) {
    debugPrint("Error calling native scheduleGameLoop: $e");
  }
}


 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black54,
      body: Center(
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  '🎮 Set Timer & Games',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                // Timer Dropdown Row with Expanded for dropdown width constraint
                Row(
                  children: [
                    const Text('Timer: ', style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonHideUnderline(
                        child: DropdownButtonFormField2<int>(
                          value: selectedTimerSec,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: 'Select Timer',
                            filled: true,
                            fillColor: Colors.purple.shade50,
                            labelStyle: const TextStyle(color: Colors.deepPurple),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: const BorderSide(color: Colors.deepPurple),
                            ),
                          ),
                          dropdownStyleData: DropdownStyleData(
                            elevation: 4,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.deepPurple.withOpacity(0.2),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                          ),
                          items: timerOptions
                              .map((e) => DropdownMenuItem<int>(
                                    value: e,
                                    child: Text(
                                      '$e seconds',
                                      style: const TextStyle(color: Colors.deepPurple),
                                    ),
                                  ))
                              .toList(),
                          onChanged: (val) {
                            setState(() {
                              selectedTimerSec = val!;
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Game Source Dropdown Row with Expanded for dropdown width constraint
                Row(
                  children: [
                    const Text('Game Source: ', style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonHideUnderline(
                        child: DropdownButtonFormField2<String>(
                          value: gameSource,
                          isExpanded: true,
                          decoration: InputDecoration(
                            labelText: 'Game Source',
                            filled: true,
                            fillColor: Colors.orange.shade50,
                            labelStyle: const TextStyle(color: Colors.deepOrange),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: const BorderSide(color: Colors.deepOrange),
                            ),
                          ),
                          dropdownStyleData: DropdownStyleData(
                            elevation: 4,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.deepOrange.withOpacity(0.2),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                          ),
                          items: ['Default', 'Selected']
                              .map((e) => DropdownMenuItem<String>(
                                    value: e,
                                    child: Text(e,
                                        style: const TextStyle(color: Colors.deepOrange)),
                                  ))
                              .toList(),
                          onChanged: (val) async {
                            if (val == 'Selected') {
                              await _navigateToGameSelection();
                            }
                            setState(() {
                              gameSource = val ?? gameSource;
                              if (gameSource == 'Default') {
                                selected = List<bool>.filled(defaultGames.length, true);
                                selectedGamesFromPage = [];
                                selectedTask = null;
                              }
                            });
                          },
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  switchInCurve: Curves.easeOutBack,
                  switchOutCurve: Curves.easeInBack,
                  child: gameSource == 'Default'
                      ? Column(
                          key: const ValueKey('default_games'),
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Choose Games:', style: TextStyle(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 12),
                            ...List.generate(defaultGames.length, (i) {
                              final route = defaultGames[i];
                              final friendlyName = gameNameMap[route] ?? route;
                              return CheckboxListTile(
                                value: selected[i],
                                title: Text(friendlyName),
                                activeColor: Colors.blueAccent,
                                controlAffinity: ListTileControlAffinity.leading,
                                onChanged: (v) => setState(() => selected[i] = v ?? false),
                              );
                            }),
                          ],
                        )
                      : Column(
                          key: const ValueKey('selected_games'),
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Selected Games:', style: TextStyle(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 12),
                            if (selectedGamesFromPage.isEmpty) const Text('No games selected.'),
                            for (var game in selectedGamesFromPage)
                              ListTile(
                                title: Text(game),
                                leading: const Icon(Icons.videogame_asset),
                              ),
                            if (selectedTask != null)
                              ListTile(
                                title: Text('Selected Task: $selectedTask'),
                                leading: const Icon(Icons.task),
                              ),
                            TextButton(
                              onPressed: _navigateToGameSelection,
                              child: const Text('Change Selection'),
                            ),
                          ],
                        ),
                ),

                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: _startLoop,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      ),
                      child: const Text('Start'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Animated card widget with scale + opacity animation on build
class _AnimatedGameCard extends StatefulWidget {
  final String title;
  final Color color;
  final IconData icon;

  const _AnimatedGameCard({
    required this.title,
    required this.color,
    this.icon = Icons.videogame_asset,
    Key? key,
  }) : super(key: key);

  @override
  State<_AnimatedGameCard> createState() => _AnimatedGameCardState();
}

class _AnimatedGameCardState extends State<_AnimatedGameCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 450),
      vsync: this,
    );
    _scale = Tween<double>(begin: 0.9, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: ScaleTransition(
        scale: _scale,
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.symmetric(vertical: 6),
          color: widget.color,
          child: ListTile(
            leading: Icon(widget.icon, color: Colors.blueAccent),
            title: Text(widget.title),
          ),
        ),
      ),
    );
  }
}


// class Popupscreen extends StatefulWidget {
//   const Popupscreen({super.key});

//   @override
//   State<Popupscreen> createState() => _PopupscreenState();
// }

// class _PopupscreenState extends State<Popupscreen> with WidgetsBindingObserver  {

   
//  final List<String> timerOptions = ['1 min', '2 min', '5 min', '10 min'];
//   final List<String> gameOptions = ['Default', 'Selected Games'];

//   String selectedTimer = '5 min';
//   String selectedGame = 'Default';

   
//   final platform = MethodChannel("com.adsservice.focusfun");

// List<Future<void> Function(BuildContext)> gameLaunchers = [];
//   @override
//   void initState()  {
//     super.initState();
//       // loadLevels();
//       // loadUserName();
//       // loadLevelsFromJson();
//        WidgetsBinding.instance.addObserver(this);

//     // Resume game if needed
    
    
//   }
  
//  final List<String> defaultRoutes = [
//     '/quiz_start',
//     '/memory_start',
//     '/swipe_task',
//     '/connect_puzzel',
//     '/drag_task',
//     '/arrow_task',
//     '/flag_start',
//   ];
 

//  Future<void> launchNextGameFlow({required int delayMillis}) async {
//     // Build games list for native (route + duration per game)
//     final List<Map<String, dynamic>> games = defaultRoutes
//         .map((route) => {"route": route, "durationMillis": delayMillis})
//         .toList();

//     try {
//       // Save sequence to native SharedPreferences
//       await platform.invokeMethod('saveGameSequence', {"games": games});

//       // Set resume flag in Flutter side as well (optional but useful)
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setBool('shouldResumeGameLoop', true);

//       // Schedule reopen after initial delay (delayMillis)
//       await platform.invokeMethod('scheduleAppReopen', {"delayMillis": delayMillis});

//       // Close popup and minimize
//       Navigator.of(context).pop();
//       await Future.delayed(const Duration(milliseconds: 200));
//       await platform.invokeMethod('minimizeApp');
//     } on PlatformException catch (e) {
//       print('Platform error launching next game: $e');
//     }
//   }

//   Future<bool> checkAndRequestPermissions(BuildContext context) async {
// //const platform = MethodChannel("com.adsservice.focusfun");
 
// try {
// final bool granted = await platform.invokeMethod("checkAndRequestPermissions");
// if (!granted) {
// await showDialog(
// context: context,
// barrierDismissible: false,
// builder: (_) => AlertDialog(
// title: Text("Permissions Required"),
// content: Text("This app requires 'Appear on top' and 'Alarm' permissions."),
// actions: [
// TextButton(
// onPressed: () async{
 
//  Navigator.of(context).pop();


// },
// child: Text("Retry"),
// ),
// ],
// ),
// );
// }
// return granted;
// } catch (e) {
// print("Permission check failed: $e");
// return false;
// }
// }


//  @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     super.dispose();
//   }

//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) async {
//     if (state == AppLifecycleState.paused) {
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setBool('shouldResumeGameLoop', true);
//     }
//   }




// String getRouteName(int index) {
//   switch (index) {
//     case 0:
//       return "/quiz_start";
//     case 1:
//       return "/memory_start";
//     case 2:
//       return "/flag_start";
//     default:
//       return "/quiz_start";
//   }
// }
// Future<void> launchNextGame(BuildContext context, {required int delaySeconds}) async {
//   final granted = await checkAndRequestPermissions(context);
//   if (!granted) return;

//   try {
//     final prefs = await SharedPreferences.getInstance();
//     final int gameIndex = 0;

//     await prefs.setBool('shouldResumeGameLoop', true);
//     await prefs.setInt('gameIndex', gameIndex);
//     await prefs.setInt('gameDelay', delaySeconds);

//     await platform.invokeMethod("saveGameToLaunch", {
//       "routeName": getRouteName(gameIndex),
//     });

//     await platform.invokeMethod("scheduleAppReopen", {
//       "delayMillis": delaySeconds * 1000,
//     });

//     Navigator.of(context).pop(); // Close popup
//     await Future.delayed(Duration(milliseconds: 300));
//     await platform.invokeMethod("minimizeApp");
//   } catch (e) {
//     print("Error launching game: $e");
//   }
// }
//     int timerMinutesFromString(String s) {
//     // Support our test option '0.1' meaning 6 sec for quick testing
//     if (s.startsWith('0.1')) return 0; // we'll handle fractional separately
//     return int.tryParse(s.split(' ')[0]) ?? 1;
//   }
//    int durationMillisFromString(String s) {
//     if (s.startsWith('0.1')) return 6000; // 6 seconds for quick tests
//     final minutes = timerMinutesFromString(s);
//     return minutes * 60 * 1000;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//         child: Material(
//           color: Colors.transparent,
//           child: Container(
//             width: MediaQuery.of(context).size.width * 0.9,
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(30),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.purpleAccent.withOpacity(0.3),
//                   blurRadius: 25,
//                   spreadRadius: 2,
//                 ),
//               ],
//               gradient: LinearGradient(
//                 colors: [Colors.purple.shade50, Colors.purple.shade100],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//             child: StatefulBuilder(
//               builder: (context, setState) {
//                 return Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     // Close icon
//                     Align(
//                       alignment: Alignment.topRight,
//                       child: GestureDetector(
//                         onTap: () => Navigator.pop(context),
//                         child: const Icon(Icons.close, color: Colors.red, size: 28),
//                       ),
//                     ),

//                     const SizedBox(height: 10),

//                     // Title
//                     Text(
//                       "🎮 Set Timer & Task",
//                       style: GoogleFonts.balooBhai2(
//                         fontSize: 24,
//                         color: Colors.deepPurple.shade700,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ).animate().fade(duration: 500.ms).scale(),

//                     const SizedBox(height: 25),

//                     // Timer dropdown
//                     DropdownButtonFormField2<String>(
//                       value: selectedTimer,
//                       isExpanded: true,
//                       decoration: InputDecoration(
//                         labelText: 'Select Timer',
//                         filled: true,
//                         fillColor: Colors.purple.shade50,
//                         labelStyle: const TextStyle(color: Colors.deepPurple),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(20),
//                           borderSide: const BorderSide(color: Colors.deepPurple),
//                         ),
//                       ),
//                       dropdownStyleData: DropdownStyleData(
//                         elevation: 4,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(15),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.deepPurple.withOpacity(0.2),
//                               blurRadius: 10,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                       ),
//                       items: timerOptions
//                           .map((e) => DropdownMenuItem(
//                                 value: e,
//                                 child: Text(e,
//                                     style: GoogleFonts.poppins(
//                                         color: Colors.deepPurple)),
//                               ))
//                           .toList(),
//                       onChanged: (val) => setState(() => selectedTimer = val!),
//                     ).animate().slideX(begin: 1).fade(),

//                     const SizedBox(height: 20),

//                     // Game dropdown
//                     DropdownButtonFormField2<String>(
//                       value: selectedGame,
//                       isExpanded: true,
//                       decoration: InputDecoration(
//                         labelText: 'Select Game/Task',
//                         filled: true,
//                         fillColor: Colors.orange.shade50,
//                         labelStyle: const TextStyle(color: Colors.deepOrange),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(20),
//                           borderSide: const BorderSide(color: Colors.deepOrange),
//                         ),
//                       ),
//                       dropdownStyleData: DropdownStyleData(
//                         elevation: 4,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(15),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.deepOrange.withOpacity(0.2),
//                               blurRadius: 10,
//                               offset: const Offset(0, 4),
//                             ),
//                           ],
//                         ),
//                       ),
//                       items: gameOptions
//                           .map((e) => DropdownMenuItem(
//                                 value: e,
//                                 child: Text(e,
//                                     style: GoogleFonts.poppins(
//                                         color: Colors.deepOrange)),
//                               ))
//                           .toList(),
//                       onChanged: (val) {
//                         setState(() => selectedGame = val!);
//                         if (val == 'Selected Games') {
//                           Navigator.pop(context); // Close popup
//                           Navigator.pushNamed(context, '/select-games');
//                         }
//                       },
//                     ).animate().slideX(begin: -1).fade(),

//                     const SizedBox(height: 30),

//                     // Start button
//                     ElevatedButton.icon(
//                       onPressed: () {
                       
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(content: Text("Timer: $selectedTimer started!")),
//                         );
//                         final int ms = durationMillisFromString(selectedTimer);
//               launchNextGameFlow(delayMillis: ms);
//                         //  final int minutes =
//                         //     int.tryParse(selectedTimer.split(' ')[0]) ?? 5;
//                         // final Duration  interval = Duration(seconds: 20);

//                         // // Reset index
//                         // launchNextGame(delaySeconds: interval.inSeconds,context);
//                       },
//                       icon: const Icon(Icons.play_arrow, color: Colors.white),
//                       label: Text(
//                         "Start",
//                         style: GoogleFonts.poppins(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       ),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.green,
//                         padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(25),
//                         ),
//                         shadowColor: Colors.greenAccent,
//                         elevation: 10,
//                       ),
//                     ).animate().fade(duration: 600.ms).slideY(begin: 0.3),
//                   ],
//                 );
//               },
//             ),
//           ),
//         ),
//       );
//   }
// }





 

