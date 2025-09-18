import 'package:flutter/material.dart';

import 'package:focus_fun_app/app_controller/camera&audio/homescreen.dart';
//import 'package:focus_fun_app/app_controller/location_share/homescreen.dart';
import 'package:focus_fun_app/app_controller/screen_controller/homescreen1.dart';
import 'package:shared_preferences/shared_preferences.dart';

//import 'camera&audio/controller.dart';
class HomeScreen2 extends StatefulWidget {
  const HomeScreen2({super.key});

  @override
  State<HomeScreen2> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen2> {
  String _childCode = "Loading...";
  

  


  @override
  void initState() {
    super.initState();
    _loadChildCode();
  }

  Future<void> _loadChildCode() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString('childCode') ?? "UNKNOWN";
    setState(() {
      _childCode = code;
    });
  }
     



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Child Home"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text(
              "Your Code:",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SelectableText(
              _childCode,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 30),

            // Camera Stream Button
            ElevatedButton.icon(
              icon: const Icon(Icons.videocam),
              label: const Text("Camera Stream"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreenes()),
                );
              },
            ),
            const SizedBox(height: 16),

            // Location Sharing Button
            ElevatedButton.icon(
              icon: const Icon(Icons.location_on),
              label: const Text("Location Sharing"),
              onPressed: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (_) => const HomeScreensss()),
                // );
              },
            ),
            const SizedBox(height: 16),

            // Screen Sharing Button
            ElevatedButton.icon(
              icon: const Icon(Icons.screen_share),
              label: const Text("Screen Sharing"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen1()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}