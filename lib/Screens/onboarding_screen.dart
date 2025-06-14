import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _controller = PageController();
  bool isLastPage = false;

  late AnimationController _animController;
  late Animation<double> _fade1, _fade2, _fade3;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    _fade1 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Interval(0.0, 0.4)),
    );
    _fade2 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Interval(0.3, 0.7)),
    );
    _fade3 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Interval(0.6, 1.0)),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                isLastPage = index == 5;
                if (index == 1)
                  _animController.forward(
                    from: 0,
                  ); // animate only on parent screen
              });
            },
            children: [
              buildPage(
                "Welcome to Focus Fun!",
                "Your ultimate companion for managing screen time and building healthier habits!",
              ),

              /// Custom Animated Page for Parent Controls
              buildParentControlsPage(),

              buildPage(
                "Multiple Kids Profiles",
                "Create profiles for each child with custom settings.",
              ),
              buildPage(
                "Monitoring Stats",
                "Track screen usage and celebrate progress.",
              ),
              buildPage(
                "New Day, New Behavior",
                "Encourage good habits with challenges and rewards.",
              ),
              buildPage(
                "Let’s Get Started!",
                "Ready to make screen time fun and productive?",
              ),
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
                  effect: WormEffect(activeDotColor: Colors.blue),
                ),
                SizedBox(height: 20),
                isLastPage
                    ? ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/multi_timer');
                      },
                      child: Text("Start Now"),
                    )
                    : TextButton(
                      onPressed: () {
                        _controller.nextPage(
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeInOut,
                        );
                      },
                      child: Text("Next"),
                    ),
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
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }

  /// Custom Page for Animated Parent Controls
  Widget buildParentControlsPage() {
    return Container(
      padding: EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.supervised_user_circle,
            size: 90,
            color: Colors.deepPurple,
          ),
          SizedBox(height: 30),
          Text(
            "Parent Controls",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 30),

          FadeTransition(
            opacity: _fade1,
            child: Row(
              children: [
                Icon(Icons.access_time, color: Colors.purple),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Set limits to manage screen time.",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          FadeTransition(
            opacity: _fade2,
            child: Row(
              children: [
                Icon(Icons.block, color: Colors.purple),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Block distracting apps easily.",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          FadeTransition(
            opacity: _fade3,
            child: Row(
              children: [
                Icon(Icons.visibility, color: Colors.purple),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Keep your kids focused on what matters most.",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
