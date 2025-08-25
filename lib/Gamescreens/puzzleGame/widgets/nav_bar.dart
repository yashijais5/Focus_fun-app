import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
//import 'package:focus_fun_app/Gamescreens/puzzleGame/popup_screen.dart';
import 'package:focus_fun_app/screens/homepage.dart';
import 'package:google_fonts/google_fonts.dart';

import '../match_game.dart';



// ✅ Your NavBar
class NavBar extends StatefulWidget {
  final MatchGame game;

  const NavBar({super.key, required this.game});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: widget.game.size.y * 0.02,
          horizontal: widget.game.size.x * 0.02,
        ),
        color: const Color.fromARGB(255, 82, 106, 125).withOpacity(0.8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                widget.game.overlays.remove('navBar');
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Homepage()),
                );
              },
            ),
            Text(
              'Level ${widget.game.currentLevelIndex + 1}',
              style: TextStyle(
                color: Colors.white,
                fontSize: widget.game.size.y * 0.03,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.settings, color: Colors.white),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => SettingsPopup(game: widget.game),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// ✅ Settings Popup (independent stateful widget)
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
          Container(
            width: 340,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFEB3B), Color(0xFF81D4FA)],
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
                Text(
                  "⚙ Settings",
                  style: GoogleFonts.fredoka(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                  ),
                ),
                const SizedBox(height: 20),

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
                        Navigator.pop(context);
                      },
                    ),
                    _buildActionButton(
                      label: "Restart",
                      icon: Icons.replay_circle_filled,
                      color: Colors.orange,
                      onTap: () {
                        Navigator.pop(context);
                        widget.game.resumeEngine();
                        widget.game.onLoad();
                      },
                    ),
                    _buildActionButton(
                      label: "Home",
                      icon: Icons.home_rounded,
                      color: Colors.red,
                      onTap: () {
                        Navigator.pop(context);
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
                Navigator.pop(context);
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

  Widget _buildToggleTile(
      IconData icon, String label, bool value, Function(bool) onChanged) {
    return Column(
      children: [
        Icon(icon, color: Colors.orange, size: 30),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        FlutterSwitch(
          value: value,
          onToggle: onChanged,
          activeColor: Colors.green,
          inactiveColor: Colors.grey,
          width: 50,
          height: 28,
          toggleSize: 20,
        ),
      ],
    );
  }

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

