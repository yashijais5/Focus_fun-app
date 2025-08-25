import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:focus_fun_app/Gamescreens/flagGame/flag.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsPopup extends StatefulWidget {
  final FlagGame game;
  const SettingsPopup({super.key, required this.game});

  @override
  State<SettingsPopup> createState() => _SettingsPopupState();
}

class _SettingsPopupState extends State<SettingsPopup>
    with SingleTickerProviderStateMixin {
  bool isSoundOn = true;
  bool isMusicOn = true;

  // Animation controller for button bounce
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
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

  // Bounce effect builder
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(18),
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
              const SizedBox(width: 6),
              Text(
                label,
                style: GoogleFonts.fredoka(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Center(
        child: Container(
          width: size.width * 0.85,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.deepPurpleAccent, width: 5),
            boxShadow: [
              BoxShadow(
                color: Colors.deepPurple.withOpacity(0.35),
                spreadRadius: 6,
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 🔝 Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "⚙ Settings",
                    style: GoogleFonts.fredoka(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: Colors.deepPurple,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      widget.game.overlays.remove('SettingsOverlay');
                      widget.game.resumeEngine();
                    },
                    child: const Icon(Icons.close,
                        size: 34, color: Colors.redAccent),
                  )
                ],
              ),
              const SizedBox(height: 24),

              // 🎵 Sound Section
              _buildSectionTitle("🎵 Sound & Music", Colors.pinkAccent),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildToggleTile(Icons.volume_up, "Sound", isSoundOn,
                      (val) => setState(() => isSoundOn = val)),
                  _buildToggleTile(Icons.music_note, "Music", isMusicOn,
                      (val) => setState(() => isMusicOn = val)),
                ],
              ),

              const SizedBox(height: 30),

              // 🕹 Game Controls
              _buildSectionTitle("🕹 Game Controls", Colors.lightBlue),
              const SizedBox(height: 20),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 18,
                runSpacing: 16,
                children: [
                  _buildBounceButton(
                      label: "Resume",
                      icon: Icons.play_arrow,
                      color: Colors.green,
                      onTap: () {
                        widget.game.resumeEngine();
                        widget.game.overlays.remove('SettingsOverlay');
                      }),
                  _buildBounceButton(
                      label: "Restart",
                      icon: Icons.replay,
                      color: Colors.orange,
                      onTap: () {
                        widget.game.overlays.remove('SettingsOverlay');
                        widget.game.resumeEngine();
                        widget.game.loadFlag(widget.game.currentFlagIndex);
                      }),
                  _buildBounceButton(
                      label: "Home",
                      icon: Icons.home,
                      color: Colors.red,
                      onTap: () {
                        widget.game.onBack();
                      }),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      width: double.infinity,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: GoogleFonts.fredoka(
          fontSize: 19,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  Widget _buildToggleTile(
      IconData icon, String label, bool value, Function(bool) onChanged) {
    return Column(
      children: [
        Icon(icon, color: Colors.orange, size: 38),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.fredoka(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        AnimatedScale(
          scale: value ? 1.1 : 1.0,
          duration: const Duration(milliseconds: 250),
          child: FlutterSwitch(
            value: value,
            onToggle: onChanged,
            activeColor: Colors.green,
            inactiveColor: Colors.grey.shade400,
            width: 55,
            height: 28,
            toggleSize: 22,
          ),
        ),
      ],
    );
  }
}
