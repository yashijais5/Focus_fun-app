import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:focus_fun_app/app_controller/camera&audio/homescreen.dart';

//import 'package:focus_fun_app/main.dart';

//import 'package:focus_fun_app/Gamescreens/memorizeGame/components/views/home_screen.dart';
//import 'package:focus_fun_app/Tasks/QuickCount/screens/home_screen.dart';


import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../Routes/loader.dart';
import '../../Routes/route.dart';
import '../apps_screentimer_track/screen.dart';
import '../location_share/homescreen.dart';
import '../parent_control.dart';


class ParentControlPage extends StatefulWidget {
  const ParentControlPage({super.key});

  @override
  State<ParentControlPage> createState() => _ParentControlPageState();
}

class _ParentControlPageState extends State<ParentControlPage> {
  final auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    final user = auth.currentUser;
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      body: SafeArea(
        child: Stack(
          children: [
            // Background Decorations
           Positioned(
            top: 20,
            right: 20,
            child: GestureDetector(
              onTap: () async {
                if (user != null) {
                  // 🔓 Logout
                  await auth.signOut();
                  setState(() {});
                } else {

                  showLoaderAndNavigateByRoute1(context, AppRoutes.login);
      //          
                }
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: user != null
                        ? [Colors.redAccent, Colors.orange]
                        : [Colors.greenAccent, Colors.blue],
                  ),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(2, 4),
                    ),
                  ],
                ),
                child: Text(
                  user != null ? "Logout" : "Login",
                  style: GoogleFonts.fredoka(
                    fontSize: 18,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ),
            
            Positioned(
              top: -50,
              left: -50,
              child: CircleAvatar(
                radius: 100,
                backgroundColor: Colors.pink.shade200.withOpacity(0.4),
              ),
            ),
            Positioned(
              bottom: -60,
              right: -40,
              child: CircleAvatar(
                radius: 120,
                backgroundColor: Colors.yellow.shade300.withOpacity(0.4),
              ),
            ),

            // Main Content
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "👨‍👩‍👧 Parent Control",
                      style: GoogleFonts.fredoka(
                        textStyle: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade900,
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Child Share Screen Button
                    ElevatedButton.icon(
                      style: _buttonStyle(Colors.pinkAccent),
                      icon: const FaIcon(FontAwesomeIcons.child, size: 28),
                      label: _buttonText("Location Tracker"),
                      onPressed: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) =>HomeScreen()));
                      },
                    ),

                    const SizedBox(height: 25),

                    // Parent View Screen Button
                    ElevatedButton.icon(
                      style: _buttonStyle(Colors.greenAccent.shade400),
                      icon: const FaIcon(FontAwesomeIcons.eye, size: 28),
                      label: _buttonText("Camera Monitor"),
                      onPressed: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => HomeScreenes()));
                      },
                    ),

                    const SizedBox(height: 25),

                    // Parent View Screen Button
                    // ElevatedButton.icon(
                    //   style: _buttonStyle(Colors.greenAccent.shade400),
                    //   icon: const FaIcon(FontAwesomeIcons.eye, size: 28),
                    //   label: _buttonText("screen Monitor"),
                    //   onPressed: () {
                    //     Navigator.push(context,
                    //         MaterialPageRoute(builder: (context) => HomeScreenesss()));
                    //   },
                    // ),

                    // const SizedBox(height: 25),

                    // See Screen Time Button
                    ElevatedButton.icon(
                      style: _buttonStyle(Colors.orangeAccent),
                      icon: const FaIcon(FontAwesomeIcons.clock, size: 28),
                      label: _buttonText("See Screen Time"),
                      onPressed: () {
                         Navigator.push(context,MaterialPageRoute(builder: (context)=>InstalledAppsList()));
                        // 👉 Navigate to ScreenTimePage
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Screen Time Page Coming Soon ⏳")),
                        );
                      },
                    ),

                    const SizedBox(height: 25),

                    // Apply VPN Button
                    ElevatedButton.icon(
                      style: _buttonStyle(Colors.blueAccent),
                      icon: const FaIcon(FontAwesomeIcons.lock, size: 28),
                      label: _buttonText("Apply VPN"),
                      onPressed: () {
                        // 👉 Navigate to VPN Page
                         Navigator.push(context,MaterialPageRoute(builder: (context)=>VpnAppPage()));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("VPN Settings Coming Soon 🔒")),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Reusable Button Style
  ButtonStyle _buttonStyle(Color bgColor) {
    return ElevatedButton.styleFrom(
      backgroundColor: bgColor,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      elevation: 10,
    );
  }

  // 🔹 Reusable Button Text
  Widget _buttonText(String text) {
    return Text(
      text,
      style: GoogleFonts.fredoka(
        textStyle: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
