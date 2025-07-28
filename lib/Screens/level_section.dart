// // Flame version of Daily Deals screen inspired by the Clash Royale UI
// import 'dart:ui';
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// //import 'package:flame/flame.dart';
// import 'package:flame/game.dart';
// import 'package:flame/palette.dart';
// import 'package:flutter/material.dart';

// class DailyDealsGame extends FlameGame with TapCallbacks {
//   @override
//   Future<void> onLoad() async {
//     super.onLoad();

//     // Background
//     add(SpriteComponent()
//       ..sprite = await loadSprite('game_backgrond.png')
//       ..size = size);

//     // Top Bar with Resources
//     add(TopBarComponent());

//     // Daily Deals Header
//     add(TextComponent(
//       text: 'Daily Deals',
//       textRenderer: TextPaint(
//         style: TextStyle(
//           color: Colors.white,
//           fontSize: 32,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     )..position = Vector2(size.x / 2 - 100, 100));

//     // Card Deal Components
//     final double cardWidth = 100;
//     final double cardHeight = 150;
//     final double spacing = 20;
//     final double startX = (size.x - (cardWidth * 3 + spacing * 2)) / 2;

//     List<String> titles = ['Archer', 'Knight', 'Assassin'];
//     List<String> rarities = ['Common', 'Common', 'Rare'];
//     List<String> images = ['quiz_thumbnail.png', 'memory_thumbnail.png', 'connect_thumbnail.png'];
//     List<int> owned = [1, 1, 0];
//     List<int> required = [2, 2, 1];
//     List<int> cost = [0, 200, 1000];

//     for (int i = 0; i < 3; i++) {
//       add(CardDealComponent(
//         image: images[i],
//         title: titles[i],
//         rarity: rarities[i],
//         owned: owned[i],
//         required: required[i],
//         cost: cost[i],
//         position: Vector2(startX + i * (cardWidth + spacing), 160),
//         size: Vector2(cardWidth, cardHeight),
//       ));
//     }

//     // Locked Cards
//     for (int i = 0; i < 3; i++) {
//       add(LockedCardComponent(
//         label: 'Arena ${i + 2}',
//         position: Vector2(startX + i * (cardWidth + spacing), 330),
//         size: Vector2(cardWidth, cardHeight),
//       ));
//     }

//     // Bottom Navigation (icons only, simplified)
//     add(BottomNavigationComponent());
//   }
// }

// class TopBarComponent extends PositionComponent with HasGameRef {
//   @override
//   Future<void> onLoad() async {
//     size = Vector2(400, 60);
//     position = Vector2(0, 0);

//     // Load background bar
   
//     // Circle avatar (as placeholder brown circle)
//     final avatar = CircleComponent(
//       radius: 20,
//       paint: BasicPalette.brown.paint(),
//     )..position = Vector2(12, 20);
//     add(avatar);

//     // Player name
//     final nameText = TextComponent(
//       text: "Harshit",
//       position: Vector2(50, 18),
//       textRenderer: TextPaint(style: const TextStyle(color: Colors.white, fontSize: 16)),
//     );
//     add(nameText);

//     // Coin icon
//     final coinIcon = SpriteComponent()
//       ..sprite = await Sprite.load('coin.png')
//       ..size = Vector2(24, 24)
//       ..position = Vector2(240, 18);
//     add(coinIcon);

//     // Coin count
//     final coinCount = TextComponent(
//       text: "200",
//       position: Vector2(270, 20),
//       textRenderer: TextPaint(style: const TextStyle(color: Colors.white)),
//     );
//     add(coinCount);

//     // Add icon (for coins)
//     final coinAddIcon = SpriteComponent()
//       ..sprite = await Sprite.load('plus_sign.png')
//       ..size = Vector2(24, 24)
//       ..position = Vector2(300, 18);
//     add(coinAddIcon);

//     // Gem icon
//     final gemIcon = SpriteComponent()
//       ..sprite = await Sprite.load('gem.png')
//       ..size = Vector2(24, 24)
//       ..position = Vector2(330, 18);
//     add(gemIcon);

//     // Gem count
//     final gemCount = TextComponent(
//       text: "60",
//       position: Vector2(360, 20),
//       textRenderer: TextPaint(style: const TextStyle(color: Colors.white)),
//     );
//     add(gemCount);

//     // Add icon (for gems)
//     final gemAddIcon = SpriteComponent()
//       ..sprite = await Sprite.load('plus_sign.png')
//       ..size = Vector2(24, 24)
//       ..position = Vector2(390, 18);
//     add(gemAddIcon);
//   }
// }

// class CardDealComponent extends PositionComponent {
//   final String image, title, rarity;
//   final int owned, required, cost;

//   CardDealComponent({
//     required this.image,
//     required this.title,
//     required this.rarity,
//     required this.owned,
//     required this.required,
//     required this.cost,
//     required Vector2 position,
//     required Vector2 size,
//   }) {
//     this.position = position;
//     this.size = size;
//   }

//   @override
//   Future<void> onLoad() async {
//     final bg = RectangleComponent()
//       ..size = size
//       ..paint = Paint()..color = Colors.blue.shade700
//       ..cornerRadius = Vector2.all(12);
//     add(bg);

//     final character = SpriteComponent()
//       ..sprite = await Sprite.load(image)
//       ..size = Vector2(size.x, size.y * 0.5)
//       ..position = Vector2(0, 0);
//     add(character);

//     final progressText = TextComponent(
//       text: '$owned/$required',
//       position: Vector2(5, size.y * 0.52),
//       textRenderer: TextPaint(style: TextStyle(fontSize: 12, color: Colors.white)),
//     );
//     add(progressText);

//     final priceTag = TextComponent(
//       text: cost == 0 ? 'Free' : '$cost',
//       position: Vector2(5, size.y - 20),
//       textRenderer: TextPaint(style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: cost == 0 ? Colors.green : Colors.amber)),
//     );
//     add(priceTag);
//   }
// }

// class LockedCardComponent extends PositionComponent {
//   final String label;

//   LockedCardComponent({
//     required this.label,
//     required Vector2 position,
//     required Vector2 size,
//   }) {
//     this.position = position;
//     this.size = size;
//   }

//   @override
//   Future<void> onLoad() async {
//     final bg = RectangleComponent()
//       ..size = size
//       ..paint = Paint()..color = Colors.blueGrey.shade700
//       ..cornerRadius = Vector2.all(12);
//     add(bg);

//     final lock = SpriteComponent()
//       ..sprite = await Sprite.load('lock.png')
//       ..size = Vector2(40, 40)
//       ..position = Vector2(size.x / 2 - 20, size.y / 2 - 20);
//     add(lock);

//     final labelText = TextComponent(
//       text: 'Unlock at\n$label',
//       anchor: Anchor.center,
//       position: Vector2(size.x / 2, size.y - 20),
//       textRenderer: TextPaint(style: TextStyle(fontSize: 12, color: Colors.white)),
//     );
//     add(labelText);
//   }
// }

// extension on RectangleComponent {
//   set cornerRadius(Vector2 cornerRadius) {}

//   set color(Color color) {}
// }

// class BottomNavigationComponent extends PositionComponent {
//   @override
//   Future<void> onLoad() async {
//     final items = ['char_collection.png', 'cards.png', 'shop.png', 'sheild.png', 'multiplayer.png'];
//     for (int i = 0; i < items.length; i++) {
//       add(SpriteComponent()
//         ..sprite = await Sprite.load(items[i])
//         ..size = Vector2(40, 40)
//         ..position = Vector2(20 + i * 70, 500));
//     }
//   }
// }

import 'package:flutter/material.dart';



import 'package:google_fonts/google_fonts.dart';

class DailyDealsPage extends StatelessWidget {
  const DailyDealsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyleHeader = GoogleFonts.bangers(
      fontSize: 28,
      color: Colors.white,
    );

    // final cardTitleStyle = GoogleFonts.robotoCondensed(
    //   fontSize: 16,
    //   fontWeight: FontWeight.bold,
    //   color: Colors.white,
    // );

    // final commonStyle = GoogleFonts.robotoCondensed(
    //   fontSize: 14,
    //   color: Colors.white70,
    // );

    return Scaffold(
     
      body: Stack(

        
        children: [

           // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/game_backgrond.png', // replace with your image path
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                // Top Bar
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      const CircleAvatar(radius: 20, backgroundColor: Colors.brown),
                      const SizedBox(width: 8),
                      const Text("harshit", style: TextStyle(color: Colors.white)),
                      const Spacer(),
                      Image.asset('assets/images/plus_sign.png',height: 20,),
                      const SizedBox(width: 8),
                       Text('200', style: const TextStyle(color: Colors.white)),
      
                      // _buildCurrency(Icons.monetization_on, "200", Colors.yellow),
                      const SizedBox(width: 8),
                       Image.asset('assets/images/gem.png',height: 20,),
                      // _buildCurrency(Icons.diamond, "60", Colors.green),
                    ],
                  ),
                ),
          
                // Title
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    children: [
                      Text("Daily Deals", style: textStyleHeader),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.timer, color: Colors.white, size: 16),
                          SizedBox(width: 4),
                          Text("New deals available in 16h 33m",
                              style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ],
                  ),
                ),
          
                // Deal Cards
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      DailyDealCard(
                        title: "Archer",
                        type: "Common",
                        quantity: "x20",
                        progress: "1/2",
                        price: "Free",
                        backgroundColor: Colors.green,
                        imagePath: "assets/images/archer.png",
                      ),
                      DailyDealCard(
                        title: "Quiz",
                        type: "Common",
                        quantity: "x20",
                        progress: "1/2",
                        price: "200",
                        backgroundColor: Colors.blue,
                        imagePath: "assets/images/connect_thumbnail.png",
                      ),
                      DailyDealCard(
                        title: "memory",
                        type: "Rare",
                        quantity: "x10",
                        progress: "0/1",
                        price: "1000",
                        backgroundColor: Colors.red,
                        imagePath: "assets/images/quiz_thumbnail.png",
                      ),
                    ],
                  ),
                ),
          
                const SizedBox(height: 8),
          
                // Locked Cards
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      LockedCard(arena: 2),
                      LockedCard(arena: 3),
                      LockedCard(arena: 4),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomAppBar(
        color: const Color(0xFF00498D),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Icon(Icons.shopping_bag, color: Colors.yellow, size: 28),
              Icon(Icons.style, color: Colors.white, size: 28),
              Icon(Icons.shield, color: Colors.white, size: 28),
              Icon(Icons.emoji_events, color: Colors.white, size: 28),
              Icon(Icons.leaderboard, color: Colors.white, size: 28),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _buildCurrency(IconData icon, String amount, Color color) {
  //   return Row(
  //     children: [
  //       Icon(icon, size: 20, color: color),
  //       const SizedBox(width: 4),
  //       Text(amount, style: const TextStyle(color: Colors.white)),
  //       const SizedBox(width: 2),
  //       Icon(Icons.add_circle, color: Colors.green, size: 20),
  //     ],
  //   );
  // }
}

class DailyDealCard extends StatelessWidget {
  final String title, type, quantity, progress, price, imagePath;
  final Color backgroundColor;

  const DailyDealCard({
    super.key,
    required this.title,
    required this.type,
    required this.quantity,
    required this.progress,
    required this.price,
    required this.backgroundColor,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFF1B4F91),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(color: Colors.white)),
          Text(type, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 4),
          Image.asset(imagePath, height: 60),
          const SizedBox(height: 4),
          Text(quantity, style: const TextStyle(color: Colors.white)),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: 0.5,
            backgroundColor: Colors.black26,
            color: Colors.blueAccent,
          ),
          const SizedBox(height: 2),
          Text(progress, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 4),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 4),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Text(
                price,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LockedCard extends StatelessWidget {
  final int arena;

  const LockedCard({super.key, required this.arena});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 160,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 104, 108, 112),
        borderRadius: BorderRadius.circular(12),

         boxShadow: [
    BoxShadow(
      color: const Color.fromARGB(171, 201, 55, 55), // Shadow color
      offset: Offset(4, 4), // Horizontal and vertical offset
      blurRadius: 0, // How soft the shadow is
      spreadRadius: 0, // How wide the shadow spreads
    ),
  ],
  border: Border.all(
    color: Colors.white.withOpacity(0.5), // Border color
    width: 1.5, // Border width
  ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
  'assets/images/lock.png',
  height: 70,
  width: 90,
),
          Text(
            "Unlock at",
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            "Arena $arena",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}


// class DailyDealsGame extends FlameGame {
//   @override
//   Future<void> onLoad() async {
//     await super.onLoad();

//     // Set background
//     add(SpriteComponent()
//       ..sprite = await loadSprite('game_backgrond.png')
//       ..size = size
//       ..position = Vector2.zero());

//     // Top Bar
//     add(TopBarComponent());

//     // Title
//     add(TextComponent(
//       text: 'Daily Deals',
//       textRenderer: TextPaint(
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 28,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     )..position = Vector2(size.x / 2 - 100, 100));

//     // Cards
//     final titles = ['Archer', 'Knight', 'Assassin'];
//     final rarities = ['Common', 'Common', 'Rare'];
//     final images = ['quiz_thumbnail.png', 'memory_thumbnail.png', 'connect_thumbnail.png'];
//     final owned = [1, 1, 0];
//     final required = [2, 2, 1];
//     final cost = [0, 200, 1000];

//     const cardWidth = 100.0;
//     const cardHeight = 150.0;
//     const spacing = 20.0;
//     final startX = (size.x - (3 * cardWidth + 2 * spacing)) / 2;

//     for (int i = 0; i < 3; i++) {
//       add(CardDealComponent(
//         image: images[i],
//         title: titles[i],
//         rarity: rarities[i],
//         owned: owned[i],
//         required: required[i],
//         cost: cost[i],
//         position: Vector2(startX + i * (cardWidth + spacing), 160),
//         size: Vector2(cardWidth, cardHeight),
//       ));
//     }

//     // Locked Cards
//     for (int i = 0; i < 3; i++) {
//       add(LockedCardComponent(
//         label: 'Arena ${i + 2}',
//         position: Vector2(startX + i * (cardWidth + spacing), 330),
//         size: Vector2(cardWidth, cardHeight),
//       ));
//     }

//     // Bottom Navigation
//     add(BottomNavigationComponent());
//   }
// }

// class TopBarComponent extends PositionComponent with HasGameRef {
//   @override
//   Future<void> onLoad() async {
//     position = Vector2(0, 0);
//     size = Vector2(gameRef.size.x, 60);

//     add(CircleComponent(
//       radius: 20,
//       position: Vector2(12, 20),
//       paint: Paint()..color = Colors.brown,
//     ));

//     add(TextComponent(
//       text: "Harshit",
//       position: Vector2(50, 18),
//       textRenderer: TextPaint(style: const TextStyle(color: Colors.white, fontSize: 16)),
//     ));

//     addAll([
//       await _iconWithText('coin.png', '200', Vector2(240, 18)),
//       await _iconOnly('plus_sign.png', Vector2(300, 18)),
//       await _iconWithText('gem.png', '60', Vector2(330, 18)),
//       await _iconOnly('plus_sign.png', Vector2(390, 18)),
//     ]);
//   }

//   Future<PositionComponent> _iconWithText(String icon, String text, Vector2 pos) async {
//     final sprite = await Sprite.load(icon);
//     final group = PositionComponent(position: pos);
//     group.add(SpriteComponent(sprite: sprite, size: Vector2(24, 24)));
//     group.add(TextComponent(
//       text: text,
//       position: Vector2(30, 2),
//       textRenderer: TextPaint(style: const TextStyle(color: Colors.white)),
//     ));
//     return group;
//   }

//   Future<PositionComponent> _iconOnly(String icon, Vector2 pos) async {
//     return SpriteComponent(
//       sprite: await Sprite.load(icon),
//       size: Vector2(24, 24),
//       position: pos,
//     );
//   }
// }

// class CardDealComponent extends PositionComponent {
//   final String image, title, rarity;
//   final int owned, required, cost;

//   CardDealComponent({
//     required this.image,
//     required this.title,
//     required this.rarity,
//     required this.owned,
//     required this.required,
//     required this.cost,
//     required Vector2 position,
//     required Vector2 size,
//   }) {
//     this.position = position;
//     this.size = size;
//   }

//   @override
//   Future<void> onLoad() async {
//     add(RectangleComponent(
//       size: size,
//       paint: Paint()..color = Colors.blue.shade700,
//     ));

//     add(SpriteComponent(
//       sprite: await Sprite.load(image),
//       size: Vector2(size.x, size.y * 0.5),
//       position: Vector2(0, 0),
//     ));

//     add(TextComponent(
//       text: '$owned/$required',
//       position: Vector2(5, size.y * 0.52),
//       textRenderer: TextPaint(style: const TextStyle(fontSize: 12, color: Colors.white)),
//     ));

//     add(TextComponent(
//       text: cost == 0 ? 'Free' : '$cost',
//       position: Vector2(5, size.y - 20),
//       textRenderer: TextPaint(
//         style: TextStyle(
//           fontSize: 14,
//           fontWeight: FontWeight.bold,
//           color: cost == 0 ? Colors.green : Colors.amber,
//         ),
//       ),
//     ));
//   }
// }

// class LockedCardComponent extends PositionComponent {
//   final String label;

//   LockedCardComponent({
//     required this.label,
//     required Vector2 position,
//     required Vector2 size,
//   }) {
//     this.position = position;
//     this.size = size;
//   }

//   @override
//   Future<void> onLoad() async {
//     add(RectangleComponent(
//       size: size,
//       paint: Paint()..color = Colors.blueGrey.shade700,
//     ));

//     add(SpriteComponent(
//       sprite: await Sprite.load('lock.png'),
//       size: Vector2(40, 40),
//       position: Vector2(size.x / 2 - 20, size.y / 2 - 20),
//     ));

//     add(TextComponent(
//       text: 'Unlock at\n$label',
//       anchor: Anchor.center,
//       position: Vector2(size.x / 2, size.y - 20),
//       textRenderer: TextPaint(style: const TextStyle(fontSize: 12, color: Colors.white)),
//     ));
//   }
// }

// class BottomNavigationComponent extends PositionComponent {
//   @override
//   Future<void> onLoad() async {
//     final items = ['char_collection.png', 'cards.png', 'shop.png', 'sheild.png', 'multiplayer.png'];

//     for (int i = 0; i < items.length; i++) {
//       add(SpriteComponent()
//         ..sprite = await Sprite.load(items[i])
//         ..size = Vector2(40, 40)
//         ..position = Vector2(20 + i * 70, 500));
//     }
//   }
// }
