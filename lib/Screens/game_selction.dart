import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:focus_fun_app/Gamescreens/QuizScreen/models/level.dart';
import 'package:focus_fun_app/Gamescreens/QuizScreen/views/start_screen.dart';
import 'package:focus_fun_app/Gamescreens/flagGame/flaggameview.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/components/views/level_screen.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/models/memory_game.dart';
//import 'package:focus_fun_app/Gamescreens/puzzleGame/connect_puzzle_screen.dart';
import 'package:focus_fun_app/screens/dummy_payment.dart';
import 'package:focus_fun_app/screens/program.dart';
//import 'package:focus_fun_app/Gamescreens/puzzleGame/level_data.dart';
import 'package:google_fonts/google_fonts.dart';

class GameSelectionPage extends StatefulWidget {
  @override
  _GameSelectionPageState createState() => _GameSelectionPageState();
}

class _GameSelectionPageState extends State<GameSelectionPage> {
  late List<Level> levels = [];
   late List<GameLevel> glevel=[];

   @override
  void initState()  {
    super.initState();
      loadLevels();
     
      loadLevelsFromJson();
     
  }


     Future<void> loadLevelsFromJson() async {
  final jsonStr = await rootBundle.loadString('assets/rounds.json');

  final Map<String, dynamic> jsonMap = json.decode(jsonStr);
  final List<dynamic> levelList = jsonMap['levels'];

  final List<GameLevel> levels =  levelList.map((e) => GameLevel.fromJson(e)).toList();
   setState(() {
     glevel=levels;
   });
 
}

  Future<void> loadLevels() async {
    final String data = await rootBundle.loadString('assets/questions.json');
    final Map<String, dynamic> jsonResult = jsonDecode(data);
    final List<dynamic> levelList = jsonResult['levels'];
    final List<Level> loadedLevels =
        levelList.map((e) => Level.fromJson(e)).toList();

    setState(() {
      levels = loadedLevels;
    });
  }

 void navigateToGame(BuildContext context, String gameName) {
  final lowerName = gameName.toLowerCase();

  if (lowerName.contains('quiz - math') ||
      lowerName.contains('quiz - english') ||
      lowerName.contains('quiz - gk')) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => StartScreen(levels: levels)),
    );
  } else if (lowerName.contains('flag game')) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => Flaggameview()),
    );
  } else if (lowerName.contains('alphabet match')) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => Flaggameview()), // ✅ Correct screen
    );
  } else if (lowerName.contains('memory game')) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => LevelsScreen(allLevels: glevel)),
    );
  } else if (lowerName.contains('find picture')) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => LevelsScreen(allLevels: glevel)),
    );
  } else {
    // Default fallback
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => Program()),
    );
  }
}

// void _unlockGame(String name) {
//     setState(() {
//       unlockedGames.add(name);
//     });
//   }


  final List<Map<String, String>> games = [
    {
      'name': 'Quiz - Math',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/af36fb22cb791170fd60a457390222ec.png',
    },
    {
      'name': 'Quiz - English',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
    {
      'name': 'Quiz - GK',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/af36fb22cb791170fd60a457390222ec.png',
    },
    {
      'name': 'Find Picture',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
    {
      'name': 'Memory Game',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
    {
      'name': 'Flag Game',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
    {
      'name': 'Alphabet Match',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/af36fb22cb791170fd60a457390222ec.png',
    },
    {
      'name': 'Number Hunt',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
  ];
   List<String> unlockedGames = ['Quiz - Math', 'Memory Game'];
  final List<Map<String, String>> tasks = [
    {
      'name': 'Swipe Task',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
    {
      'name': 'Screen Task',
      'image': 'https://res.cloudinary.com/dphtfwnx4/image/upload/v1753447800/screen_task_xeq7r8.png',
    },
    {
      'name': 'Drag Task',
      'image': 'https://res.cloudinary.com/dphtfwnx4/image/upload/v1753447799/match_task_sgzkvu.png',
    },
    {
      'name': 'Match Task',
      'image': 'https://res.cloudinary.com/dphtfwnx4/image/upload/v1753447800/drag_task_fwldju.png',
    },
  ];

  List<String> selectedGames = [];
  String? selectedTask;

  List<List<Map<String,String>>> _chunkList(List<Map<String,String>> list, int size) {
   List<List<Map<String, String>>> chunks = [];
    for (var i = 0; i < list.length; i += size) {
      chunks.add(list.sublist(i, i + size > list.length ? list.length : i + size));
    }
    return chunks;
  }

  // void _toggleGame(String game) {
  //   setState(() {
  //     if (selectedGames.contains(game)) {
  //       selectedGames.remove(game);
  //     } else {
  //       if (selectedGames.length < 3) {
  //         selectedGames.add(game);
  //       } else {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           SnackBar(content: Text('You can only select up to 3 games')),
  //         );
  //       }
  //     }
  //   });
  // }

  void _selectTask(String task) {
    setState(() {
      selectedTask = task;
    });
  }

  @override
  Widget build(BuildContext context) {
    final gamePages = _chunkList(games, 4);
    final taskPages = _chunkList(tasks, 4);
   
    return Scaffold(
      backgroundColor: Colors.lightBlue.shade50,
      // appBar: AppBar(
      //   title: Text("🎮 Kids Game Zone"),
      //   backgroundColor: Colors.purple.shade400,
      //   centerTitle: true,
      //   elevation: 5,
      // ),
      body: Stack(


        children: [

          Positioned.fill(
            child: Image.asset(
              'assets/images/game_backgrond.png', // replace with your image path
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
            "🎯 Selected Game & Task",
            style:  GoogleFonts.bangers(
      fontSize: 28,
      color: Colors.white,
    ),
          //   style: TextStyle(
          //     fontSize: 22,
          //     fontWeight: FontWeight.bold,
          //     fontFamily: GoogleFonts.bubblegumSans().fontFamily, // or use GoogleFonts.bubblegumSans().fontFamily
          //     color: Colors.purple.shade700,
          //     letterSpacing: 1.5,
          //     shadows: [
          // Shadow(
          //   blurRadius: 3,
          //   color: Colors.black26,
          //   offset: Offset(2, 2),
          // ),
          //     ],
          //   ),
          ),
                  const SizedBox(height: 12),
                  Container(
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 6)],
                    ),
                    child: selectedGames.isEmpty && selectedTask == null
                        ? Center(child: Text("Select your game & task"))
                        : GridView.count(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 2,
                           children: [
            // For each selected game, show 3 buttons with different styles
           ...selectedGames.expand((game) {
            final gameData = games.firstWhere((g) => g['name'] == game, orElse: () => {});
            final imageUrl = gameData['image'];
          
            return [
              GameButton(
          text: game,
          image: imageUrl.toString(),
          colors: [Colors.greenAccent, Colors.teal],
              )
            ];
          }),
          if (selectedTask != null) ...[
            () {
              final taskData = tasks.firstWhere((t) => t['name'] == selectedTask, orElse: () => {});
              final taskImage = taskData['image'];
          
              return GameButton(
          text: selectedTask!,
          image: taskImage.toString(),
          colors: [Color(0xFF0099FF), Color(0xFFFFD622)],
              );
            }(),
          ],
          
          ],
                          ),
                  ),
                  const SizedBox(height: 30),
                  Text("🕹️ Choose Game", style:  GoogleFonts.bangers(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    )),
                  SizedBox(
  height: 340,
  child: PageView.builder(
    itemCount: gamePages.length,
    controller: PageController(viewportFraction: 0.95),
    scrollDirection: Axis.horizontal,
    itemBuilder: (context, index) {
      final pageGames = gamePages[index];

      return Padding(
        padding: const EdgeInsets.all(4.0),
        child: Container(
         height: 300,
          
          decoration: BoxDecoration(
            gradient: LinearGradient(
        colors: [Color(0xFF00C9FF), Color(0xFF92FE9D)], // Blue to green
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
        BoxShadow(
          color: Colors.black26,
          blurRadius: 6,
          offset: Offset(2, 4),
        )
            ],
          ),
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 10,
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 1.9,
                physics: const NeverScrollableScrollPhysics(),
                children: pageGames.map((game) {
                  final isUnlocked = unlockedGames.contains(game['name']);
                  return buildGameCard(game, isUnlocked, context);
                }).toList(), 
              ),
            ),
          ),
        ),
      );
    },
  ),
),
                  const SizedBox(height: 30),
                  Text(" Choose Task", style:  GoogleFonts.bangers(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    )),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 280,
                    child: PageView.builder(
                      itemCount: taskPages.length,
                      controller: PageController(viewportFraction: 0.95),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        final pageTasks = taskPages[index];
                        return Container(

                          
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors:[Color(0xFFff9a9e), Color(0xFFfad0c4)], // Blue to green
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 6,
        offset: Offset(2, 4),
      )
    ],
  ),
                          child: Card(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            elevation: 4,
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: GridView.count(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                childAspectRatio: 2.3,
                                physics: NeverScrollableScrollPhysics(),
                                children: pageTasks.map((task) {
                                  return GestureDetector(
                                    onTap: () => _selectTask(task['name']!),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: selectedTask == task
                                              ? [Colors.orangeAccent, Colors.deepOrange]
                                              : [Colors.greenAccent, Colors.teal],
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                        boxShadow: [BoxShadow(color:  const Color.fromARGB(255, 230, 208, 10), blurRadius: 0, offset: Offset(4, 4),
                                                spreadRadius: 0,)],
                                      ),
                                      alignment: Alignment.center,
                                      child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                              child: Image.network(
                                task['image']!,
                                height: 60,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Text(
                                task['name']!,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: 'Comic Sans MS',
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                                                ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: ElevatedButton(
                        
                        onPressed: () {
                          if (selectedGames.isNotEmpty && selectedTask != null) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text("Game(s): ${selectedGames.join(', ')} & Task: $selectedTask"),
                            ));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text("Please select at least one game and one task"),
                            ));
                          }
                        },
                        style:  ElevatedButton.styleFrom(
                       
                          
                          elevation: 4,
                          padding: EdgeInsets.symmetric(horizontal: 50,vertical: 10 ,),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.purple.withOpacity(0.4),
                        ).copyWith(
                          backgroundColor: MaterialStateProperty.resolveWith<Color>(
                            (Set<MaterialState> states) => Colors.transparent,
                          ),
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF7C4DFF), // Deep Purple
                                Color(0xFFFF4081), // Pink Accents
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Container(
                            height: 50,
                            alignment: Alignment.center,
                            child: Text(
                              'Start Now',
                              style: GoogleFonts.fredoka(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  

  }

  Widget buildGameCard(Map<String, String> game, bool isUnlocked, BuildContext context) {
    final isSelected = selectedGames.contains(game['name']);
  return GestureDetector(
     onTap: () async {
      if (!isUnlocked) {
        final unlocked = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DummyPaymentPage(gameName: game['name']!),
          ),
        );
        if (unlocked == true) {
          setState(() {
            unlockedGames.add(game['name']!);
          });
        }
      } else {
        setState(() {
          if (isSelected) {
            selectedGames.remove(game['name']);
          } else {
            selectedGames.add(game['name']!);
          }
        });
      }
    },
    child: Container(
      // width: 150,
      height: 280, // ✅ Fix the height to avoid overflow
      child: Stack(
        children: [


          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isUnlocked
                    ? [Colors.purple.shade100, Colors.purple.shade300]
                    : [Colors.grey.shade400, Colors.grey.shade600],
              ),
              borderRadius: BorderRadius.circular(16),
             border: Border.all(color:const Color.fromARGB(255, 225, 153, 238) ),
              boxShadow: [
                BoxShadow(
                  color:  Colors.pinkAccent,
                  blurRadius: 0,
                  offset: Offset(4, 4),
                  spreadRadius: 0
                )
              ],
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    game['image']!,
                    height: 100,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    color: isUnlocked ? null : Colors.black.withOpacity(0.4),
                    colorBlendMode: isUnlocked ? null : BlendMode.darken,
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Text(
                        game['name']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: GoogleFonts.comicNeue().fontFamily,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [Shadow(blurRadius: 3, color: Colors.black26)],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (!isUnlocked)
            Positioned.fill(
              child: Align(
                alignment: Alignment.center,
                child: Container(
                  width: 100,
                  height: 80,
                  child: Image.asset(
                    'assets/images/lock.png', // ✅ Make sure lock.png exists in assets
                    fit: BoxFit.contain,
                   
                  ),
                ),
              ),
            ),

             if (isUnlocked && isSelected)
            Positioned(
              top: 8,
              right: 8,
              child: Icon(Icons.check_circle, color: Colors.white, size: 24),
            ),
        ],
      ),
    ),
  );
}

}


class GameButton extends StatelessWidget {
  final String text;
  final String image;
  final List<Color> colors;

  const GameButton({required this.text, required this.colors,required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
                         BoxShadow(
                                          blurRadius: 0,
                                          color: Color(0xFFB555CB),
                                          offset: Offset(4, 4),
                                          spreadRadius: 0,
                                        ),
                                      ],
        
      ),
      child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                              child: Image.network(
                                image,
                                height: 70,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Text(
                                text,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontFamily: GoogleFonts.comicNeue().fontFamily,
                                  color: Colors.deepPurple,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
    );
  }
}


// class GameSelectionPage extends StatefulWidget {
//   @override
//   _GameSelectionPageState createState() => _GameSelectionPageState();
// }

// class _GameSelectionPageState extends State<GameSelectionPage> {
//   final List<String> games = [
//     'Quiz - Math',
//     'Quiz - English',
//     'Quiz - GK',
//     'Find picture',
//   ];

//   final List<String> tasks = [
//     'Swip - Task',
//     'Screen task',
//   ];

//   String? selectedGame;
//   String? selectedTask;
//   bool showSelection = false;

//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(Duration.zero, _showInitialDialog);
//   }

//   void _showInitialDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => AlertDialog(
//         title: Text("👋 Welcome"),
//         content: Text("Please select a game from 'List of Games' and a task from 'List of Tasks'. Then press Start."),
//         actions: [
//           ElevatedButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text("OK"),
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
//           ),
//         ],
//       ),
//     );
//   }

//   List<List<String>> _chunkList(List<String> list, int size) {
//     List<List<String>> chunks = [];
//     for (var i = 0; i < list.length; i += size) {
//       chunks.add(list.sublist(i, i + size > list.length ? list.length : i + size));
//     }
//     return chunks;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final gamePages = _chunkList(games, 4);

//     return Scaffold(
//       backgroundColor: Colors.lightBlue.shade50,
//       appBar: AppBar(
//         title: Text("🎮 Kids Game Zone"),
//         backgroundColor: Colors.purple.shade400,
//         centerTitle: true,
//         elevation: 5,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             TitleSection(title: "🎯 Your Selected Game & Task"),
//             const SizedBox(height: 10),

//             // Top card that updates after Start Now
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 6)],
//               ),
//               child: showSelection
//                   ? GridView.count(
//                       shrinkWrap: true,
//                       crossAxisCount: 2,
//                       crossAxisSpacing: 10,
//                       mainAxisSpacing: 10,
//                       childAspectRatio: 3,
//                       physics: NeverScrollableScrollPhysics(),
//                       children: [
//                         GameButton(text: selectedGame!, colors: [Colors.green, Colors.teal]),
//                         GameButton(text: selectedTask!, colors: [Colors.orange, Colors.deepOrange]),
//                       ],
//                     )
//                   : Center(
//                       child: Text(
//                         "Please select your Game and Task",
//                         style: TextStyle(fontSize: 16, color: Colors.black54),
//                       ),
//                     ),
//             ),

//             const SizedBox(height: 25),
//             TitleSection(title: "🕹️ List of Games"),

//             const SizedBox(height: 10),
//            // Groups of 4 for each page

// SizedBox(
//   height: 240, // Enough height for 2x2 grid
//   child: PageView.builder(
//     itemCount: gamePages.length,
//     controller: PageController(viewportFraction: 0.95),
//     itemBuilder: (context, pageIndex) {
//       final pageGames = gamePages[pageIndex];
//       return Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 4.0),
//         child: Card(
//           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//           elevation: 5,
//           child: Padding(
//             padding: const EdgeInsets.all(12),
//             child: GridView.count(
//               crossAxisCount: 2,
//               crossAxisSpacing: 10,
//               mainAxisSpacing: 10,
//               physics: NeverScrollableScrollPhysics(),
//               children: pageGames.map((game) {
//                 final isSelected = selectedGame == game;
//                 return GestureDetector(
//                   onTap: () => setState(() {
//                     selectedGame = game;
//                   }),
//                   child: GameButton(
//                     text: game,
//                     colors: isSelected
//                         ? [Colors.green, Colors.teal]
//                         : [Colors.deepPurpleAccent, Colors.indigo],
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//         ),
//       );
//     },
//   ),
// ),

//             const SizedBox(height: 25),
//             TitleSection(title: "📝 List of Tasks"),

//             const SizedBox(height: 10),
//             GridView.count(
//               shrinkWrap: true,
//               crossAxisCount: 2,
//               crossAxisSpacing: 15,
//               mainAxisSpacing: 15,
//               childAspectRatio: 3,
//               physics: NeverScrollableScrollPhysics(),
//               children: tasks.map((task) {
//                 final isSelected = selectedTask == task;
//                 return GestureDetector(
//                   onTap: () => setState(() {
//                     selectedTask = task;
//                   }),
//                   child: GameButton(
//                     text: task,
//                     colors: isSelected
//                         ? [Colors.green, Colors.teal]
//                         : [Colors.orangeAccent, Colors.deepOrange],
//                   ),
//                 );
//               }).toList(),
//             ),

//             const SizedBox(height: 30),
//             if (selectedGame != null && selectedTask != null)
//               Center(
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.purple,
//                     padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//                   ),
//                   onPressed: () {
//                     setState(() {
//                       showSelection = true;
//                     });
//                   },
//                   child: Text("Start Now", style: TextStyle(fontSize: 18)),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class TitleSection extends StatelessWidget {
//   final String title;

//   const TitleSection({required this.title});

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       title,
//       style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.deepPurple),
//     );
//   }
// }

// class GameButton extends StatelessWidget {
//   final String text;
//   final List<Color> colors;

//   const GameButton({required this.text, required this.colors});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: colors),
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black26,
//             blurRadius: 6,
//             offset: Offset(2, 3),
//           )
//         ],
//       ),
//       child: Center(
//         child: Text(
//           text,
//           textAlign: TextAlign.center,
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//       ),
//     );
//   }
// }
// class GameSelectionPage extends StatefulWidget {
//   @override
//   _GameSelectionPageState createState() => _GameSelectionPageState();
// }

// class _GameSelectionPageState extends State<GameSelectionPage> {
//   final List<String> games = [
//     'Quiz - Math', 'Quiz - English', 'Quiz - GK', 'Find picture',
//     'Memory Game', 'Flag Game', 'Puzzle Game', 'Word Match'
//   ];

//   final List<String> tasks = [
//     'Swipe Task', 'Screen Task', 'Draw Shape', 'Color Match',
//     'Sort Items', 'Trace Letters', 'Animal Sound', 'Number Hunt'
//   ];

//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(Duration.zero, _showInitialDialog);
//   }

//   void _showInitialDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) {
//         return AlertDialog(
//           title: Text("Welcome 👋"),
//           content: Text("Please select a game and a task to get started!"),
//           actions: [
//             ElevatedButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text("OK"),
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   List<List<String>> _chunkList(List<String> list, int size) {
//     List<List<String>> chunks = [];
//     for (var i = 0; i < list.length; i += size) {
//       chunks.add(list.sublist(i, i + size > list.length ? list.length : i + size));
//     }
//     return chunks;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final List<List<String>> gamePages = _chunkList(games, 4); // 2x2 grid = 4 items per page

//     return Scaffold(
//       backgroundColor: Colors.lightBlue.shade50,
//       appBar: AppBar(
//         title: Text("🎮 Kids Game Zone"),
//         backgroundColor: Colors.purple.shade400,
//         centerTitle: true,
//         elevation: 5,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             TitleSection(title: "🎯 Select your Game or Task"),
//             const SizedBox(height: 10),

//             GridView.count(
//               shrinkWrap: true,
//               crossAxisCount: 2,
//               crossAxisSpacing: 15,
//               mainAxisSpacing: 15,
//               childAspectRatio: 1.3,
//               physics: NeverScrollableScrollPhysics(),
//               children: [
//                 GameButton(text: 'Quiz - Math', colors: [Colors.pinkAccent, Colors.orangeAccent]),
//                 GameButton(text: 'Find picture', colors: [Colors.lightBlue, Colors.blueAccent]),
//                 GameButton(text: 'Screen-Task', colors: [Colors.grey.shade200, Colors.grey.shade300]),
//                 GameButton(text: 'Paid Slot', colors: [Colors.redAccent, Colors.pinkAccent]),
//               ],
//             ),

//             const SizedBox(height: 25),
//             TitleSection(title: "🕹️ List of Games"),
//             const SizedBox(height: 10),

//             SizedBox(
//               height: 240,
//               child: PageView.builder(
//                 itemCount: gamePages.length,
//                 controller: PageController(viewportFraction: 0.95),
//                 itemBuilder: (context, pageIndex) {
//                   final pageGames = gamePages[pageIndex];
//                   return Card(
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//                     elevation: 5,
//                     child: Padding(
//                       padding: const EdgeInsets.all(12),
//                       child: GridView.count(
//                         crossAxisCount: 2,
//                         crossAxisSpacing: 10,
//                         mainAxisSpacing: 10,
//                         physics: NeverScrollableScrollPhysics(),
//                         children: pageGames
//                             .map((game) => GameButton(
//                                   text: game,
//                                   colors: [Colors.deepPurpleAccent, Colors.indigo],
//                                 ))
//                             .toList(),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),

//             const SizedBox(height: 25),
//             TitleSection(title: "📝 List of Tasks"),
//             const SizedBox(height: 10),

//             GridView.count(
//               shrinkWrap: true,
//               crossAxisCount: 2,
//               crossAxisSpacing: 15,
//               mainAxisSpacing: 15,
//               childAspectRatio: 3,
//               physics: NeverScrollableScrollPhysics(),
//               children: tasks
//                   .map((task) => GameButton(
//                         text: task,
//                         colors: [Colors.greenAccent.shade700, Colors.teal],
//                       ))
//                   .toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class TitleSection extends StatelessWidget {
//   final String title;

//   const TitleSection({required this.title});

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       title,
//       style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.deepPurple),
//     );
//   }
// }

// class GameButton extends StatelessWidget {
//   final String text;
//   final List<Color> colors;

//   const GameButton({required this.text, required this.colors});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
     
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: colors),
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black26,
//             blurRadius: 6,
//             offset: Offset(2, 3),
//           )
//         ],
//       ),
//       child: Center(
//         child: Text(
//           text,
//           textAlign: TextAlign.center,
//           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//       ),
//     );
//   }
// }