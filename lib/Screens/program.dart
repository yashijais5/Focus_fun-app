import 'dart:convert';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/Tasks/DragTask/seprate_shape_task.dart';
import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_gameview.dart';
import 'package:focus_fun_app/Tasks/TraceTask/trace_game.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:myapp/screens/welcome_screen.dart';
//import 'package:task_1/screens/scratch_card.dart';

import 'package:flutter/services.dart';
import '../Gamescreens/flagGame/flaggameview.dart';
import '../Gamescreens/memorizeGame/models/memory_game.dart';
import '../Gamescreens/memorizeGame/components/views/level_screen.dart';
import '../Gamescreens/QuizScreen/models/level.dart';
import '../Gamescreens/QuizScreen/views/start_screen.dart';
import '../Gamescreens/puzzleGame/game_page.dart';
import '../Routes/loader.dart';
import '../Routes/route.dart';
class Program extends StatefulWidget {
  const Program({super.key});

  @override
  State<Program> createState() => _ProgramState();
}

class _ProgramState extends State<Program> {
 late List<Level> levels = [];
   late List<GameLevel> glevel=[];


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
                color: Colors.white,
                image: DecorationImage(
                  fit: BoxFit.fill,
                  image: AssetImage(
                     'assets/images/img4.png',
                  ),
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
                                'Personal program',
                                style: GoogleFonts.getFont(
                                  'Poppins', // or any other Google Font you prefer
                                  fontSize: 32,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black, // Hex color #ffd4af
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
                                'Customized plan to achieve individual goals!',
                                style: GoogleFonts.getFont(
                                  'Poppins', // or any other Google Font you prefer
                                  fontSize: 16,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black, // Hex color #ffd4af
                                ),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      openQuizGame1(context);
                                    },
                                    child: Container(
                                      width:
                                          MediaQuery.sizeOf(context).width * 0.91,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFEAB7F6),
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
                                      alignment: AlignmentDirectional(0, 0),
                                      child: Padding(
                                        padding: EdgeInsets.all(12),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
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
                                                          6,
                                                        ),
                                                    child: Text(
                                                      'Quiz Game',
                                                      style: GoogleFonts.getFont(
                                                        'Poppins', 
                                                        fontSize: 16,
                                                        letterSpacing: 0.0,
                                                        fontWeight: FontWeight.w600,
                                                        color: Color.fromARGB(255, 66, 55, 45), // Hex color #ffd4af
                                                      ),
                                                    ),
                                                  ),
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
                                                        style: GoogleFonts.getFont(
                                                          'Poppins', // or any other Google Font you prefer
                                                          fontSize: 14,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.white, // Hex color #ffd4af
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            ClipRRect(
                                              borderRadius: BorderRadius.circular(
                                                0,
                                              ),
                                              child: Image.asset(
                                                'assets/images/quiz_thumbnail.png',
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: GestureDetector(
                                    onTap: (){openMemorizeGame1(context);},
                                    child: Container(
                                      width:
                                          MediaQuery.sizeOf(context).width * 0.91,
                                      height: 80,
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
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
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
                                                          6,
                                                        ),
                                                    child: AutoSizeText(
                                                      'Memorize Game',
                                                      minFontSize: 14,
                                                      style: GoogleFonts.getFont(
                                                        'Poppins', // or any other Google Font you prefer
                                                        fontSize: 16,
                                                        letterSpacing: 0.0,
                                                        fontWeight: FontWeight.w600,
                                                        color: Color.fromARGB(255, 65, 53, 42), // Hex color #ffd4af
                                                      ),
                                                    ),
                                                  ),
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
                                                        style: GoogleFonts.getFont(
                                                          'Roboto', // Or any Google Font you prefer
                                                          fontSize:
                                                              14, // Adjust size as needed
                                                          color: Colors.white,
                                                          // Example: #ffc0cf text color
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            ClipRRect(
                                              borderRadius: BorderRadius.circular(
                                                0,
                                              ),
                                              child: Image.asset(
                                                'assets/images/memory_thumbnail.png',
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>GamePage() ));
                                    },
                                    child: Container(
                                      width:
                                          MediaQuery.sizeOf(context).width * 0.91,
                                      height: 80,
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
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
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
                                                          6,
                                                        ),
                                                    child: AutoSizeText(
                                                      'Connect Puzzel',
                                                      minFontSize: 14,
                                                      style: GoogleFonts.getFont(
                                                        'Poppins', // or any other Google Font you prefer
                                                        fontSize: 16,
                                                        letterSpacing: 0.0,
                                                        fontWeight: FontWeight.w600,
                                                        color: Color.fromARGB(255, 61, 51, 43), // Hex color #ffd4af
                                                      ),
                                                    ),
                                                  ),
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
                                                        style: GoogleFonts.getFont(
                                                          'Roboto', // Or any Google Font you prefer
                                                          fontSize:
                                                              14, // Adjust size as needed
                                                          color: Color.fromARGB(255, 248, 246, 246), // Example: #ffc0cf text color
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            ClipRRect(
                                              borderRadius: BorderRadius.circular(
                                                0,
                                              ),
                                              child: Image.asset(
                                                'assets/images/match_task.png',
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>BubbleGameview() ));
                                    },
                                    child: Container(
                                      width:
                                          MediaQuery.sizeOf(context).width * 0.91,
                                      height: 80,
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
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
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
                                                          6,
                                                        ),
                                                    child: AutoSizeText(
                                                      'Bubble Game',
                                                      minFontSize: 14,
                                                      style: GoogleFonts.getFont(
                                                        'Poppins', // or any other Google Font you prefer
                                                        fontSize: 16,
                                                        letterSpacing: 0.0,
                                                        fontWeight: FontWeight.w600,
                                                        color: Color.fromARGB(255, 53, 47, 41), // Hex color #ffd4af
                                                      ),
                                                    ),
                                                  ),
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
                                                        style: GoogleFonts.getFont(
                                                          'Roboto', // Or any Google Font you prefer
                                                          fontSize:
                                                              14, // Adjust size as needed
                                                          color: Colors.white, // Example: #ffc0cf text color
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            ClipRRect(
                                              borderRadius: BorderRadius.circular(
                                                0,
                                              ),
                                              child: Image.asset(
                                                 'assets/images/bubble_thumbnail.png',
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Builder(
                                    builder: (context) {
                                      return GestureDetector(
                                        onTap: () {
                                          Navigator.push(context, MaterialPageRoute(builder: (context)=> Flaggameview()));
                                        },
                                        child: Container(
                                          width:
                                              MediaQuery.sizeOf(context).width * 0.91,
                                          height: 80,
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
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Expanded(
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
                                                              6,
                                                            ),
                                                        child: AutoSizeText(
                                                          'Flag Game',
                                                          minFontSize: 14,
                                                          style: GoogleFonts.getFont(
                                                            'Poppins', // Replace with your preferred font
                                                            fontSize: 16,
                                                            letterSpacing: 0.0,
                                                            fontWeight: FontWeight.w600,
                                                            color: Color.fromARGB(255, 61, 49, 39), // Optional: apply your custom color
                                                          ),
                                                        ),
                                                      ),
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
                                                            style: GoogleFonts.getFont(
                                                              'Roboto', // Or any Google Font you prefer
                                                              fontSize:
                                                                  14, // Adjust size as needed
                                                              color: Colors.white,
                                                               // Example: #ffc0cf text color
                                                              letterSpacing: 0.0,
                                                              fontWeight:
                                                                  FontWeight.w600,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                ClipRRect(
                                                  borderRadius: BorderRadius.circular(
                                                    0,
                                                  ),
                                                  child: Image.asset(
                                                     'assets/images/flaggame_thumbnail.png',
                                                    width: 48,
                                                    height: 48,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  ),
                                ),
                                Padding(
                                  
                                  padding: const EdgeInsets.all(8.0),
                                  child: InkWell(
                                    onTap: () {
                                     Navigator.push(context, MaterialPageRoute(builder: (context)=>KidsGameCategoryPage() ));
                                    },
                                    child: Container(
                                      width:
                                          MediaQuery.sizeOf(context).width * 0.91,
                                      height: 80,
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
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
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
                                                          6,
                                                        ),
                                                    child: AutoSizeText(
                                                      'Trace Games',
                                                      minFontSize: 14,
                                                      style: GoogleFonts.inter(
                                                        fontSize: 16,
                                                        fontWeight: FontWeight.w600,
                                                        letterSpacing: 0.0,
                                                        color:
                                                            Colors
                                                                .black, // Set your color
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 75,
                                                    height: 25,
                                                    decoration: BoxDecoration(
                                                      color: Color(0xFFCA5C77), // Replace with your desired color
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
                                                        style: GoogleFonts.inter(
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color:
                                                              Colors
                                                                  .white, // Replace with your desired color
                                                          letterSpacing: 0.0,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            ClipRRect(
                                              borderRadius: BorderRadius.circular(
                                                0,
                                              ),
                                              child: Image.asset(
                                                 'assets/images/trace_thumbnail.png',
                                                width: 48,
                                                height: 48,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>SeparateShapesVisualPage()));
                                    },
                                    child: Container(
                                      width:
                                          MediaQuery.sizeOf(context).width * 0.91,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFFFC0FD),
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius: 0,
                                            color: Color(0xFFC745C3),
                                            offset: Offset(4, 4),
                                            spreadRadius: 0,
                                          ),
                                        ],
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(12),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Column(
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
                                                              6,
                                                            ),
                                                        child: AutoSizeText(
                                                          'Drag Task',
                                                          minFontSize: 14,
                                                          style: GoogleFonts.inter(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            letterSpacing: 0.0,
                                                            color:
                                                                Colors
                                                                    .black, // adjust as needed
                                                          ),
                                                        ),
                                                      ),
                                                      Container(
                                                        width: 75,
                                                        height: 25,
                                                        decoration: BoxDecoration(
                                                          color: Color(0xFFC745C3),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                18,
                                                              ),
                                                        ),
                                                        child: Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                0,
                                                                0,
                                                              ),
                                                          child: Text(
                                                            '12 / 100',
                                                            style:
                                                                GoogleFonts.inter(
                                                                  fontSize: 14,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  color:
                                                                      Colors.white,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),  
                                                ],
                                              ),
                                            ),
                                             ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(0),
                                                    child: Image.asset(
                                                       'assets/images/drag_task.png',
                                                      width: 48,
                                                      height: 48,
                                                      fit: BoxFit.cover,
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
                      InkWell(
                        onTap: (){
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
                                padding: const EdgeInsets.only(bottom: 4),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(0),
                                  child: Image.asset(
                                     'assets/images/home_off.png',
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Text(
                                'Home',
                                style: GoogleFonts.poppins(
                                  color: Color(0xFFA9ABAD), // Replace with your actual color
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ), // Animation applied here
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
                                'Games',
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
                                    'assets/images/program_on.png',
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Text(
                                'Program',
                                style: GoogleFonts.poppins(
                                  color: Color(0xFF4B39EF),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14, // Add or adjust size as needed
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      InkWell(
                        onTap: () {
                          showLoaderAndNavigateByRoute(context, AppRoutes.profile);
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
                                  fontFamily:
                                      'Poppins', // or use your desired font
                                  color: Color(0xFFA9ABAD),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontSize:
                                      14, // optional: add if you want consistent sizing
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
