import 'dart:async';
import 'dart:convert';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:focus_fun_app/Gamescreens/QuizScreen/views/start_screen.dart';
import 'package:focus_fun_app/Gamescreens/flagGame/flaggameview.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/components/views/level_screen.dart';
//import 'package:focus_fun_app/Gamescreens/memorizeGame/memorize_game.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/match_game.dart';
import 'package:focus_fun_app/Tasks/DragTask/seprate_shape_task.dart';
import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_gameview.dart';
import 'package:focus_fun_app/screens/tracepath.dart';

import '../Gamescreens/QuizScreen/models/level.dart';
import '../Gamescreens/memorizeGame/models/memory_game.dart';

class GameRunner extends StatefulWidget {
  final String gameName;
  final Duration duration;
  final VoidCallback onGameEnd;
  
  const GameRunner({
    required this.gameName,
    required this.duration,
    required this.onGameEnd,
    super.key,
  });

  @override
  State<GameRunner> createState() => _GameRunnerState();
}

class _GameRunnerState extends State<GameRunner> {
  Timer? gameTimer;
  late List<Level> levels = [];
  late List<GameLevel> glevel=[];
  @override
  void initState() {
    super.initState();
    loadLevels();
    loadLevelsFromJson();
    gameTimer = Timer(widget.duration, widget.onGameEnd);
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    super.dispose();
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
    Widget gameWidget;

    switch (widget.gameName) {
      case  'quiz':
       
        gameWidget = StartScreen(levels: levels); break;
      case 'bubble':
        gameWidget = BubbleGameview(); break;
      case 'drag':
        gameWidget = SeparateShapesVisualPage(); break;
      case 'flag':
        gameWidget = Flaggameview(); break;
      case 'memory':
        gameWidget = LevelsScreen(allLevels:glevel ); break;
      case 'connect_puzzle':
        gameWidget = GameWidget(game: MatchGame()); break;
      case 'arrow':
        gameWidget = TracePathPage(); break;
      default:
        gameWidget = Center(child: Text('Unknown game: ${widget.gameName}'));
    }

    return Scaffold(
      body: gameWidget,
    );
  }
}
