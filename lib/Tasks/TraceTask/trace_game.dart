import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:focus_fun_app/Tasks/TraceTask/connection.dart';
import 'package:focus_fun_app/Tasks/TraceTask/maze_gameview.dart';
//import 'package:focus_fun_app/Gamescreens/puzzleGame/game_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'curvy.dart';
import 'maze.dart';
import 'shapes.dart';

// class KidsGameCategoryPage extends StatefulWidget {
//   const KidsGameCategoryPage({super.key});

//   @override
//   _KidsGameCategoryPageState createState() => _KidsGameCategoryPageState();
// }

// class _KidsGameCategoryPageState extends State<KidsGameCategoryPage> {
//   final CarouselSliderController _carouselController = CarouselSliderController();

//   final List<CategoryCard> categories = [
//     CategoryCard(
//       title: "Shapes",
//       description: "Trace fun shapes like circle, star, heart!",
//       color1: Colors.purple,
//       color2: Colors.purpleAccent,
//       icon: Icons.circle_outlined,
//       onTap: (context) {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const ShapeTracingPage()),
//         );
//       },
//     ),
//     CategoryCard(
//       title: "Curvy Paths",
//       description: "Trace wavy, tilted, and squiggly lines!",
//       color1: Colors.orange,
//       color2: Colors.deepOrangeAccent,
//       icon: Icons.show_chart_outlined,
//       onTap: (context) {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const CurvyPathTracingPage()),
//         );
//       },
//     ),
//     CategoryCard(
//       title: "Mazes",
//       description: "Solve cool mazes step by step!",
//       color1: Colors.teal,
//       color2: Colors.tealAccent,
//       icon: Icons.map_outlined,
//       onTap: (context) {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const MazeTracePage()),
//         );
//       },
//     ),
//   ];

//   int _currentIndex = 0;

//   @override
//   Widget build(BuildContext context) {
//     final double cardHeight = 220;

//     return Scaffold(
//       backgroundColor: Colors.indigo.shade50,
//       appBar: AppBar(
//         title: Text(
//           "Kids Tracing Games",
//           style: GoogleFonts.comicNeue(
//             fontWeight: FontWeight.bold,
//             fontSize: 26,
//             color: Colors.white,
//           ),
//         ),
//         backgroundColor: Colors.indigo,
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const SizedBox(height: 20),
//             Text(
//               "Choose a Category",
//               style: GoogleFonts.comicNeue(
//                 fontSize: 24,
//                 fontWeight: FontWeight.w700,
//                 color: Colors.indigo.shade700,
//               ),
//             ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.3),
//             const SizedBox(height: 12),
//             CarouselSlider.builder(
//               carouselController: _carouselController,
//               itemCount: categories.length,
//               options: CarouselOptions(
//                 height: cardHeight,
//                 enlargeCenterPage: true,
//                 viewportFraction: 0.7,
//                 enableInfiniteScroll: false,
//                 onPageChanged: (index, reason) {
//                   setState(() {
//                     _currentIndex = index;
//                   });
//                 },
//                 autoPlay: false,
//               ),
//               itemBuilder: (context, index, realIndex) {
//                 final cat = categories[index];
//                 final bool isActive = index == _currentIndex;
        
//                 return GestureDetector(
//                   onTap: () {
//                     // Bounce animation on tap before navigation
                   
//                   },
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 400),
//                     curve: Curves.easeOutQuint,
//                     margin: EdgeInsets.symmetric(vertical: isActive ? 0 : 15, horizontal: 8),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(24),
//                       gradient: LinearGradient(
//                         colors: [cat.color1, cat.color2],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                       boxShadow: [
//                         BoxShadow(
//                           color: cat.color2.withOpacity(0.7),
//                           blurRadius: 18,
//                           offset: const Offset(0, 8),
//                         ),
//                       ],
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(20),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(cat.icon, size: 72, color: Colors.white),
//                           const SizedBox(height: 18),
//                           Text(
//                             cat.title,
//                             style: GoogleFonts.comicNeue(
//                               fontSize: 28,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                               shadows: [
//                                 Shadow(
//                                   color: Colors.black26,
//                                   offset: Offset(2, 2),
//                                   blurRadius: 4,
//                                 )
//                               ],
//                             ),
//                           ),
//                           const SizedBox(height: 10),
//                           Text(
//                             cat.description,
//                             style: GoogleFonts.comicNeue(
//                               fontSize: 16,
//                               color: Colors.white70,
//                               shadows: [
//                                 Shadow(
//                                   color: Colors.black26,
//                                   offset: Offset(1, 1),
//                                   blurRadius: 2,
//                                 )
//                               ],
//                             ),
//                             textAlign: TextAlign.center,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ).animate().fadeIn(delay: (index * 150).ms).scale(delay: (index * 150).ms, curve: Curves.elasticOut),
//                 );
//               },
//             ),
//             const SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: categories.asMap().entries.map((entry) {
//                 int idx = entry.key;
//                 return GestureDetector(
//                   onTap: () => _carouselController.animateToPage(idx),
//                   child: AnimatedContainer(
//                     duration: 400.ms,
//                     width: _currentIndex == idx ? 18 : 14,
//                     height: _currentIndex == idx ? 18 : 14,
//                     margin: const EdgeInsets.symmetric(horizontal: 6),
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: _currentIndex == idx ? Colors.indigo : Colors.indigo.withOpacity(0.3),
//                     ),
//                   ).animate().fadeIn().then().scale(delay: (_currentIndex == idx ? 0 : 300).ms, duration: 900.ms),
//                 );
//               }).toList(),
//             ),
//             const SizedBox(height: 30),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter_animate/flutter_animate.dart';

// Dummy placeholders for navigation pages
// class ShapeTracingPage extends StatelessWidget {
//   const ShapeTracingPage({super.key});
//   @override
//   Widget build(BuildContext context) => Scaffold(body: Center(child: Text("Shape Tracing")));
// }

// class CurvyPathTracingPage extends StatelessWidget {
//   const CurvyPathTracingPage({super.key});
//   @override
//   Widget build(BuildContext context) => Scaffold(body: Center(child: Text("Curvy Path Tracing")));
// }

// class MazeTracePage extends StatelessWidget {
//   const MazeTracePage({super.key});
//   @override
//   Widget build(BuildContext context) => Scaffold(body: Center(child: Text("Maze Trace")));
// }

// CategoryCard model
class CategoryCard {
  final String title;
  final String description;
  final Color color1;
  final Color color2;
  final IconData icon;
  final void Function(BuildContext) onTap;

  CategoryCard({
    required this.title,
    required this.description,
    required this.color1,
    required this.color2,
    required this.icon,
    required this.onTap,
  });
}

class KidsGameCategoryPage extends StatefulWidget {
  const KidsGameCategoryPage({super.key});

  @override
  _KidsGameCategoryPageState createState() => _KidsGameCategoryPageState();
}

class _KidsGameCategoryPageState extends State<KidsGameCategoryPage> {
  final CarouselSliderController _carouselController = CarouselSliderController();

  final List<CategoryCard> categories = [
    CategoryCard(
      title: "Shapes",
      description: "Trace fun shapes like circle, star, heart!",
      color1: Colors.purple,
      color2: Colors.purpleAccent,
      icon: Icons.circle_outlined,
      onTap: (context) =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => const ShapeTracingPage())),
    ),
    CategoryCard(
      title: "Curvy Paths",
      description: "Trace wavy, tilted, and squiggly lines!",
      color1: Colors.orange,
      color2: Colors.deepOrangeAccent,
      icon: Icons.show_chart_outlined,
      onTap: (context) =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => const CurvyPathTracingPage())),
    ),
    CategoryCard(
      title: "Mazes",
      description: "Solve cool mazes step by step!",
      color1: Colors.teal,
      color2: Colors.tealAccent,
      icon: Icons.map_outlined,
      onTap: (context) =>
          Navigator.push(context, MaterialPageRoute(builder: (_) =>  GamePage())),
    ),

    //  CategoryCard(
    //   title: "Connection Game",
    //   description: "Connect the dots",
    //   color1: Colors.teal,
    //   color2: Colors.tealAccent,
    //   icon: Icons.map_outlined,
    //   onTap: (context) =>
    //       Navigator.push(context, MaterialPageRoute(builder: (_) =>  ConnectDotsScreen())),
    // ),
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      appBar: AppBar(
        title: Text(
          "Kids Tracing Games",
          style: GoogleFonts.comicNeue(
            fontWeight: FontWeight.bold,
            fontSize: 26,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              "Choose a Category",
              style: GoogleFonts.comicNeue(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.indigo.shade700,
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.3),
            const SizedBox(height: 12),

            // Make carousel adapt to screen size
            LayoutBuilder(
              builder: (context, constraints) {
                double adaptiveHeight = screenHeight * 0.35; // 35% of screen height

                return SizedBox(
                  height: adaptiveHeight,
                  child: CarouselSlider.builder(
                    carouselController: _carouselController,
                    itemCount: categories.length,
                    options: CarouselOptions(
                      enlargeCenterPage: true,
                      viewportFraction: 0.75,
                      enableInfiniteScroll: false,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                      autoPlay: false,
                    ),
                    itemBuilder: (context, index, realIndex) {
                      final cat = categories[index];
                      final bool isActive = index == _currentIndex;

                      return GestureDetector(
                        onTap: () => cat.onTap(context),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeOutQuint,
                          margin: EdgeInsets.symmetric(
                              vertical: isActive ? 0 : 15, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            gradient: LinearGradient(
                              colors: [cat.color1, cat.color2],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: cat.color2.withOpacity(0.7),
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Icon(cat.icon, size: 72, color: Colors.white),
                                ),
                                const SizedBox(height: 12),
                                Flexible(
                                  child: Text(
                                    cat.title,
                                    style: GoogleFonts.comicNeue(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black26,
                                          offset: Offset(2, 2),
                                          blurRadius: 4,
                                        )
                                      ],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Flexible(
                                  child: Text(
                                    cat.description,
                                    style: GoogleFonts.comicNeue(
                                      fontSize: 16,
                                      color: Colors.white70,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black26,
                                          offset: Offset(1, 1),
                                          blurRadius: 2,
                                        )
                                      ],
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ).animate().fadeIn(delay: (index * 150).ms).scale(
                            delay: (index * 150).ms, curve: Curves.elasticOut),
                      );
                    },
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            // Page indicators
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: categories.asMap().entries.map((entry) {
                int idx = entry.key;
                return GestureDetector(
                  onTap: () => _carouselController.animateToPage(idx),
                  child: AnimatedContainer(
                    duration: 400.ms,
                    width: _currentIndex == idx ? 18 : 14,
                    height: _currentIndex == idx ? 18 : 14,
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _currentIndex == idx
                          ? Colors.indigo
                          : Colors.indigo.withOpacity(0.3),
                    ),
                  ).animate().fadeIn().then().scale(
                        delay: (_currentIndex == idx ? 0 : 300).ms,
                        duration: 900.ms,
                      ),
                );
              }).toList(),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}




// class CategoryCard {
//   final String title;
//   final String description;
//   final Color color1;
//   final Color color2;
//   final IconData icon;
//   final void Function(BuildContext) onTap;

//   CategoryCard({
//     required this.title,
//     required this.description,
//     required this.color1,
//     required this.color2,
//     required this.icon,
//     required this.onTap,
//   });
// }