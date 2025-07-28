// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:flip_card/flip_card.dart';

// class HeroCollectionPage extends StatelessWidget {
//   const HeroCollectionPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF021B79),
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Top Bar with wooden panel look
//             Container(
//               padding: const EdgeInsets.all(10),
//               decoration: BoxDecoration(
//                 image: const DecorationImage(
//                   image: AssetImage('assets/images/wood_panel.png'),
//                   fit: BoxFit.cover,
//                 ),
//                 boxShadow: [
//                   BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 5),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   const CircleAvatar(radius: 20, backgroundColor: Colors.brown),
//                   const SizedBox(width: 8),
//                   const Text("harshit", style: TextStyle(fontSize: 16, color: Colors.white)),
//                   const Spacer(),
//                   Image.asset('assets/images/coin.png', width: 24),
//                   const SizedBox(width: 4),
//                   const Text("200", style: TextStyle(color: Colors.white)),
//                   IconButton(icon: const Icon(Icons.add_circle, color: Colors.green), onPressed: () {}),
//                   const SizedBox(width: 8),
//                   Image.asset('assets/images/gem.png', width: 24),
//                   const SizedBox(width: 4),
//                   const Text("60", style: TextStyle(color: Colors.white)),
//                   IconButton(icon: const Icon(Icons.add_circle, color: Colors.green), onPressed: () {}),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 10),

//             // Heroes section
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton(onPressed: () {}, child: const Text('Heroes')),
//                 const SizedBox(width: 8),
//                 ElevatedButton(onPressed: () {}, child: const Text('Emojis')),
//               ],
//             ),
//             const SizedBox(height: 10),

//             // Hero Cards
//             SizedBox(
//               height: 180,
//               child: ListView(
//                 scrollDirection: Axis.horizontal,
//                 children: [
//                   buildHeroCard(level: 1, progress: 1, total: 2, asset: 'assets/images/hero1.png'),
//                   buildHeroCard(level: 1, progress: 1, total: 2, asset: 'assets/images/hero2.png'),
//                   buildHeroCard(level: 1, progress: 1, total: 2, asset: 'assets/images/hero3.png'),
//                   buildHeroCard(level: 4, progress: 0, total: 5, asset: 'assets/images/hero4.png', highlight: true),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 8),
//             ElevatedButton(onPressed: () {}, child: const Text('Practice')),
//             const SizedBox(height: 10),

//             // Page numbers
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: List.generate(5, (index) {
//                 return Container(
//                   margin: const EdgeInsets.symmetric(horizontal: 4),
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: index == 0 ? Colors.blue : Colors.black45,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
//                 );
//               }),
//             ),

//             const SizedBox(height: 10),
//             const Text("Your Collection", style: TextStyle(color: Colors.white, fontSize: 18)),
//             const SizedBox(height: 10),

//             Expanded(
//               child: GridView.count(
//                 crossAxisCount: 4,
//                 padding: const EdgeInsets.symmetric(horizontal: 12),
//                 children: List.generate(8, (index) => buildLockedCard()),
//               ),
//             ),

//             // Bottom nav
//             Container(
//               height: 60,
//               decoration: BoxDecoration(
//                 image: const DecorationImage(
//                   image: AssetImage('assets/images/nav_panel.png'),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: const [
//                   Icon(Icons.shopping_bag, color: Colors.white),
//                   Icon(Icons.auto_awesome, color: Colors.white),
//                   Icon(Icons.shield, color: Colors.white),
//                   Icon(Icons.people, color: Colors.white),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildHeroCard({
//     required int level,
//     required int progress,
//     required int total,
//     required String asset,
//     bool highlight = false,
//   }) {
//     return FlipCard(
//       direction: FlipDirection.HORIZONTAL,
//       front: Container(
//         width: 110,
//         margin: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage('assets/images/card_bg.png'),
//             fit: BoxFit.cover,
//           ),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: highlight ? Colors.yellow : Colors.black, width: 2),
//         ),
//         child: Stack(
//           children: [
//             Center(child: Image.asset(asset, width: 60)),
//             Positioned(
//               top: 6,
//               right: 8,
//               child: Text('Lv $level', style: const TextStyle(fontWeight: FontWeight.bold)),
//             ),
//             Positioned(
//               bottom: 8,
//               left: 8,
//               right: 8,
//               child: LinearProgressIndicator(
//                 value: progress / total,
//                 minHeight: 6,
//                 backgroundColor: Colors.grey[300],
//                 color: Colors.blue,
//               ),
//             ),
//           ],
//         ),
//       ).animate().scaleXY(end: 1.05, duration: 600.ms).fadeIn(),
//       back: Container(
//         width: 110,
//         margin: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.black54,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: const Center(
//           child: Text("Stats", style: TextStyle(color: Colors.white)),
//         ),
//       ),
//     );
//   }

//   Widget buildLockedCard() {
//     return Opacity(
//       opacity: 0.4,
//       child: Container(
//         margin: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.grey[800],
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: const Center(
//           child: Icon(Icons.lock, color: Colors.white),
//         ),
//       ),
//     );
//   }
// }
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flip_card/flip_card.dart';

class HeroCollectionPage extends StatelessWidget {
  const HeroCollectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GameWidget(
        game: _HeroGame(),
        overlayBuilderMap: {
          'HeroUI': (_, __) => const HeroUIOverlay(),
        },
        initialActiveOverlays: const ['HeroUI'],
      ),
    );
  }
}

// FLAME GAME LOGIC (placeholder, you can expand later)
class _HeroGame extends FlameGame {}

class HeroUIOverlay extends StatelessWidget {
  const HeroUIOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // TOP BAR
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              image: const DecorationImage(
                image: AssetImage('assets/images/wood_panel.png'),
                fit: BoxFit.cover,
              ),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 5),
              ],
            ),
            child: Row(
              children: [
                const CircleAvatar(radius: 20, backgroundColor: Colors.brown),
                const SizedBox(width: 8),
                const Text("Harshit", style: TextStyle(fontSize: 16, color: Colors.white)),
                const Spacer(),
                Image.asset('assets/images/coin.png', width: 24),
                const SizedBox(width: 4),
                const Text("200", style: TextStyle(color: Colors.white)),
                IconButton(icon: const Icon(Icons.add_circle, color: Colors.green), onPressed: () {}),
                const SizedBox(width: 8),
                Image.asset('assets/images/gem.png', width: 24),
                const SizedBox(width: 4),
                const Text("60", style: TextStyle(color: Colors.white)),
                IconButton(icon: const Icon(Icons.add_circle, color: Colors.green), onPressed: () {}),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // BUTTONS
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: () {}, child: const Text('Heroes')),
              const SizedBox(width: 8),
              ElevatedButton(onPressed: () {}, child: const Text('Emojis')),
            ],
          ),
          const SizedBox(height: 10),

          // HERO CARDS
          SizedBox(
            height: 180,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                buildHeroCard(level: 1, progress: 1, total: 2, asset: 'assets/images/memory_thumbnail.png'),
                buildHeroCard(level: 1, progress: 1, total: 2, asset: 'assets/images/flaggame_thumbnail.png'),
                buildHeroCard(level: 1, progress: 1, total: 2, asset: 'assets/images/quiz_thumbnail.png'),
                buildHeroCard(level: 4, progress: 0, total: 5, asset: 'assets/images/connect_thumbnail.png', highlight: true),
              ],
            ),
          ),

          const SizedBox(height: 8),
          ElevatedButton(onPressed: () {}, child: const Text('Practice')),
          const SizedBox(height: 10),

          // PAGE INDICATORS
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: index == 0 ? Colors.blue : Colors.black45,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
              );
            }),
          ),

          const SizedBox(height: 10),
          const Text("Your Collection", style: TextStyle(color: Colors.white, fontSize: 18)),
          const SizedBox(height: 10),

          // LOCKED CARDS GRID
          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: List.generate(8, (index) => buildLockedCard()),
            ),
          ),

          // BOTTOM NAV
          Container(
            height: 60,
            decoration: BoxDecoration(
              image: const DecorationImage(
                image: AssetImage('assets/images/nav_panel.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Icon(Icons.shopping_bag, color: Colors.white),
                Icon(Icons.auto_awesome, color: Colors.white),
                Icon(Icons.shield, color: Colors.white),
                Icon(Icons.people, color: Colors.white),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildHeroCard({
    required int level,
    required int progress,
    required int total,
    required String asset,
    bool highlight = false,
  }) {
    return FlipCard(
      direction: FlipDirection.HORIZONTAL,
      front: Container(
        width: 110,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          image: const DecorationImage(
            image: AssetImage('assets/images/cards.png'),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: highlight ? Colors.yellow : Colors.black, width: 2),
        ),
        child: Stack(
          children: [
            Center(child: Image.asset(asset, width: 60)),
            Positioned(
              top: 6,
              right: 8,
              child: Text('Lv $level', style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
            Positioned(
              bottom: 8,
              left: 8,
              right: 8,
              child: LinearProgressIndicator(
                value: progress / total,
                minHeight: 6,
                backgroundColor: Colors.grey[300],
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ).animate().scaleXY(end: 1.05, duration: 600.ms).fadeIn(),
      back: Container(
        width: 110,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Center(
          child: Text("Stats", style: TextStyle(color: Colors.white)),
        ),
      ),
    );
  }

  Widget buildLockedCard() {
    return Opacity(
      opacity: 0.4,
      child: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey[800],
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: Icon(Icons.lock, color: Colors.white),
        ),
      ),
    );
  }
}
