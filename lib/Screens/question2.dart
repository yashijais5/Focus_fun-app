import 'package:flutter/material.dart';
//import 'package:myapp/screens/homepage.dart';
import 'package:task_1/screens/homepage.dart';
import 'package:shared_preferences/shared_preferences.dart';
class Question2 extends StatefulWidget {
  const Question2({super.key});

  @override
  State<Question2> createState() => _Question2State();
}

class _Question2State extends State<Question2> {
   @override
  void initState() {
    super.initState();
    _handleNavigationAfterDelay();
  }


   Future<void> _handleNavigationAfterDelay() async {
    // Set welcome_seen = true
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('welcome_seen', true);

    // Wait for 3 seconds
    await Future.delayed(const Duration(seconds: 3));

    // Navigate to Homepage
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Homepage()),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5), // Light gray background (like FlutterFlow)
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage( 'assets/images/img16.png')
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top image
              Padding(
                padding: EdgeInsets.only(top: screenHeight * 0.1),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(0),
                  child: Image.asset(
                     'assets/images/img17.png',
                    width: screenWidth * 0.6,
                    height: screenWidth * 0.6,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Bottom Stack
              Padding(
                padding: EdgeInsets.only(bottom: screenHeight * 0.05),
                child: Stack(
                  children: [
                    // Right-side chat bubble
                    Align(
                      alignment: AlignmentDirectional(1, 0),
                      child: Padding(
                        padding: EdgeInsets.only(right: screenWidth * 0.07),
                        child: Container(
                          width: screenWidth * 0.6,
                          height: screenHeight * 0.13,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              fit: BoxFit.fill,
                              image: AssetImage( 'assets/images/img14.png'),
                            ),
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(0, -1),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(8, 14, 8, 0),
                              child: Text(
                                'Creating a personal program for you...',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Poppins',
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Left-side image
                    Align(
                      alignment: AlignmentDirectional(-1, 0),
                      child: Padding(
                        padding: EdgeInsets.only(top: screenHeight * 0.04),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                             'assets/images/img18.png',
                            width: screenWidth * 0.3,
                            height: screenWidth * 0.3,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}