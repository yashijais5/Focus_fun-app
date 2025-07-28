import 'dart:convert';

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '/Gamescreens/puzzleGame/test_connect.dart';
//import 'package:focus_fun_app/main.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'package:myapp/screens/program.dart';
// import 'package:myapp/screens/scratch_card.dart';
// import 'package:myapp/screens/timer_screen.dart';
//import 'package:myapp/screens/welcome_screen.dart';
//import 'package:shared_preferences/shared_preferences.dart';
import 'package:auto_size_text/auto_size_text.dart';
//import 'dart:io';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Gamescreens/flagGame/flaggameview.dart';
import '../Gamescreens/memorizeGame/models/memory_game.dart';
import '../Gamescreens/memorizeGame/components/views/level_screen.dart';
//import 'package:task_1/QuizScreen/controllers/quiz_controller.dart';
import '../Gamescreens/QuizScreen/models/level.dart';
import '../Gamescreens/QuizScreen/views/start_screen.dart';
import '../Routes/loader.dart';
import '../Routes/route.dart';
//port 'package:task_1/functions/timer_controller.dart';
//import 'package:task_1/functions/timer_controller.dart';
//import 'package:task_1/screens/program.dart';
//import 'package:task_1/screens/scratch_card.dart';
//import 'package:task_1/screens/welcome_screen.dart';
//import 'package:move_to_background/move_to_background.dart';
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> with WidgetsBindingObserver{
   late List<Level> levels = [];
   late List<GameLevel> glevel=[];
   String? userName;
   int Index = 0;
   
   //late final QuizController controller ;
   int gameIndex = 0; // Start from first game
final platform = const MethodChannel("com.adsservice.focusfun");

List<Future<void> Function(BuildContext)> gameLaunchers = [];
  @override
  void initState()  {
    super.initState();
      loadLevels();
      loadUserName();
      loadLevelsFromJson();
      gameLaunchers = [openQuizGame1, openMemorizeGame1, openFlagGame1];
  }




  Future<void> openQuizGame1(BuildContext context) async {
// your logic here

final String data = await rootBundle.loadString('assets/questions.json');
  final Map<String, dynamic> jsonResult = jsonDecode(data);
  final List<dynamic> levelList = jsonResult['levels'];
  final List<Level> levels = levelList.map((e) => Level.fromJson(e)).toList();

  Navigator.push(context, MaterialPageRoute(builder: (context) => StartScreen(levels: levels)));
}

Future<void> openMemorizeGame1(BuildContext context) async {
// your logic here
 final jsonStr = await rootBundle.loadString('assets/rounds.json');
final Map<String, dynamic> jsonMap = json.decode(jsonStr);
  final List<dynamic> levelList = jsonMap['levels'];

  final List<GameLevel> levels =  levelList.map((e) => GameLevel.fromJson(e)).toList();

  Navigator.push(context, MaterialPageRoute(builder: (context) => LevelsScreen(allLevels: levels)));
}

Future<void> openFlagGame1(BuildContext context) async {
// your logic here
 Navigator.push(context, MaterialPageRoute(builder: (context) =>Flaggameview()));
}



 Future<void> launchNextGame(BuildContext context) async {
   Index=4;
   final granted = await checkAndRequestPermissions(context);
if (!granted) return;
try {
await platform.invokeMethod("saveGameToLaunch", {
"routeName": getRouteName(gameIndex),
});

await platform.invokeMethod("minimizeApp");

await Future.delayed(Duration(seconds: 2)); // Wait before reopening
await platform.invokeMethod("reopenApp");

// Short delay to allow app to fully resume
await Future.delayed(Duration(milliseconds: 800));

// Launch actual game screen
await gameLaunchers[gameIndex](context);

// Update for next cycle if needed
gameIndex = (gameIndex + 1) % gameLaunchers.length;
} catch (e) {
print("Error launching game: $e");
}
}

String getRouteName(int index) {
switch (index) {
case 0: return "/start_screen";
case 1: return "/memory_start";
case 2: return "/flag_start";
default: return "/start_screen";
}
}



 Future<bool> checkAndRequestPermissions(BuildContext context) async {
const platform = MethodChannel("com.adsservice.focusfun");
 
try {
final bool granted = await platform.invokeMethod("checkAndRequestPermissions");
if (!granted) {
await showDialog(
context: context,
barrierDismissible: false,
builder: (_) => AlertDialog(
title: Text("Permissions Required"),
content: Text("This app requires 'Appear on top' and 'Alarm' permissions."),
actions: [
TextButton(
onPressed: () async{
 
Navigator.of(context).pop();

 if (Index==1){
final String data = await rootBundle.loadString('assets/questions.json');
  final Map<String, dynamic> jsonResult = jsonDecode(data);
  final List<dynamic> levelList = jsonResult['levels'];
  final List<Level> levels = levelList.map((e) => Level.fromJson(e)).toList();

  Navigator.push(context, MaterialPageRoute(builder: (context) => StartScreen(levels: levels)));}
else if(Index==2){
  final jsonStr = await rootBundle.loadString('assets/rounds.json');
final Map<String, dynamic> jsonMap = json.decode(jsonStr);
  final List<dynamic> levelList = jsonMap['levels'];

  final List<GameLevel> levels =  levelList.map((e) => GameLevel.fromJson(e)).toList();

  Navigator.push(context, MaterialPageRoute(builder: (context) => LevelsScreen(allLevels: levels)));}
else if(Index==3){
 Navigator.push(context, MaterialPageRoute(builder: (context) =>Flaggameview()));
//openFlagGame(context);


}
else if(Index==4){
  launchNextGame(context);
}
},
child: Text("Retry"),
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

  void openQuizGame(BuildContext context) async {

   Index=1;
    final granted = await checkAndRequestPermissions(context);
if (!granted) return;
else{
  const platform = MethodChannel("com.adsservice.focusfun");
  
  try {
    await platform.invokeMethod("saveGameToLaunch", {"routeName": "/start_screen"});
  } catch (e) {
    print("Failed to save route: $e");
  }

  await platform.invokeMethod("minimizeApp");
  await Future.delayed(Duration(seconds: 2)); // optional delay
  await platform.invokeMethod("reopenApp");

  final String data = await rootBundle.loadString('assets/questions.json');
  final Map<String, dynamic> jsonResult = jsonDecode(data);
  final List<dynamic> levelList = jsonResult['levels'];
  final List<Level> levels = levelList.map((e) => Level.fromJson(e)).toList();

  Navigator.push(context, MaterialPageRoute(builder: (context) => StartScreen(levels: levels)));
  
  }
}
 void openMemorizeGame(BuildContext context) async {
    Index=2;
  final granted = await checkAndRequestPermissions(context);
if (!granted) return;
     else{
  const platform = MethodChannel("com.adsservice.focusfun");
  
  try {
    await platform.invokeMethod("saveGameToLaunch", {"routeName": "/memory_start"});
  } catch (e) {
    print("Failed to save route: $e");
  }

  await platform.invokeMethod("minimizeApp");
  await Future.delayed(Duration(seconds: 2)); // optional delay
  await platform.invokeMethod("reopenApp");

  final jsonStr = await rootBundle.loadString('assets/rounds.json');

  final Map<String, dynamic> jsonMap = json.decode(jsonStr);
  final List<dynamic> levelList = jsonMap['levels'];

  final List<GameLevel> levels =  levelList.map((e) => GameLevel.fromJson(e)).toList();

  Navigator.push(context, MaterialPageRoute(builder: (context) => LevelsScreen(allLevels: levels)));
 }

}


 void openFlagGame(BuildContext context) async {
Index=3;
  final granted = await checkAndRequestPermissions(context);
if (!granted) return;
else{
  const platform = MethodChannel("com.adsservice.focusfun");
  
  try {
    await platform.invokeMethod("saveGameToLaunch", {"routeName": "/flag_start"});
  } catch (e) {
    print("Failed to save route: $e");
  }

  await platform.invokeMethod("minimizeApp");
  await Future.delayed(Duration(seconds: 1)); // optional delay
  await platform.invokeMethod("reopenApp");
  

 

  Navigator.push(context, MaterialPageRoute(builder: (context) =>Flaggameview()));
 }

}
  Future<void> loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('user_name') ?? 'Guest';
    });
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


  @override
   Widget build(BuildContext context) {
   
    return Scaffold(
      body: Stack(
        children: [
          Material(
            color: Colors.transparent,
            elevation: 0,
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xFFFAEFDF),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/img4.png'),
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 65),
                child: SafeArea(
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 0),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                0,
                                0,
                                0,
                                4,
                              ),
                              child: Text(
                                'Hello $userName',
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 24,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                0,
                                0,
                                0,
                                20,
                              ),
                              child: Text(
                                "Let's improve and grow together, step by step!",
                                style: GoogleFonts.poppins(
                                  color: Colors.black,
                                  fontSize: 16,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                0,
                                0,
                                0,
                                24,
                              ),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () {
                                  showLoaderAndNavigateByRoute(context, AppRoutes.quizScreen);
                                },
                                child: Container(
                                  width: double.infinity,
                                  height: 168,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    image: DecorationImage(
                                      fit: BoxFit.fill,
                                      alignment: AlignmentDirectional(0, 0),
                                      image: AssetImage(
                                        'assets/images/img5.png',
                                      ),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      13,
                                      0,
                                      0,
                                      0,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                5,
                                                0,
                                                0,
                                                18,
                                              ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0,
                                                      0,
                                                      0,
                                                      4,
                                                    ),
                                                child: Text(
                                                  '10-Day streak',
                                                  style: GoogleFonts.poppins(
                                                    color: Color(0xFFFFFFFF),
                                                    fontSize: 16,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                'Daily task',
                                                style: GoogleFonts.poppins(
                                                  color: Color(0xFFFFFFFF),
                                                  fontSize: 24,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                          launchNextGame(context); 
                                          },
                                          child: Container(
                                            width: 149,
                                            height: 41,
                                            decoration: BoxDecoration(
                                              color: Colors.yellow,
                                              boxShadow: [
                                                BoxShadow(
                                                  blurRadius: 0,
                                                  color: Color(0xFF77630D),
                                                  offset: Offset(2, 2),
                                                  spreadRadius: 0,
                                                ),
                                              ],
                                              borderRadius:
                                                  BorderRadius.circular(22),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding:
                                                      EdgeInsetsDirectional.fromSTEB(
                                                        0,
                                                        0,
                                                        6,
                                                        0,
                                                      ),
                                                  child: Icon(
                                                    Icons.play_arrow,
                                                    color: Colors.black,
                                                    size: 18,
                                                  ),
                                                ),
                                                Text(
                                                  'Start',
                                                  style: GoogleFonts.poppins(
                                                    color: Color(0xFF000000),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ],
                                            ),
                                                                                 ) ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            MasonryGridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverSimpleGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                  ),
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              itemCount: 6,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                return [
                                  () => Container(
                                    width: 100,
                                    height: 150,
                                    decoration: BoxDecoration(
                                      color: Color.fromARGB(255, 217, 163, 229),
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 0,
                                          color: Color(0xFFB555CB),
                                          offset: Offset(4, 4),
                                          spreadRadius: 0,
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(12),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0,
                                                  0,
                                                  0,
                                                  8,
                                                ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(0),
                                              child: Image.asset(
                                                'assets/images/img23.png',
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    0,
                                                    0,
                                                    6,
                                                  ),
                                              child: AutoSizeText(
                                                'Quiz Game',
                                                minFontSize: 15,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 0.0,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                width: 75,
                                                height: 25,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFFB555CB),
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                ),
                                                child: Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                        0,
                                                        0,
                                                      ),
                                                  child: Text(
                                                    '12 / 100',
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              ElevatedButton(
                                                onPressed: () =>openQuizGame(context),
                                              // Navigator.push(context, MaterialPageRoute(builder: (context) => StartScreen( levels: levels)));
                                                
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Color(
                                                    0xFFB555CB,
                                                  ),
                                                  foregroundColor: Colors.white,
                                                  minimumSize: Size(75, 25),
                                                  padding: EdgeInsets.zero,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          18,
                                                        ),
                                                  ),
                                                  textStyle:
                                                      GoogleFonts.poppins(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                                child: Text('Play Now'),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  () => Container(
                                    width: 100,
                                    height: 150,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFB7EBF6),
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 0,
                                          color: Color(0xFF64BDCF),
                                          offset: Offset(4, 4),
                                          spreadRadius: 0,
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(12),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0,
                                                  0,
                                                  0,
                                                  8,
                                                ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(0),
                                              child: Image.asset(
                                                'assets/images/img7.png',
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    0,
                                                    0,
                                                    6,
                                                  ),
                                              child: AutoSizeText(
                                                'Memorize Image',
                                                minFontSize: 14,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 0.0,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                width: 75,
                                                height: 25,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFF64BDCF),
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                ),
                                                child: Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                        0,
                                                        0,
                                                      ),
                                                  child: Text(
                                                    '12 / 100',
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              ElevatedButton(
                                                onPressed: () =>openMemorizeGame(context),
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Color(
                                                    0xFF64BDCF,
                                                  ),
                                                  foregroundColor: Colors.white,
                                                  minimumSize: Size(75, 25),
                                                  padding: EdgeInsets.zero,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          18,
                                                        ),
                                                  ),
                                                  textStyle:
                                                      GoogleFonts.poppins(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                                child: Text('Play Now'),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  () => Container(
                                    width: 100,
                                    height: 150,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFB7F6CC),
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 0,
                                          color: Color(0xFF58B878),
                                          offset: Offset(4, 4),
                                          spreadRadius: 0,
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(12),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0,
                                                  0,
                                                  0,
                                                  8,
                                                ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(0),
                                              child: Image.asset(
                                                'assets/images/img7.png',
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    0,
                                                    0,
                                                    6,
                                                  ),
                                              child: AutoSizeText(
                                                'Flag Game',
                                                minFontSize: 14,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 0.0,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                width: 75,
                                                height: 25,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFF58B878),
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                ),
                                                child: Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                        0,
                                                        0,
                                                      ),
                                                  child: Text(
                                                    '12 / 100',
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              ElevatedButton(
                                                onPressed: () =>openFlagGame(context),
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Color(
                                                    0xFF58B878,
                                                  ),
                                                  foregroundColor: Colors.white,
                                                  minimumSize: Size(75, 25),
                                                  padding: EdgeInsets.zero,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          18,
                                                        ),
                                                  ),
                                                  textStyle:
                                                      GoogleFonts.poppins(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                                child: Text('Play Now'),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  () => Container(
                                    width: 100,
                                    height: 150,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFF6ED8E),
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 0,
                                          color: Color(0xFFCFC33B),
                                          offset: Offset(4, 4),
                                          spreadRadius: 0,
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(12),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0,
                                                  0,
                                                  0,
                                                  8,
                                                ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(0),
                                              child: Image.asset(
                                                'assets/images/img7.png',
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    0,
                                                    0,
                                                    6,
                                                  ),
                                              child: AutoSizeText(
                                                'Connect Puzzel',
                                                minFontSize: 14,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 0.0,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                width: 75,
                                                height: 25,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFFCFC33B),
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                ),
                                                child: Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                        0,
                                                        0,
                                                      ),
                                                  child: Text(
                                                    '12 / 100',
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              ElevatedButton(
                                                onPressed: () {

                                                  Navigator .push(context, MaterialPageRoute(builder: (context)=> GameWidget(game: MatchGame())));
                                                  // showLoaderAndNavigateByRoute(
                                                  //   context,
                                                  //   AppRoutes.quizScreen,
                                                  // );
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Color(
                                                    0xFFCFC33B,
                                                  ),
                                                  foregroundColor: Colors.white,
                                                  minimumSize: Size(75, 25),
                                                  padding: EdgeInsets.zero,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          18,
                                                        ),
                                                  ),
                                                  textStyle:
                                                      GoogleFonts.poppins(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                                child: Text('Play Now'),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  () => Container(
                                    width: 100,
                                    height: 150,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFFFD4AF),
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 0,
                                          color: Color(0xFFC9874F),
                                          offset: Offset(4, 4),
                                          spreadRadius: 0,
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(12),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0,
                                                  0,
                                                  0,
                                                  8,
                                                ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(0),
                                              child: Image.asset(
                                                'assets/images/img7.png',
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    0,
                                                    0,
                                                    6,
                                                  ),
                                              child: AutoSizeText(
                                                'Shapes and Geometry',
                                                minFontSize: 14,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 0.0,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                width: 75,
                                                height: 25,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFFC9874F),
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                ),
                                                child: Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                        0,
                                                        0,
                                                      ),
                                                  child: Text(
                                                    '12 / 100',
                                                    style: GoogleFonts.poppins(
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              ElevatedButton(
                                                onPressed: () {
                                                  showLoaderAndNavigateByRoute(
                                                    context,
                                                    AppRoutes.quizScreen,
                                                  );
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Color(
                                                    0xFFC9874F,
                                                  ),
                                                  foregroundColor: Colors.white,
                                                  minimumSize: Size(75, 25),
                                                  padding: EdgeInsets.zero,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          18,
                                                        ),
                                                  ),
                                                  textStyle:
                                                      GoogleFonts.poppins(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                                child: Text('Play Now'),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  () => Container(
                                    width: 100,
                                    height: 150,
                                    decoration: BoxDecoration(
                                      color: Color(0xFFFFC0CF),
                                      boxShadow: [
                                        BoxShadow(
                                          blurRadius: 0,
                                          color: Color(0xFFCA5C77),
                                          offset: Offset(4, 4),
                                          spreadRadius: 0,
                                        ),
                                      ],
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(12),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.max,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              bottom: 8,
                                            ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(0),
                                              child: Image.asset(
                                                'assets/images/img7.png',
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                bottom: 6,
                                              ),
                                              child: AutoSizeText(
                                                'Shapes and Geometry',
                                                minFontSize: 14,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  letterSpacing: 0.0,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                width: 75,
                                                height: 25,
                                                decoration: BoxDecoration(
                                                  color: Color(0xFFE0E3E7),
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                ),
                                                child: const Align(
                                                  alignment: Alignment.center,
                                                  child: Text(
                                                    '12 / 100',
                                                    style: TextStyle(
                                                      fontFamily: 'Poppins',
                                                      color: Color(0xFFF1F4F8),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 14,
                                                      letterSpacing: 0.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              ElevatedButton(
                                                onPressed: () {
                                                  showLoaderAndNavigateByRoute(
                                                    context,
                                                    AppRoutes.quizScreen,
                                                  );
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Color(
                                                    0xFFCA5C77,
                                                  ),
                                                  foregroundColor: Colors.white,
                                                  minimumSize: Size(75, 25),
                                                  padding: EdgeInsets.zero,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          18,
                                                        ),
                                                  ),
                                                  textStyle:
                                                      GoogleFonts.poppins(
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                                child: Text('Play Now'),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ][index]();
                              },
                            ),
                            SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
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
                      Container(
                        width: 72,
                        height: 50,
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(0),
                                child: Image.asset(
                                  'assets/images/img9.png',
                                  width: 24,
                                  height: 24,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Text(
                              'Home',
                              style: GoogleFonts.poppins(
                                color: Color(0xFF4B39EF),
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                          ],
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
                                    'assets/images/img11.png',
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Text(
                                'Scratpad',
                                style: GoogleFonts.poppins(
                                  color: Color(0xFFA9ABAD),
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
                            AppRoutes.createProfile,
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
                                  child:Icon(
                                    Icons.person,
                                    color: Color.fromARGB(255, 152, 153, 155),
                                    size: 24,
                                  ),
                                  // child: Image.network(
                                  //   'assets/images/img12.png',
                                  //   width: 24,
                                  //   height: 24,
                                  //   fit: BoxFit.cover,
                                  // ),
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
    );
  }
}
