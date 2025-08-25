//import 'package:flame/game.dart';
import 'package:flutter/material.dart';
//import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/match_game.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../screens/homepage.dart';
//import 'package:focus_fun_app/Gamescreens/flagGame/flag.dart';
//import 'package:focus_fun_app/Gamescreens/memorizeGame/memory_game.dart';



class SettingsPopup extends StatefulWidget {
  final MatchGame game;

  const SettingsPopup({super.key, required this.game});

  @override
  State<SettingsPopup> createState() => _SettingsPopupState();
}

class _SettingsPopupState extends State<SettingsPopup> {
  bool isSoundOn = true;
  bool isMusicOn = true;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Stack(
        children: [
          // 🟡 Main Container
          Container(
            width: 340,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFEB3B), Color(0xFF81D4FA)], // Yellow → Blue
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Colors.orange, width: 5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  spreadRadius: 4,
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🎉 Title
                Text(
                  "⚙ Settings",
                  style: GoogleFonts.fredoka(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                  ),
                ),
                const SizedBox(height: 20),

                // 🎵 Sound Section
                _buildSectionTitle("Sound & Music", Colors.pink, Icons.music_note),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildToggleTile(Icons.volume_up, "Sound", isSoundOn,
                        (val) => setState(() => isSoundOn = val)),
                    _buildToggleTile(Icons.music_note, "Music", isMusicOn,
                        (val) => setState(() => isMusicOn = val)),
                  ],
                ),

                const SizedBox(height: 28),

                // 🎮 Controls Section
                _buildSectionTitle("Game Controls", Colors.blue, Icons.videogame_asset),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 14,
                  runSpacing: 14,
                  alignment: WrapAlignment.center,
                  children: [
                    _buildActionButton(
                      label: "Resume",
                      icon: Icons.play_arrow_rounded,
                      color: Colors.green,
                      onTap: () {
                        widget.game.resumeEngine();
                        widget.game.overlays.remove('SettingsOverlay');
                      },
                    ),
                    _buildActionButton(
                      label: "Restart",
                      icon: Icons.replay_circle_filled,
                      color: Colors.orange,
                      onTap: () {
                        widget.game.overlays.remove('SettingsOverlay');
                        widget.game.resumeEngine();
                        widget.game.userConnections.clear();
                        widget.game.lineComponents.clear();
                        widget.game.remainingTime = widget.game.maxTime;
                        widget.game.isTimerRunning = true;
                        widget.game.onLoad();
                      },
                    ),
                    _buildActionButton(
                      label: "Home",
                      icon: Icons.home_rounded,
                      color: Colors.red,
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const Homepage()),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),

          // ❌ Close Button
          Positioned(
            top: 10,
            right: 10,
            child: GestureDetector(
              onTap: () {
                widget.game.overlays.remove('SettingsOverlay');
                widget.game.resumeEngine();
              },
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.redAccent,
                child: const Icon(Icons.close, color: Colors.white, size: 22),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🟣 Section Title (Colorful with Icon)
  Widget _buildSectionTitle(String title, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      width: double.infinity,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 6),
          Text(
            title,
            style: GoogleFonts.fredoka(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // 🔊 Sound / Music Toggle
  Widget _buildToggleTile(
      IconData icon, String label, bool value, Function(bool) onChanged) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.yellow.shade100,
          radius: 26,
          child: Icon(icon, color: Colors.deepOrange, size: 30),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.fredoka(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        FlutterSwitch(
          value: value,
          onToggle: onChanged,
          activeColor: Colors.green,
          inactiveColor: Colors.redAccent,
          width: 55,
          height: 28,
          toggleSize: 20,
        ),
      ],
    );
  }

  // 🎮 Game Buttons
  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withOpacity(0.7), color],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 6,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.fredoka(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

