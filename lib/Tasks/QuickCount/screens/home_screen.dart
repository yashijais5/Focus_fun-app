import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/Tasks/QuickCount/utils/hex_color.dart';
import '../models/level_data.dart';
import 'game_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<LevelData> levels = [];

  @override
  void initState() {
    super.initState();
    loadLevels();
  }

  Future<void> loadLevels() async {
    final jsonStr = await rootBundle.loadString('/levels/quick_count.json');
    final jsonMap = json.decode(jsonStr);
    setState(() {
      levels = (jsonMap['levels'] as List).map((e) => LevelData.fromJson(e)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quick Count - Levels')),
      body: ListView.builder(
        itemCount: levels.length,
        itemBuilder: (_, i) {
          final level = levels[i];
          return Card(
            margin: const EdgeInsets.all(12),
            color: level.backgroundColor.toColor(),
            child: ListTile(
              title: Text(
                'Level ${level.level}',
                style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Count ${level.numberCount} numbers in ${level.duration}s'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => GameScreen(levelData: level),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
