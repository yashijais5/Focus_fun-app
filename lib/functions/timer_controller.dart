// import 'package:flutter/services.dart';

// class AppController {
//   static const platform = MethodChannel("app.channel.restart");

//   static Future<void> restartApp({String route = "/home"}) async {
//     await platform.invokeMethod("scheduleRestart", {"route": route});
//      //await platform.invokeMethod("minimizeApp");
//   }

//   static Future<void> minimizeApp() async {
//     await platform.invokeMethod("minimizeApp");
//   }
// }
// // import 'package:flutter/material.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:task_1/app_controller.dart'; // Your controller
// // import 'package:task_1/routes.dart'; // For route names

// // ElevatedButton(
// //   onPressed: () async {
// //     final prefs = await SharedPreferences.getInstance();
// //     await prefs.setString('resume_route', AppRoutes.profile); 
// //     await AppController.minimizeApp(); // Minimize app
// //     await Future.delayed(Duration(seconds: 1));
// //     await AppController.restartApp(); // Restart app
// //   },
// //   child: Text("Restart to Profile Page"),
// // )
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
//import 'package:flutter_app_minimize_plus/flutter_app_minimize_plus.dart';
import 'package:flutter_app_minimizer_plus/flutter_app_minimizer_plus.dart';
import 'package:task_1/Routes/route.dart';

void onGameSelected(BuildContext context, String routeName) async {
  const platform = MethodChannel('com.yourcompany.reopen');

  if (AppRoutes.routes.containsKey(routeName)) {
    await platform.invokeMethod('saveGameToLaunch', {'routeName': routeName});
    await FlutterAppMinimizerPlus.minimizeApp();

    // Wait and trigger Android to reopen the app
    await Future.delayed(Duration(milliseconds: 500));
    await platform.invokeMethod('reopenApp');
  } else {
    print("Invalid route name: $routeName");
  }
}
