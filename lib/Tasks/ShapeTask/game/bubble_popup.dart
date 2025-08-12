//import 'package:flame/game.dart';
import 'package:flutter/material.dart';
//import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:focus_fun_app/Gamescreens/puzzleGame/match_game.dart';
import 'package:focus_fun_app/Tasks/ShapeTask/game/bubble_game.dart';
import 'package:focus_fun_app/screens/homepage.dart';


//import 'package:focus_fun_app/Gamescreens/flagGame/flag.dart';
//import 'package:focus_fun_app/Gamescreens/memorizeGame/memory_game.dart';



class SettingsPopup extends StatefulWidget {
  final BubbleGame game;
  //  final VoidCallback onClose;
  
  const SettingsPopup({super.key, required this.game });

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
            width: 320,
            height: 540,
            decoration: BoxDecoration(
              color: Colors.white, // fallback if image doesn't load
              image: const DecorationImage(
                image: AssetImage('assets/images/memopop_screen.jpg'),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: Colors.deepPurpleAccent, width: 6),
              boxShadow: [
                BoxShadow(
                  color: Colors.deepPurple.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                const SizedBox(height: 18),

                // 🧒 Title
                Image.asset(
                  'assets/images/settings_text1.png',
                  height: 80,
                ),

                const SizedBox(height: 10),

                // 🎵 Section Title
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.pinkAccent.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "Sound & Music",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // 🔊 Toggle Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildToggleTile(Icons.volume_up, "Sound", isSoundOn,
                        (val) => setState(() => isSoundOn = val)),
                    _buildToggleTile(Icons.music_note, "Music", isMusicOn,
                        (val) => setState(() => isMusicOn = val)),
                  ],
                ),

                const SizedBox(height: 24),

                // 🕹 Section Title
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.lightBlueAccent.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "Game Controls",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // 🔘 Buttons
                Row(
                  children: [
                    

                    _buildImageButton(
                      label: 'Resume',
                      icon: Icons.play_arrow,
                      onTap: (){ 
                        widget.game.resumeEngine();
                         widget.game.overlays.remove('SettingsOverlay');},
                    ),
                    const SizedBox(height: 10),
                    _buildImageButton(
                      label: 'Restart',
                      icon: Icons.replay,
                      onTap: () {
                         widget.game.overlays.remove('SettingsOverlay');
                         widget.game.resumeEngine();
                //          widget.game.userConnections.clear();
                // widget.game.lineComponents.clear();
                // widget.game.removeAll(widget.game.children.whereType<LineComponent>());
                // widget.game.remainingTime = widget.game.maxTime;
                // widget.game.isTimerRunning = true;
                widget.game.onLoad();
                         }
                    ),
                    const SizedBox(height: 10),
                  
                  ],
                ),
                  _buildImageButton(
                      label: 'Home',
                      icon: Icons.home,
                      onTap: () {
                        // widget.game.overlays.remove('SettingsOverlay');
                        //  widget.game.resumeEngine();
                       Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Homepage()),
                );
                      },
                    ),
              ],
            ),
          ),

          // ❌ Close Button
          Positioned(
            top: 12,
            right: 12,
            child: GestureDetector(
              onTap: () {
                 
                widget.game.overlays.remove('SettingsOverlay');
                widget.game.resumeEngine();
              },
              child: Image.asset(
                'assets/images/close.png',
                width: 36,
                height: 36,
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

  Widget _buildImageButton({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            'assets/images/button_frame.png',
            height: 70,
            width: 150,
            fit: BoxFit.contain,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: const Color.fromARGB(255, 245, 241, 7), size: 16),
              const SizedBox(width: 2),
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        blurRadius: 2,
                        color: Colors.black,
                        offset: Offset(1, 1),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

