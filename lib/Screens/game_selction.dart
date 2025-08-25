import 'dart:convert';
import 'dart:ui';

import 'package:focus_fun_app/Tasks/DragTask/seprate_shape_task.dart';
import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_gameview.dart';
import 'package:focus_fun_app/screens/tracepath.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Routes/loader.dart';
import '../Routes/route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/Gamescreens/QuizScreen/models/level.dart';
import '/Gamescreens/QuizScreen/views/start_screen.dart';
import '/Gamescreens/flagGame/flaggameview.dart';
import '/Gamescreens/memorizeGame/components/views/level_screen.dart';
import '/Gamescreens/memorizeGame/models/memory_game.dart';
//import 'package:focus_fun_app/Gamescreens/puzzleGame/connect_puzzle_screen.dart';
import 'package:focus_fun_app/screens/dummy_payment.dart';
import 'package:focus_fun_app/screens/program.dart';
//import 'package:focus_fun_app/Gamescreens/puzzleGame/level_data.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';
class GameSelectionPage extends StatefulWidget {
  @override
  _GameSelectionPageState createState() => _GameSelectionPageState();
}

class _GameSelectionPageState extends State<GameSelectionPage> {
  late List<Level> levels = [];
   late List<GameLevel> glevel=[];
  final GlobalKey _chooseGameKey = GlobalKey();
final GlobalKey _chooseTaskKey = GlobalKey();
final GlobalKey _startNowKey = GlobalKey();
final ScrollController _scrollController = ScrollController();
   List<TargetFocus> targets = [];

   @override
void dispose() {
  _scrollController.dispose();
  super.dispose();
}
   @override
  void initState()  {
    super.initState();
      loadLevels();
     
      loadLevelsFromJson();
       WidgetsBinding.instance.addPostFrameCallback((_) {
    _initTargets();
   _checkAndShowTutorial();
  });
     
  }
   

    Future<void> _checkAndShowTutorial() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool seenTutorial = prefs.getBool('seenGameSelectionTutorial') ?? false;

    if (!seenTutorial) {
      _showTutorial();
      await prefs.setBool('seenGameSelectionTutorial', true);
    }
  }


  void _initTargets() {
  targets = [
    TargetFocus(
      identify: "ChooseGame",
      keyTarget: _chooseGameKey,
      shape: ShapeLightFocus.RRect,
      radius: 8,
      contents: [
        TargetContent(
          align: ContentAlign.bottom,
          child: Text(
            "Here you can choose a game. Swipe to see more!",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ],
    ),
    TargetFocus(
      identify: "ChooseTask",
      keyTarget: _chooseTaskKey,
      shape: ShapeLightFocus.RRect,
      contents: [
        TargetContent(
          align: ContentAlign.top,
          child: Text(
            "Pick a task to complete with your game.",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ],
    ),
    TargetFocus(
      identify: "StartNow",
      keyTarget: _startNowKey,
      shape: ShapeLightFocus.RRect,
      contents: [
        TargetContent(
          align: ContentAlign.top,
          child: Text(
            "Once ready, tap Start Now to begin playing!",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ],
    ),
  ];
}

void _showTutorial() {
  TutorialCoachMark(
   
    targets: targets,
    colorShadow: Colors.black,
    textSkip: "SKIP",
    paddingFocus: 10,
    opacityShadow: 0.8,

       onClickTarget: (target) async {
      // 👇 Auto-scroll between tutorial steps
      if (target.identify == "ChooseTask") {
        // make sure task section is visible
        await _scrollToKey(_chooseTaskKey);
      } else if (target.identify == "StartNow") {
        // scroll down to button
        await _scrollToKey(_startNowKey);
      }
    },
    onFinish: () {
      print("Tutorial finished");
    },
    onSkip: () {
      print("Tutorial skipped");
      return true;
    },
  ).show(context: context);
}
Future<void> _scrollToKey(GlobalKey key) async {
  final context = key.currentContext;
  if (context != null) {
    final box = context.findRenderObject() as RenderBox;
    final position = box.localToGlobal(Offset.zero, ancestor: null).dy;

    await _scrollController.animateTo(
      position + _scrollController.offset - 100, // offset so it’s not hidden under AppBar
      duration: Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }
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

    
  } else if (lowerName.contains('swipe task')) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => BubbleGameview()),
    );
  }
  else if (lowerName.contains('drag task')) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SeparateShapesVisualPage()),
    );
  }
  
   else if (lowerName.contains('arrow task')) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TracePathPage()),
    );
  }
  else {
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
      'name': '/quiz_start',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/af36fb22cb791170fd60a457390222ec.png',
    },
    {
      'name': 'Quiz - English',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
    {
      'name': 'Quiz - Math',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/af36fb22cb791170fd60a457390222ec.png',
    },
    {
      'name': 'Find Picture',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
    {
      'name': '/memory_start',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
    {
      'name': '/flag_start',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
    {
      'name': '/connect_puzzel',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/af36fb22cb791170fd60a457390222ec.png',
    },
    {
      'name': 'Number Hunt',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
  ];
   List<String> unlockedGames = ['Quiz - English','Find Picture','Number Hunt'];
  final List<Map<String, String>> tasks = [
    {
      'name': '/swipe_task',
      'image': 'https://img.poki-cdn.com/cdn-cgi/image/width=250,height=250,fit=cover,g=0.5x0.5,f=auto/e8d6159a3bab1c239f29c62f4e025c4a.png',
    },
    {
      'name': 'Screen Task',
      'image': 'https://res.cloudinary.com/dphtfwnx4/image/upload/v1753447800/screen_task_xeq7r8.png',
    },
    {
      'name': '/drag_task',
      'image': 'https://res.cloudinary.com/dphtfwnx4/image/upload/v1753447799/match_task_sgzkvu.png',
    },
    {
      'name': 'Arrow Task',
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
  void handleSelection(String type, String name,BuildContext context) {
  final totalSelected = selectedGames.length + (selectedTask != null ? 1 : 0);

  if (totalSelected >= 6) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Limit Reached"),
        content: Text("You can only select up to 6 items. Redirecting to payment."),
        actions: [
          TextButton(
            child: Text("OK"),
            onPressed: () {
             Navigator.pop(context );
             //Navigator.push(context, MaterialPageRoute(builder: (context)=>DummyPaymentPage(gameName: name)));
             
            },
          ),
        ],
      ),
    );
    return;
  }

  if (type == 'game') {
    if (!selectedGames.contains(name)) {
      setState(() => selectedGames.add(name));
    }
  } else if (type == 'task') {
    if (selectedTask != name) {
      setState(() => selectedTask = name);
    }
  }
}

  @override
  Widget build(BuildContext context) {
    final gamePages = _chunkList(games, 4);
    //final taskPages = _chunkList(tasks, 4);
   
    return Scaffold(
      backgroundColor: Colors.lightBlue.shade50,
     
      body: SafeArea(
        child: Stack(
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
                controller: _scrollController, 
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
              "🎯 Selected Game & Task",
              style:  GoogleFonts.bangers(
        fontSize: 28,
        color: Colors.white,
            ),
           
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
            
              return   [
                GameButton(
            text: game,
            image: imageUrl.toString(),
            colors: [Colors.greenAccent, Colors.teal],
            onTap:(){},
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
            onTap:(){},
                );
              }(),
            ],
            
            ],
                            ),
                    ),
                    const SizedBox(height: 30),
                    Text("🕹️ Choose Game", 
                     
                    style:  GoogleFonts.bangers(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
            )),
            SizedBox(
          height: MediaQuery.of(context).size.height * 0.42, // Responsive height
          child: PageView.builder(
       
            itemCount: gamePages.length,
            controller: PageController(viewportFraction: 0.95),
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
        final pageGames = gamePages[index];
        
        return Padding(
          padding: const EdgeInsets.all(6.0),
          child: Container(
          
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF00C9FF), Color(0xFF92FE9D)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(2, 4),
                ),
              ],
            ),
            child: Card(
               key: index == 0 ? _chooseGameKey : null,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final screenWidth = MediaQuery.of(context).size.width;
        
                    // Adapt aspect ratio based on screen width
                    double aspectRatio;
                    if (screenWidth <= 375) {
                      aspectRatio = 1.4;
                    } else if (screenWidth <= 430) {
                      aspectRatio = 1.9;
                    } else {
                      aspectRatio = 2.1;
                    }
        
                    return GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: aspectRatio,
                      physics: const NeverScrollableScrollPhysics(),
                      children: pageGames.map((game) {
                        final isUnlocked = unlockedGames.contains(game['name']);
                        return buildGameCard(game, isUnlocked, context);
                      }).toList(),
                    );
                  },
                ),
              ),
            ),
          ),
        );
            },
          ),
        ),
        
        
                    const SizedBox(height: 30),
                    Text(" Choose Task",
                     
                     style:  GoogleFonts.bangers(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
            )),
                    const SizedBox(height: 12),
           SizedBox(
          height: 100,
          child: LayoutBuilder(
            builder: (context, constraints) {
        
        
             
           
        
        // Group tasks in sets of 2 for pagination
        final pages = <List<Map<String, String>>>[];
        for (var i = 0; i < tasks.length; i += 2) {
          pages.add(tasks.sublist(i, i + 2 > tasks.length ? tasks.length : i + 2));
        }
        
        return PageView.builder(
          
          itemCount: pages.length,
          controller: PageController(viewportFraction: 0.95),
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final pageTasks = pages[index];
        
            return Container(
              
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFf6d365), Color(0xFFfda085)],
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
                 key: index == 0 ? _chooseTaskKey : null,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 6,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: pageTasks.map((task) {
            final isSelected = selectedTask == task;
        
            return Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: GestureDetector(
            onTap: () =>_selectTask(task['name']!) ,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isSelected
                      ? [Colors.orangeAccent, Colors.deepOrange]
                      : [Color(0xFFb9fbc0), Color(0xFF70d6ff)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.amber.shade200,
                    blurRadius: 3,
                    offset: Offset(2, 3),
                  ),
                ],
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.network(
                      task['image']!,
                      height:40,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: InkWell(
                      onTap: () => navigateToGame(context, task['name']!),
                      child: Text(
                        task['name']!,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: 'Comic Sans MS',
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
            );
          }).toList(),
        )
                ),
              ),
            );
          },
        );
            },
          ),
        ),
        
        
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.only(top: 12, left:12, right:12, bottom:70),
                      child: Center(
                        child: ElevatedButton(
                          key: _startNowKey,
                          onPressed: () {
                            if (selectedGames.isNotEmpty && selectedTask != null) {
                               Navigator.pop(context, {
        'selectedGames': selectedGames,
        'selectedTask': selectedTask,
            });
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
            Align(
              alignment: AlignmentDirectional(0, 1),
              child: SafeArea(
                child: Container(
                  width: double.infinity,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Color(0xFFF1F4F8),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(0),
                      bottomRight: Radius.circular(0),
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(16, 12, 16, 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () {
                            showLoaderAndNavigateByRoute(context, AppRoutes.home);
                          },
                          child: Container(
                            width: 72,
                            height: 50,
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 3),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(0),
                                    child: Image.asset(
                                      'assets/images/home_off.png',
                                      width: 20,
                                      height: 20,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    showLoaderAndNavigateByRoute(
                                      context,
                                      AppRoutes.home,
                                    );
                                  },
                                  child: Text(
                                    'Home',
                                    style: GoogleFonts.poppins(
                                      color: Color(0xFFA9ABAD),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                          InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () {
                            showLoaderAndNavigateByRoute(
                              context,
                              AppRoutes.scratchCard,
                            );
                          },
                          child: Container(
                            width: 72,
                            height: 50,
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                    0,
                                    0,
                                    0,
                                    4,
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(0),
                                    child: Image.asset(
                                      'assets/images/game_on.png',
                                      width: 24,
                                      height: 24,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Text(
                                  'Games',
                                  style: GoogleFonts.poppins(
                                    color:    Color(0xFF4B39EF),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () {
                            showLoaderAndNavigateByRoute(
                              context,
                              AppRoutes.program,
                            );
                          },
                          child: Container(
                            width: 72,
                            height: 50,
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                    0,
                                    0,
                                    0,
                                    4,
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(0),
                                    child: Image.asset(
                                      'assets/images/img10.png',
                                      width: 24,
                                      height: 24,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Text(
                                  'Program',
                                  style: GoogleFonts.poppins(
                                    color: Color(0xFFA9ABAD),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      
                        InkWell(
                          onTap: () {
                            showLoaderAndNavigateByRoute(
                              context,
                              AppRoutes.profile,
                            );
                          },
                          child: Container(
                            width: 72,
                            height: 50,
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                    0,
                                    0,
                                    0,
                                    4,
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(0),
                                    child: Image.asset(
                                      'assets/images/img12.png',
                                      width: 24,
                                      height: 24,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Text(
                                  'Profile',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    color: Color(0xFFA9ABAD),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        
          ],
        ),
      ),
    );
  

  }

  Widget buildGameCard(Map<String, String> game, bool isUnlocked, BuildContext context) {
  final isSelected = selectedGames.contains(game['name']);
  final screenWidth = MediaQuery.of(context).size.width;
  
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
      // After unlocking, also select the game by calling handleSelection
      handleSelection('game', game['name']!, context);
    }
    // No else here: do NOT call handleSelection if unlocking fails
  } else {
    // Game already unlocked, so toggle selection via handleSelection
    handleSelection('game', game['name']!, context);
  }
},
    child: Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isUnlocked
              ? [Colors.purple.shade100, const Color.fromARGB(255, 104, 157, 200)]
              : [Colors.grey.shade400, Colors.grey.shade600],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color.fromARGB(255, 225, 153, 238)),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 64, 140, 255),
            blurRadius: 2,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ✅ Game image
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.network(
                  game['image']!,
                  width: double.infinity,
                  height: screenWidth < 390 ? 40 : 47,
                  fit: BoxFit.cover,
                  color: isUnlocked ? null : Colors.black.withOpacity(0.4),
                  colorBlendMode: isUnlocked ? null : BlendMode.darken,
                ),
              ),

              // ✅ Game name
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Text(
                  game['name']!,
                  textAlign: TextAlign.center,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: TextStyle(
                    fontSize: screenWidth < 360 ? 12 : 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: GoogleFonts.comicNeue().fontFamily,
                    shadows: [const Shadow(blurRadius: 2, color: Colors.black54)],
                  ),
                ),
              ),
            ],
          ),

          // ✅ Lock icon
          if (!isUnlocked)
            const Center(
              child: SizedBox(
                width: 50,
                height: 50,
                child: Image(
                  image: AssetImage('assets/images/lock.png'),
                  fit: BoxFit.contain,
                ),
              ),
            ),

          // ✅ Check icon
          if (isUnlocked && isSelected)
            const Positioned(
              top: 8,
              right: 8,
              child: Icon(Icons.check_circle, color: Colors.white, size: 23),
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
  final VoidCallback onTap;

  const GameButton({
    required this.text,
    required this.colors,
    required this.image,
     required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Responsive sizes
    final double cardWidth = screenWidth < 360 ? screenWidth * 0.38 : screenWidth * 0.42;
    //final double imageHeight = screenWidth < 360 ? 60 : 80;
    final double fontSize = screenWidth < 360 ? 12 : 14;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: cardWidth,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              blurRadius: 4,
              color: Colors.pinkAccent.withOpacity(0.4),
              offset: const Offset(4, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.network(
                image,
                height: 50,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              child: Text(
                text,
                textAlign: TextAlign.center,
                softWrap: true,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                  fontFamily: GoogleFonts.comicNeue().fontFamily,
                  shadows: [const Shadow(blurRadius: 2, color: Colors.white)],
                ),
              ),
            ),
          ],
        ),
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