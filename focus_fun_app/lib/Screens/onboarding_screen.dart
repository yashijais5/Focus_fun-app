import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  bool isLastPage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() => isLastPage = index == 5);
            },
            children: [
              buildPage("Welcome to Focus Fun!",
                  "Your ultimate companion for managing screen time and building healthier habits!"),
              buildPage("Parent Controls",
                  "Set limits, block apps, and help your kids stay focused."),
              buildPage("Multiple Kids Profiles",
                  "Create profiles for each child with custom settings."),
              buildPage("Monitoring Stats",
                  "Track screen usage and celebrate progress."),
              buildPage("New Day, New Behavior",
                  "Encourage good habits with challenges and rewards."),
              buildPage("Let’s Get Started!",
                  "Ready to make screen time fun and productive?"),
            ],
          ),
          Positioned(
            bottom: 40,
            left: 20,
            right: 20,
            child: Column(
              children: [
                SmoothPageIndicator(
                  controller: _controller,
                  count: 6,
                  effect: WormEffect(
                    activeDotColor: Colors.blue,
                  ),
                ),
                SizedBox(height: 20),
                isLastPage
                    ? ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, '/home');
                        },
                        child: Text("Start Now"),
                      )
                    : TextButton(
                        onPressed: () {
                          _controller.nextPage(
                              duration: Duration(milliseconds: 500),
                              curve: Curves.easeInOut);
                        },
                        child: Text("Next"),
                      )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildPage(String title, String subtitle) {
    return Container(
      padding: EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.phone_android, size: 100, color: Colors.blue),
          SizedBox(height: 40),
          Text(title,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          Text(subtitle,
              textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
