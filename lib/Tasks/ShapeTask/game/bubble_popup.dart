import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../screens/homepage.dart';
import 'bubble_game.dart';


class SettingsPopup extends StatefulWidget {
  final BubbleGame game;

  const SettingsPopup({super.key, required this.game});

  @override
  State<SettingsPopup> createState() => _SettingsPopupState();
}

class _SettingsPopupState extends State<SettingsPopup>
    with SingleTickerProviderStateMixin {
  bool isSoundOn = true;
  bool isMusicOn = true;

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
      lowerBound: 0.9,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 🟢 Bouncy Button Builder
  Widget _buildBounceButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTapDown: (_) => _controller.reverse(),
      onTapUp: (_) {
        _controller.forward();
        onTap();
      },
      child: ScaleTransition(
        scale: _controller,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color.withOpacity(0.7), color],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.4),
                blurRadius: 8,
                offset: const Offset(2, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(width: 8),
              Text(
                label,
                style: GoogleFonts.fredoka(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🟣 Section Title
  Widget _buildSectionTitle(String title, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 8),
          Text(
            title,
            textAlign: TextAlign.center,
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

  // 🔊 Toggle Tile
  Widget _buildToggleTile(
      IconData icon, String label, bool value, Function(bool) onChanged) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.yellow.shade100,
          radius: 28,
          child: Icon(icon, color: Colors.orange, size: 32),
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
          width: 60,
          height: 32,
          toggleSize: 24,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      backgroundColor: Colors.transparent,
      child: Center(
        child: Container(
          width: size.width * 0.9,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFC1CC), Color(0xFF81D4FA)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.yellowAccent, width: 5),
            boxShadow: [
              BoxShadow(
                color: Colors.purple.withOpacity(0.5),
                spreadRadius: 4,
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🎉 Title Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "⚙ Settings",
                      style: GoogleFonts.bubblegumSans(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        widget.game.overlays.remove('SettingsOverlay');
                        widget.game.resumeEngine();
                      },
                      child: const Icon(Icons.cancel,
                          size: 36, color: Colors.redAccent),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // 🎵 Sound & Music
                _buildSectionTitle("Sound & Music", Colors.purple, Icons.music_note),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildToggleTile(Icons.volume_up, "Sound", isSoundOn,
                        (val) => setState(() => isSoundOn = val)),
                    _buildToggleTile(Icons.music_video, "Music", isMusicOn,
                        (val) => setState(() => isMusicOn = val)),
                  ],
                ),

                const SizedBox(height: 28),

                // 🎮 Game Controls
                _buildSectionTitle("Game Controls", Colors.blue, Icons.videogame_asset),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 18,
                  runSpacing: 16,
                  children: [
                    _buildBounceButton(
                      label: "Resume",
                      icon: Icons.play_circle_fill,
                      color: Colors.green,
                      onTap: () {
                        widget.game.resumeEngine();
                        widget.game.overlays.remove('SettingsOverlay');
                      },
                    ),
                    _buildBounceButton(
                      label: "Restart",
                      icon: Icons.refresh,
                      color: Colors.orange,
                      onTap: () {
                        widget.game.resumeEngine();
                        widget.game.startLevel();
                        widget.game.overlays.remove('SettingsOverlay');
                      },
                    ),
                    _buildBounceButton(
                      label: "Home",
                      icon: Icons.house_rounded,
                      color: Colors.redAccent,
                      onTap: () {
                        widget.game.onback();
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //       builder: (context) => const Homepage()),
                        // );
                      },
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
