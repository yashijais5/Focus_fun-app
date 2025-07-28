import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DummyPaymentPage extends StatelessWidget {
  final String gameName;

  const DummyPaymentPage({super.key, required this.gameName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: Text(
          'Unlock Game',
          style: GoogleFonts.fredoka(color: Colors.white),
        ),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Center(
        child: Card(
          elevation: 12,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          margin: const EdgeInsets.all(24),
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lock_open, color: Colors.purple, size: 70),
                const SizedBox(height: 16),
                Text(
                  'Unlock "$gameName"',
                  style: GoogleFonts.fredoka(
                    fontSize: 24,
                    color: Colors.purple,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'Tap the button below to unlock this game for fun!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.grey.shade800,
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 30),
                    backgroundColor: Colors.purpleAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  icon: const Icon(Icons.check_circle, size: 28),
                  label: Text(
                    'Unlock Now',
                    style: GoogleFonts.fredoka(fontSize: 18),
                  ),
                  onPressed: () {
                    // Simulate unlocking
                    Navigator.pop(context, true); // returns `true` to unlock
                  },
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context, false);
                  },
                  child: Text(
                    'Go Back',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
