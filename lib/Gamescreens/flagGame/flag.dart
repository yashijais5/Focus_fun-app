// import 'dart:convert';
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flame/game.dart';
// import 'package:flame/input.dart';
// import 'package:flame/text.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'buttion.dart';
// import 'progressbar.dart';
// import 'package:ordered_set/read_only_ordered_set.dart';


// import 'flag_moduel.dart';
// import 'color_piker.dart';
// import 'segement.dart';

// class FlagGame extends FlameGame with TapCallbacks, TapCallbacks {
//   List<FlagData> allFlags = [];
//   int currentFlagIndex = 0;
//   late FlagData currentFlag;

//   Color selectedColor = const Color(0xFFCCCCCC);
//   List<SegmentComponent> segmentComponents = [];
//   TextComponent? countryLabel;
//   TextComponent? messageText;
//   late ButtonComponent hintButton;

//   late ProgressBar progressBar;
//   bool gameOver = false;
//   bool get isInteractive => !gameOver;
  
//   num get flagH => size.y * 0.2;

//   @override
//   Future<void> onLoad() async {
//     await super.onLoad();

//     // Dynamic full screen (no fixed resolution)
//     //camera.viewport = DefaultViewport();

//     // Full-screen skin-colored background
//     add(RectangleComponent(
//       size: size,
//       paint: Paint()..color = const Color(0xFFFFF0E0),
//       priority: -1,
//     ));

//     await _loadFlagData();

//     // Initialize progress bar, positioned later
//     progressBar = ProgressBar(width: size.x * 0.6, height: 20, maxTime: 10)
//       ..onTimeUp = onTimeUp;

//     loadFlag(currentFlagIndex);
//   }

//   Future<void> _loadFlagData() async {
//     final jsonString = await rootBundle.loadString('assets/flags.json');
//     final jsonData = jsonDecode(jsonString) as List;
//     allFlags = jsonData.map((e) => FlagData.fromJson(e)).toList();
//   }

//   void loadFlag(int index) {
//     segmentComponents.clear();
//     children.clear();

//     // Add full background again
//     add(RectangleComponent(
//       size: size,
//       paint: Paint()..color = const Color(0xFFFFF0E0),
//       priority: -1,
//     ));

//     currentFlag = allFlags[index];
//     gameOver = false;
//     selectedColor = const Color(0xFFCCCCCC);
//     messageText?.removeFromParent();

//     final canvasW = size.x;
//     final canvasH = size.y;

//     // Add country name
//     // Move country name higher (from y: 30 to y: 20)
// if (countryLabel == null) {
//   countryLabel = TextComponent(
//     text: currentFlag.country,
//     anchor: Anchor.topCenter,
//     position: Vector2(canvasW / 2, 60),
//     textRenderer: TextPaint(
//       style: const TextStyle(
//         fontSize: 20,
//         fontWeight: FontWeight.bold,
//         color: Colors.black,
//         overflow: TextOverflow.ellipsis,
//       ),
//     ),
//   );
//   add(countryLabel!);
// } else {
//   countryLabel!
//     ..text = currentFlag.country
//     ..position = Vector2(canvasW / 2, 60); // reset position if needed
// }
//     // Add progress bar below country label
//     progressBar.position = Vector2((canvasW - progressBar.width) / 2, 100);
    
//     add(progressBar);

//     // Layout spacing
//   const double topReserved = 100; // country + progress bar + padding
//   const double bottomReserved = 180; // color palette + hint + spacing
//   final double flagHeight = size.y * 0.2;
//   final double availableHeight = canvasH - topReserved - bottomReserved;
//   final double flagY = topReserved + (availableHeight - flagHeight) / 2;

//   // Center segments horizontally
//   const double segmentWidth = 60;
//   final totalFlagWidth = segmentWidth * currentFlag.segments.length;
//   final double flagX = (canvasW - totalFlagWidth) / 2;

//     for (int i = 0; i < currentFlag.segments.length; i++) {
//       final seg = currentFlag.segments[i];
//       final colorValue = currentFlag.colors[i].replaceAll('#', '0xFF');
//       final correct = Color(int.parse(colorValue));

//       final comp = SegmentComponent(
//         segment: seg,
//         correctColor: correct,
//         initialColor: const Color(0xFFCCCCCC),
//         logoPath: null,
//         onColorFill: () => selectedColor,
//         onTapCallback: checkFlagCompleted,
//       )..position += Vector2(flagX, flagY);

//       segmentComponents.add(comp);
//       add(comp);
//     }

//     // Color pickers
//       final paletteY = flagY + flagHeight + 30;
//   const double pickerSize = 40;
//   const double pickerGap = 20;
//   final totalColors = currentFlag.colors.length;
//   final double paletteWidth = totalColors * pickerSize + (totalColors - 1) * pickerGap;
//   final double paletteStartX = (canvasW - paletteWidth) / 2;


//     for (int i = 0; i < totalColors; i++) {
//       final colorVal = currentFlag.colors[i].replaceAll('#', '0xFF');
//       final col = Color(int.parse(colorVal));

//       add(ColorPickerComponent(
//         color: col,
//           position: Vector2(paletteStartX + i * (pickerSize + pickerGap), paletteY),
//         isSelected: i == 0,
//         onSelect: (sel) => selectedColor = sel,
//       ));
//       if (i == 0) selectedColor = col;
//     }



//     hintButton = ButtonComponent(
//       anchor: Anchor.topCenter,
//     position: Vector2(canvasW / 2, paletteY + pickerSize + 60),
//       onPressed: () {
//         for (final seg in segmentComponents) {
//           seg.showHintTemporarily();
//         }
//       },
//       button: RectangleComponent(
//         size: Vector2(160, 40),
//         paint: Paint()..color = Colors.green,
//       ),
//       children: [
//         TextComponent(
//           text: 'Show Hint',
//           anchor: Anchor.center,
//           position: Vector2(80, 20),
//           textRenderer: TextPaint(
//             style: const TextStyle(
//               fontSize: 16,
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ],
//     );
//     add(hintButton);

//     progressBar.start();
//   }


//   void checkFlagCompleted() {
//     if (gameOver) return;

//     if (segmentComponents.every((c) => c.isCorrect())) {
//       gameOver = true;
//       progressBar.stop();

//       showMessage("You are right", Colors.green,
//           position: Vector2(size.x / 2, progressBar.position.y + 90));

//       Future.delayed(const Duration(seconds: 2), () {
//         currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
//         loadFlag(currentFlagIndex);
//       });
//     }
//   }

//   void onTimeUp() {
//     if (gameOver) return;
//     gameOver = true;
//     progressBar.stop();

//     add(FeedbackOverlay(
//       size: size,
//       spritePath: null,
//       message: "Time's up!",
//       onPlayAgain: () {
//         loadFlag(currentFlagIndex);
//       },
//       onNEXT: () {
//         currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
//         loadFlag(currentFlagIndex);
//       },
//     ));
//   }

//   void showMessage(String text, Color color, {required Vector2 position}) {
//     messageText?.removeFromParent();
//     messageText = TextComponent(
//       text: text,
//       anchor: Anchor.center,
//       position: position,
//       textRenderer: TextPaint(
//         style: TextStyle(
//           fontSize: 36,
//           fontWeight: FontWeight.bold,
//           color: color,
//         ),
//       ),
//     );
//     add(messageText!);
//   }
// }

// extension on ReadOnlyOrderedSet<Component> {
//   void clear() {}
// }




// import 'dart:convert';
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flame/game.dart';
// import 'package:flame/input.dart';
// import 'package:flame/text.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:focus_fun_app/Gamescreens/flagGame/buttion.dart';
// import 'package:focus_fun_app/Gamescreens/flagGame/progressbar.dart';
// import 'package:ordered_set/read_only_ordered_set.dart';

// import 'flag_moduel.dart';
// import 'color_piker.dart';
// import 'segement.dart';

// class FlagGame extends FlameGame with TapCallbacks {
//   List<FlagData> allFlags = [];
//   int currentFlagIndex = 0;
//   late FlagData currentFlag;

//   Color selectedColor = const Color(0xFFCCCCCC);
//   List<SegmentComponent> segmentComponents = [];
//   final List<Component> flagUIComponents = [];

//   TextComponent? countryLabel;
//   TextComponent? messageText;
//   late ButtonComponent hintButton;
//   late ProgressBar progressBar;

//   bool gameOver = false;
//   bool get isInteractive => !gameOver;

//   num get flagH => size.y * 0.2;

//   @override
//   Future<void> onLoad() async {
//     await super.onLoad();

//     add(RectangleComponent(
//       size: size,
//       paint: Paint()..color = const Color(0xFFFFF0E0),
//       priority: -1,
//     ));

//     await _loadFlagData();

//     progressBar = ProgressBar(width: size.x * 0.6, height: 20, maxTime: 10)
//       ..onTimeUp = onTimeUp;

//     loadFlag(currentFlagIndex);
//   }

//   Future<void> _loadFlagData() async {
//     final jsonString = await rootBundle.loadString('assets/flags.json');
//     final jsonData = jsonDecode(jsonString) as List;
//     allFlags = jsonData.map((e) => FlagData.fromJson(e)).toList();
//   }

//   void loadFlag(int index) {
//     // ✅ Remove previous flag components
//     for (final c in flagUIComponents) {
//       c.removeFromParent();
//     }
//     flagUIComponents.clear();
//     segmentComponents.clear();

//     currentFlag = allFlags[index];
//     gameOver = false;
//     selectedColor = const Color(0xFFCCCCCC);
//     messageText?.removeFromParent();

//     final canvasW = size.x;
//     final canvasH = size.y;

//     // ✅ Country name label
//     if (countryLabel == null) {
//       countryLabel = TextComponent(
//         text: currentFlag.country,
//         anchor: Anchor.topCenter,
//         position: Vector2(canvasW / 2, 60),
//         textRenderer: TextPaint(
//           style: const TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: Colors.black,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ),
//       );
//       add(countryLabel!);
//     } else {
//       countryLabel!
//         ..text = currentFlag.country
//         ..position = Vector2(canvasW / 2, 60);
//     }

//     // ✅ Progress bar
//     progressBar.position = Vector2((canvasW - progressBar.width) / 2, 100);
//     add(progressBar);
//     flagUIComponents.add(progressBar);

//     // Flag positioning
//     const double topReserved = 100;
//     const double bottomReserved = 180;
//     final double flagHeight = size.y * 0.2;
//     final double availableHeight = canvasH - topReserved - bottomReserved;
//     final double flagY = topReserved + (availableHeight - flagHeight) / 2;
//     const double segmentWidth = 60;
//     final totalFlagWidth = segmentWidth * currentFlag.segments.length;
//     final double flagX = (canvasW - totalFlagWidth) / 2;

//     for (int i = 0; i < currentFlag.segments.length; i++) {
//       final seg = currentFlag.segments[i];
//       final colorValue = currentFlag.colors[i].replaceAll('#', '0xFF');
//       final correct = Color(int.parse(colorValue));

//       final comp = SegmentComponent(
//         segment: seg,
//         correctColor: correct,
//         initialColor: const Color(0xFFCCCCCC),
//         logoPath: null,
//         onColorFill: () => selectedColor,
//         onTapCallback: checkFlagCompleted,
//       )..position += Vector2(flagX, flagY);

//       segmentComponents.add(comp);
//       flagUIComponents.add(comp);
//       add(comp);
//     }

//     // ✅ Color pickers
//     final paletteY = flagY + flagHeight + 30;
//     const double pickerSize = 40;
//     const double pickerGap = 20;
//     final totalColors = currentFlag.colors.length;
//     final double paletteWidth =
//         totalColors * pickerSize + (totalColors - 1) * pickerGap;
//     final double paletteStartX = (canvasW - paletteWidth) / 2;

//     for (int i = 0; i < totalColors; i++) {
//       final colorVal = currentFlag.colors[i].replaceAll('#', '0xFF');
//       final col = Color(int.parse(colorVal));

//       final picker = ColorPickerComponent(
//         color: col,
//         position:
//             Vector2(paletteStartX + i * (pickerSize + pickerGap), paletteY),
//         isSelected: i == 0,
//         onSelect: (sel) => selectedColor = sel,
//       );

//       if (i == 0) selectedColor = col;

//       add(picker);
//       flagUIComponents.add(picker);
//     }

//     // ✅ Hint button
//     hintButton = ButtonComponent(
//       anchor: Anchor.topCenter,
//       position: Vector2(canvasW / 2, paletteY + pickerSize + 60),
//       onPressed: () {
//         for (final seg in segmentComponents) {
//           seg.showHintTemporarily();
//         }
//       },
//       button: RectangleComponent(
//         size: Vector2(160, 40),
//         paint: Paint()..color = Colors.green,
//       ),
//       children: [
//         TextComponent(
//           text: 'Show Hint',
//           anchor: Anchor.center,
//           position: Vector2(80, 20),
//           textRenderer: TextPaint(
//             style: const TextStyle(
//               fontSize: 16,
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//       ],
//     );
//     add(hintButton);
//     flagUIComponents.add(hintButton);

//     progressBar.start();
//   }

//   void checkFlagCompleted() {
//     if (gameOver) return;

//     if (segmentComponents.every((c) => c.isCorrect())) {
//       gameOver = true;
//       progressBar.stop();

//       showMessage("You are right", Colors.green,
//           position: Vector2(size.x / 2, progressBar.position.y + 90));

//       Future.delayed(const Duration(seconds: 2), () {
//         currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
//         loadFlag(currentFlagIndex);
//       });
//     }
//   }

//   void onTimeUp() {
//     if (gameOver) return;
//     gameOver = true;
//     progressBar.stop();

//     add(FeedbackOverlay(
//       size: size,
//       spritePath: null,
//       message: "Time's up!",
//       onPlayAgain: () {
//         loadFlag(currentFlagIndex);
//       },
//       onNEXT: () {
//         currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
//         loadFlag(currentFlagIndex);
//       },
//     ));
//   }

//   void showMessage(String text, Color color, {required Vector2 position}) {
//     messageText?.removeFromParent();
//     messageText = TextComponent(
//       text: text,
//       anchor: Anchor.center,
//       position: position,
//       textRenderer: TextPaint(
//         style: TextStyle(
//           fontSize: 36,
//           fontWeight: FontWeight.bold,
//           color: color,
//         ),
//       ),
//     );
//     add(messageText!);
//   }
// }

// extension on ReadOnlyOrderedSet<Component> {
//   void clear() {} // No-op, kept in case something depends on it
// }



// import 'dart:convert';
// import 'package:flame/components.dart';
// import 'package:flame/events.dart';
// import 'package:flame/game.dart';
// import 'package:flame/input.dart';
// import 'package:flame/text.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:focus_fun_app/Gamescreens/flagGame/buttion.dart';
// import 'package:focus_fun_app/Gamescreens/flagGame/progressbar.dart';
// import 'package:focus_fun_app/screens/homepage.dart';
// import 'package:focus_fun_app/screens/timer_screen.dart';
// import 'package:ordered_set/read_only_ordered_set.dart';

// import 'flag_moduel.dart';
// import 'color_piker.dart';
// import 'segement.dart';

// class FlagGame extends FlameGame with TapCallbacks {
//   List<FlagData> allFlags = [];
//   int currentFlagIndex = 0;
//   late FlagData currentFlag;

//   Color selectedColor = const Color(0xFFCCCCCC);
//   List<SegmentComponent> segmentComponents = [];
//   final List<Component> flagUIComponents = [];

//   TextComponent? countryLabel;
//   TextComponent? messageText;
//   late ButtonComponent hintButton;
//   late ProgressBar progressBar;

//   bool gameOver = false;
//   bool get isInteractive => !gameOver;

//   num get flagH => size.y * 0.2;

//   late SpriteComponent flagImage; // Use SpriteComponent instead of ImageComponent

//   @override
//   Future<void> onLoad() async {

    
//     await super.onLoad();

//      final double height = 60;

//      final Vector2 barSize = Vector2( size.x, height);

//      final textTitleSprite = await loadSprite('flag_title.png');

// // Centered position in the white bar
// final centerX = (size.x / 2) - 64; // assuming image width is 128
// final centerY = 14.0; // same vertical padding as buttons

// final textTitle = SpriteComponent(
//   sprite: textTitleSprite,
//   position: Vector2(centerX, centerY),
//   size: Vector2(128, 32), // adjust this to match your image size
//   priority: 2,
// );

// // Add the title image
// add(textTitle);

//     // Simulated gradient using two rectangles
//     final backgroundTop = RectangleComponent(
//       size: barSize,
//       position: Vector2.zero(),
//       paint: Paint()..color = const Color(0xFFF9F9F9),
//       priority: 1,
//     );

//     final bottomShadow = RectangleComponent(
//       size: Vector2(barSize.x, 4),
//       position: Vector2(0, height),
//       paint: Paint()..color = Colors.black.withOpacity(0.1),
//       priority: 0,
//     );

//     addAll([backgroundTop, bottomShadow]);

//     // Load icon sprites
//     final backSprite = await loadSprite('arrow_back.png');
//     final resetSprite = await loadSprite('reset.png');

//     // Back button
//    final  backButton = ButtonComponent(
//     button: TappableSprite(sprite: backSprite, size:Vector2(32, 32), 
//     onPressed: () async{
//             print('Back button tapped');
//             // Handle navigation (or pause and pop screen externally)
//           Navigator.push(navigatorKey.currentContext!, MaterialPageRoute(builder: (context) => Homepage(),));
//           },
    
//     ),
      
      
//       position: Vector2(10, 14), // Padding
//       priority: 2,
//       size: Vector2(32, 32),
          
//         );
      
   

//     // Reset button
//    final resetButton = ButtonComponent(


//     button: TappableSprite(sprite: resetSprite, size: Vector2(32, 32),
//     onPressed: () async {
//     print("Reset button tapped");
//       overlays.add('SettingsOverlay');
      
//     //progressController.resetProgress();
  
//     // onBackToHome();
//     // await  loadCurrentGame();
//     // resetGame();
//   },
    
//     ),
 
//   position: Vector2(size.x - 42, 14),
//   size: Vector2(32, 32),
//   priority: 2,
  
  
// );
//  add(backButton);
// add(resetButton);
    
//     add(RectangleComponent(
//       size: size,
//       paint: Paint()..color = const Color.fromARGB(255, 194, 143, 89),
//       priority: -1,
//     ));

//     await _loadFlagData();

//     progressBar = ProgressBar(width: size.x * 0.6, height: 20, maxTime: 10)
//       ..onTimeUp = onTimeUp;

//     loadFlag(currentFlagIndex);
//   }

//   Future<void> _loadFlagData() async {
//     final jsonString = await rootBundle.loadString('assets/flags.json');
//     final jsonData = jsonDecode(jsonString) as List;
//     allFlags = jsonData.map((e) => FlagData.fromJson(e)).toList();
//   }

//   Future<void> loadFlag(int index) async {
//     // ✅ Remove previous flag components
//     for (final c in flagUIComponents) {
//       c.removeFromParent();
//     }
//     flagUIComponents.clear();
//     segmentComponents.clear();

//     currentFlag = allFlags[index];
//     gameOver = false;
//     selectedColor = const Color(0xFFCCCCCC);
//     messageText?.removeFromParent();

//     final canvasW = size.x;
//     final canvasH = size.y;

//     // ✅ Country name label
//     if (countryLabel == null) {
//       countryLabel = TextComponent(
//         text: currentFlag.country,
//         anchor: Anchor.topCenter,
//         position: Vector2(canvasW / 2, 60),
//         textRenderer: TextPaint(
//           style: const TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: Colors.black,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ),
//       );
//       add(countryLabel!);
//     } else {
//       countryLabel!
//         ..text = currentFlag.country
//         ..position = Vector2(canvasW / 2, 60);
//     }

//     // ✅ Progress bar
//     progressBar.position = Vector2((canvasW - progressBar.width) / 2, 100);
//     add(progressBar);
//     flagUIComponents.add(progressBar);

//     //  Gap between progress bar and flag image
//     const double imageGap = 20;



//     // ✅ **Flag image loading**
//     // **Adjusting the image size**
//     // Set the fixed size for the flag image
//     final fixedWidth = 150.0;
//     final fixedHeight = 150.0;

//     // Load and display flag image
//     final imagePath = currentFlag.image ?? '';
//     final image = await images.load(imagePath);

//     flagImage = SpriteComponent.fromImage(image)
//       ..size = Vector2(fixedWidth, fixedHeight) // Set the fixed width and height
//       ..position = Vector2((canvasW - fixedWidth) / 2, progressBar.position.y + progressBar.height + imageGap);

//     add(flagImage);
//     flagUIComponents.add(flagImage);

//     // Flag positioning
//     const double topReserved = 150;
//     const double bottomReserved = 180;
//     final double flagHeight = size.y * 0.2;
//     final double availableHeight = canvasH - topReserved - bottomReserved;
//     final double flagY = topReserved + (availableHeight - flagHeight) / 2;
//     const double segmentWidth = 50;
//     final totalFlagWidth = segmentWidth * currentFlag.segments.length;
//     final double flagX = (canvasW - totalFlagWidth) / 2;

//     // ✅ Flag segments
//     for (int i = 0; i < currentFlag.segments.length; i++) {
//       final seg = currentFlag.segments[i];
//       final colorValue = currentFlag.colors[i].replaceAll('#', '0xFF');
//       final correct = Color(int.parse(colorValue));

//       final comp = SegmentComponent(
//         segment: seg,
//         correctColor: correct,
//         initialColor: const Color(0xFFCCCCCC),
//         logoPath: null,
//         onColorFill: () => selectedColor,
//         onTapCallback: checkFlagCompleted,
//       )..position += Vector2(flagX, flagY);

//       segmentComponents.add(comp);
//       flagUIComponents.add(comp);
//       add(comp);
//     }

//     // ✅ Color pickers
//     final paletteY = flagY + flagHeight + 30;
//     const double pickerSize = 40;
//     const double pickerGap = 20;
//     final totalColors = currentFlag.colors.length;
//     final double paletteWidth =
//         totalColors * pickerSize + (totalColors - 1) * pickerGap;
//     final double paletteStartX = (canvasW - paletteWidth) / 2;

//     for (int i = 0; i < totalColors; i++) {
//       final colorVal = currentFlag.colors[i].replaceAll('#', '0xFF');
//       final col = Color(int.parse(colorVal));

//       final picker = ColorPickerComponent(
//         color: col,
//         position:
//             Vector2(paletteStartX + i * (pickerSize + pickerGap), paletteY),
//         isSelected: i == 0,
//         onSelect: (sel) => selectedColor = sel,
//       );

//       if (i == 0) selectedColor = col;

//       add(picker);
//       flagUIComponents.add(picker);
//     }

    
    

//     progressBar.start();
//   }

//   void checkFlagCompleted() {
//     if (gameOver) return;

//     // Check if all segments have been filled with the correct color
//     if (segmentComponents.every((c) => c.isCorrect())) {
//       gameOver = true;
//       progressBar.stop();

//       // Hide the flag image
//       flagImage.removeFromParent();

//       // Show the success message
//       showMessage("You are right", Colors.green, position: Vector2(size.x / 2, progressBar.position.y + 90));

//       // Wait for a short delay before moving to the next flag
//       Future.delayed(const Duration(seconds: 2), () {
//         currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
//         loadFlag(currentFlagIndex);
//       });
//     }
//   }

//   void onTimeUp() {
//     if (gameOver) return;
//     gameOver = true;
//     progressBar.stop();

//     add(FeedbackOverlay(
//       size: size,
//       spritePath: null,
//       message: "Time's up!",
//       onPlayAgain: () {
//         loadFlag(currentFlagIndex);
//       },
//       onNEXT: () {
//         currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
//         loadFlag(currentFlagIndex);
//       },
//     ));
//   }

//   void showMessage(String text, Color color, {required Vector2 position}) {
//     messageText?.removeFromParent();
//     messageText = TextComponent(
//       text: text,
//       anchor: Anchor.center,
//       position: position,
//       textRenderer: TextPaint(
//         style: TextStyle(
//           fontSize: 36,
//           fontWeight: FontWeight.bold,
//           color: color,
//         ),
//       ),
//     );
//     add(messageText!);
//   }
// }

// extension on ReadOnlyOrderedSet<Component> {
//  // No-op, kept in case something depends on it
// }
// class TappableSprite extends SpriteComponent with TapCallbacks {
//    final VoidCallback onPressed;

//   TappableSprite({
//     required super.sprite,
    
//     required super.size,
    
//     required this.onPressed,
//     super.priority,
    
//   });

//   @override
//   void onTapDown(TapDownEvent event) {
//     print('Back button tapped');
//     onPressed(); // Trigger your callback
//   }
 
// }

import 'dart:convert';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flame/text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:focus_fun_app/Gamescreens/flagGame/buttion.dart';
import 'package:focus_fun_app/Gamescreens/flagGame/progressbar.dart';
import 'package:ordered_set/read_only_ordered_set.dart';

import 'flag_moduel.dart';
import 'color_piker.dart';
import 'segement.dart';

class FlagGame extends FlameGame with TapCallbacks {
  List<FlagData> allFlags = [];
  int currentFlagIndex = 0;
  late FlagData currentFlag;
late Sprite gearSprite;
  Color selectedColor = const Color(0xFFCCCCCC);
  List<SegmentComponent> segmentComponents = [];
  final List<Component> flagUIComponents = [];

  TextComponent? countryLabel;
  TextComponent? messageText;
  late ProgressBar progressBar;
  late SpriteComponent flagImage;

  bool gameOver = false;
  bool isPaused = false;
  bool soundOn = true;

  final VoidCallback onBack;

  FlagGame({required this.onBack});

  bool get isInteractive => !gameOver && !isPaused;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
     gearSprite = await loadSprite('gear.png');
    add(RectangleComponent(
      size: size,
      paint: Paint()..color = const Color(0xFFFFF0E0),
      priority: -1,
    ));

    // Title
    final title = TextComponent(
      text: 'Flag Game',
      anchor: Anchor.topCenter,
      position: Vector2(size.x / 2, 20),
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
    );
    add(title);

    // Back button
    final backButton = ButtonComponent(
      position: Vector2(20, 20),
      size: Vector2(40, 40),
      button: RectangleComponent(
        size: Vector2(40, 40),
        paint: Paint()..color = Colors.black,
        children: [
          TextComponent(
            text: '<',
            anchor: Anchor.center,
            position: Vector2(20, 20),
            textRenderer: TextPaint(
              style: const TextStyle(fontSize: 24, color: Colors.white),
            ),
          )
        ],
      ),
      onPressed: onBack,
    );
    add(backButton);

    // Settings icon (top-right)
     // Settings button with sprite icon
    final settingsButton = ButtonComponent(
      position: Vector2(size.x - 60, 20),
      size: Vector2(40, 40),
      button: RectangleComponent(
        size: Vector2(40, 40),
        paint: Paint()..color = Colors.blueGrey,
      ),
      onPressed: openSettings,
    );

    final icon = SpriteComponent(
      sprite: gearSprite,
      size: Vector2(24, 24),
      position: Vector2(20, 20), // center inside 40x40 button
      anchor: Anchor.center,
    );

    settingsButton.add(icon);
    add(settingsButton);

    await _loadFlagData();

    progressBar = ProgressBar(width: size.x * 0.6, height: 20, maxTime: 10)
      ..onTimeUp = onTimeUp;

    loadFlag(currentFlagIndex);
  }

  Future<void> _loadFlagData() async {
    final jsonString = await rootBundle.loadString('assets/flags.json');
    final jsonData = jsonDecode(jsonString) as List;
    allFlags = jsonData.map((e) => FlagData.fromJson(e)).toList();
  }

  Future<void> loadFlag(int index) async {
    for (final c in flagUIComponents) {
      c.removeFromParent();
    }
    flagUIComponents.clear();
    segmentComponents.clear();

    currentFlag = allFlags[index];
    gameOver = false;
    isPaused = false;
    selectedColor = const Color(0xFFCCCCCC);
    messageText?.removeFromParent();

    final canvasW = size.x;
    final canvasH = size.y;
    // Country name label (with gap below title)
   final double nameY = 60;  // use the same Y position always

if (countryLabel == null) {
  countryLabel = TextComponent(
    text: currentFlag.country,
    anchor: Anchor.topCenter,
    position: Vector2(canvasW / 2, nameY),
    textRenderer: TextPaint(
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black,
        overflow: TextOverflow.ellipsis,
      ),
    ),
  );
  add(countryLabel!);
} else {
  countryLabel!
    ..text = currentFlag.country
    ..position = Vector2(canvasW / 2, nameY);
}

    // Progress bar
    progressBar.position = Vector2((canvasW - progressBar.width) / 2, 100);
    add(progressBar);
    flagUIComponents.add(progressBar);

    // Flag image
    const double imageGap = 20;
    final fixedWidth = 150.0;
    final fixedHeight = 150.0;
    final imagePath = currentFlag.image ?? '';
    final image = await images.load(imagePath);
    flagImage = SpriteComponent.fromImage(image)
      ..size = Vector2(fixedWidth, fixedHeight)
      ..position = Vector2((canvasW - fixedWidth) / 2, progressBar.position.y + progressBar.height + imageGap);
    add(flagImage);
    flagUIComponents.add(flagImage);

    // Segments
    const double topReserved = 150;
    const double bottomReserved = 180;
    final double flagHeight = size.y * 0.2;
    final double availableHeight = canvasH - topReserved - bottomReserved;
    final double flagY = topReserved + (availableHeight - flagHeight) / 2;
    const double segmentWidth = 50;
    final totalFlagWidth = segmentWidth * currentFlag.segments.length;
    final double flagX = (canvasW - totalFlagWidth) / 2;

    for (int i = 0; i < currentFlag.segments.length; i++) {
      final seg = currentFlag.segments[i];
      final colorValue = currentFlag.colors[i].replaceAll('#', '0xFF');
      final correct = Color(int.parse(colorValue));

      final comp = SegmentComponent(
        segment: seg,
        correctColor: correct,
        initialColor: const Color(0xFFCCCCCC),
        logoPath: null,
        onColorFill: () => selectedColor,
        onTapCallback: checkFlagCompleted,
      )..position += Vector2(flagX, flagY);

      segmentComponents.add(comp);
      flagUIComponents.add(comp);
      add(comp);
    }

    // Color pickers
    final paletteY = flagY + flagHeight + 30;
    const double pickerSize = 40;
    const double pickerGap = 20;
    final totalColors = currentFlag.colors.length;
    final double paletteWidth = totalColors * pickerSize + (totalColors - 1) * pickerGap;
    final double paletteStartX = (canvasW - paletteWidth) / 2;

    for (int i = 0; i < totalColors; i++) {
      final colorVal = currentFlag.colors[i].replaceAll('#', '0xFF');
      final col = Color(int.parse(colorVal));

      final picker = ColorPickerComponent(
        color: col,
        position: Vector2(paletteStartX + i * (pickerSize + pickerGap), paletteY),
        isSelected: i == 0,
        onSelect: (sel) => selectedColor = sel,
      );

      if (i == 0) selectedColor = col;

      add(picker);
      flagUIComponents.add(picker);
    }

    progressBar.start();
  }

  void checkFlagCompleted() {
    if (!isInteractive) return;

    if (segmentComponents.every((c) => c.isCorrect())) {
      gameOver = true;
      progressBar.stop();
      flagImage.removeFromParent();

      showMessage("You are right", Colors.green, position: Vector2(size.x / 2, progressBar.position.y + 90));

      Future.delayed(const Duration(seconds: 2), () {
        currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
        loadFlag(currentFlagIndex);
      });
    }
  }

  void onTimeUp() {
    if (!isInteractive) return;
    gameOver = true;
    progressBar.stop();

    add(FeedbackOverlay(
      size: size,
      spritePath: null,
      message: "Time's up!",
      onPlayAgain: () {
               loadFlag(currentFlagIndex);
      },
      onNEXT: () {
        currentFlagIndex = (currentFlagIndex + 1) % allFlags.length;
        loadFlag(currentFlagIndex);
      },
    ));
  }

  void showMessage(String text, Color color, {required Vector2 position}) {
    messageText?.removeFromParent();
    messageText = TextComponent(
      text: text,
      anchor: Anchor.center,
      position: position,
      textRenderer: TextPaint(
        style: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
    add(messageText!);
  }

  void openSettings() {

    pauseEngine();
    overlays.add('SettingsOverlay');
    // if (isPaused) return;

    // isPaused = true;
    // progressBar.stop();

    // final overlayBg = RectangleComponent(
    //   size: size,
    //   paint: Paint()..color = const Color(0xAA000000),
    //   priority: 10,
    // );

    // final boxWidth = 250.0;
    // final boxHeight = 180.0;
    // final box = RectangleComponent(
    //   size: Vector2(boxWidth, boxHeight),
    //   position: Vector2((size.x - boxWidth) / 2, (size.y - boxHeight) / 2),
    //   paint: Paint()..color = Colors.white,
    //   priority: 11,
    // );

    // final soundText = TextComponent(
    //   text: soundOn ? '🔊 Sound On' : '🔇 Sound Off',
    //   anchor: Anchor.center,
    //   position: Vector2(size.x / 2, size.y / 2 - 40),
    //   textRenderer: TextPaint(
    //     style: const TextStyle(fontSize: 20, color: Colors.black),
    //   ),
    //   priority: 12,
    // );

    // final soundButton = ButtonComponent(
    //   position: Vector2((size.x - 140) / 2, size.y / 2 - 60),
    //   size: Vector2(140, 30),
    //   priority: 12,
    //   button: RectangleComponent(
    //     size: Vector2(140, 30),
    //     paint: Paint()..color = Colors.blue,
    //   ),
    //   onPressed: () {
    //     soundOn = !soundOn;
    //     soundText.text = soundOn ? '🔊 Sound On' : '🔇 Sound Off';
    //   },
    // );

    // final resetButton = ButtonComponent(
    //   position: Vector2((size.x - 140) / 2, size.y / 2),
    //   size: Vector2(140, 30),
    //   priority: 12,
    //   button: RectangleComponent(
    //     size: Vector2(140, 30),
    //     paint: Paint()..color = Colors.red,
    //     children: [
    //       TextComponent(
    //         text: '🔄 Reset',
    //         anchor: Anchor.center,
    //         position: Vector2(70, 15),
    //         textRenderer: TextPaint(
    //           style: const TextStyle(fontSize: 18, color: Colors.white),
    //         ),
    //       )
    //     ],
    //   ),
    //   onPressed: () {
    //     closeSettings();
    //     loadFlag(currentFlagIndex);
    //   },
    // );

    // final closeButton = ButtonComponent(
    //   position: Vector2((size.x - 140) / 2, size.y / 2 + 50),
    //   size: Vector2(140, 30),
    //   priority: 12,
    //   button: RectangleComponent(
    //     size: Vector2(140, 30),
    //     paint: Paint()..color = Colors.green,
    //     children: [
    //       TextComponent(
    //         text: '✖ Close',
    //         anchor: Anchor.center,
    //         position: Vector2(70, 15),
    //         textRenderer: TextPaint(
    //           style: const TextStyle(fontSize: 18, color: Colors.white),
    //         ),
    //       )
    //     ],
    //   ),
    //   onPressed: () {
    //     closeSettings();
    //   },
    // );

    // addAll([overlayBg, box, soundButton, soundText, resetButton, closeButton]);
  }

  void closeSettings() {
    isPaused = false;
    progressBar.resume();

    // Remove all UI with priority >= 10 (overlay components)
    children.where((c) => c.priority >= 10).toList().forEach((c) {
      c.removeFromParent();
    });
  }
}

// Dummy extension as per original
extension on ReadOnlyOrderedSet<Component> {
  void clear() {}
}