import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:focus_fun_app/Gamescreens/memorizeGame/memory_game.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:focus_fun_app/Gamescreens/memoryGame/memory_game.dart';

class SettingsPopup extends StatefulWidget {
  final MemoryGame game;
  const SettingsPopup({super.key, required this.game});

  @override
  State<SettingsPopup> createState() => _SettingsPopupState();
}

class _SettingsPopupState extends State<SettingsPopup> {
  bool isSoundOn = true;
  bool isMusicOn = true;

  // 🔊 Toggle Tile
  Widget _buildToggleTile(
      IconData icon, String label, bool value, Function(bool) onChanged) {
    return Container(
      width: 120,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            offset: const Offset(2, 4),
            blurRadius: 6,
          )
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: value ? Colors.green : Colors.orange),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.fredoka(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          FlutterSwitch(
            value: value,
            onToggle: onChanged,
            activeColor: Colors.green,
            inactiveColor: Colors.redAccent,
            width: 55,
            height: 28,
            toggleSize: 22,
          ),
        ],
      ),
    );
  }

  // 🟢 Control Button
  Widget _buildControlButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80,
        width: 100,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              offset: const Offset(2, 5),
              blurRadius: 8,
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: Colors.white),
            const SizedBox(height: 6),
            Text(
              label,
              style: GoogleFonts.fredoka(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔵 Section Title
  Widget _buildSectionTitle(String title, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 14),
      margin: const EdgeInsets.only(top: 10, bottom: 14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: bgColor.withOpacity(0.5),
            offset: const Offset(0, 3),
            blurRadius: 6,
          )
        ],
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: GoogleFonts.fredoka(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(16),
      child: Center(
        child: Container(
          width: 350,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.yellow[100],
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                offset: const Offset(0, 6),
                blurRadius: 12,
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Top Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "SETTINGS",
                    style: GoogleFonts.fredoka(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      shadows: [
                        const Shadow(
                          blurRadius: 4,
                          color: Colors.black26,
                          offset: Offset(2, 2),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      widget.game.overlays.remove('SettingsOverlay');
                      widget.game.resumeEngine();
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.redAccent,
                      ),
                      padding: const EdgeInsets.all(6),
                      child: const Icon(Icons.close,
                          color: Colors.white, size: 26),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Sound & Music
              _buildSectionTitle("SOUND & MUSIC", Colors.purple),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildToggleTile(Icons.volume_up, "Sound", isSoundOn,
                      (val) => setState(() => isSoundOn = val)),
                  _buildToggleTile(Icons.music_note, "Music", isMusicOn,
                      (val) => setState(() => isMusicOn = val)),
                ],
              ),

              const SizedBox(height: 20),

              // Game Controls
              _buildSectionTitle("GAME CONTROLS", Colors.blue),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildControlButton(
                    label: "RESUME",
                    icon: Icons.play_arrow,
                    color: Colors.green,
                    onTap: () {
                      widget.game.resumeEngine();
                      widget.game.overlays.remove('SettingsOverlay');
                    },
                  ),
                  _buildControlButton(
                    label: "RESTART",
                    icon: Icons.replay,
                    color: Colors.orange,
                    onTap: () {
                      widget.game.overlays.remove('SettingsOverlay');
                      widget.game.resumeEngine();
                      // widget.game.resetGame();
                    },
                  ),
                  _buildControlButton(
                    label: "HOME",
                    icon: Icons.home,
                    color: Colors.red,
                    onTap: () {
                      widget.game.onBackToHome();
                    },
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
