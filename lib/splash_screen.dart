// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'dart:async';

// import '/Routes/loader.dart';
// import '/Routes/route.dart';

// class SplashScreen extends StatefulWidget {
//   @override
//   _SplashScreenState createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   static const platform = MethodChannel("com.adsservice.focusfun");

//   @override
//   void initState() {
//     super.initState();
//     _checkPermissionsAndNavigate();
//   }

//   Future<void> _checkPermissionsAndNavigate() async {
//     try {
//       bool granted = await platform.invokeMethod('checkAndRequestPermissions');

//       if (granted) {
//         await Future.delayed(Duration(seconds: 2));
//         showLoaderAndNavigateByRoute1(context, AppRoutes.welcome);
//       } else {
//         _showPermissionDialog(); // keep user on splash
//       }
//     } on PlatformException catch (e) {
//       print("Failed to check permissions: '${e.message}'.");
//     }
//   }

//   void _showPermissionDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (_) => AlertDialog(
//         title: Text("Permissions Required"),
//         content: Text(
//             "To use this app, you must grant 'Appear on top' and 'Alarm' permissions."),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//               _checkPermissionsAndNavigate(); // re-check after user tries
//             },
//             child: Text("Retry"),
//           )
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SizedBox.expand(
//         child: Image.asset(
//           'assets/images/splash_img.png',
//           fit: BoxFit.cover,
//         ),
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'dart:async';

// import '/Routes/loader.dart';
// import '/Routes/route.dart';

// class SplashScreen extends StatefulWidget {
//   @override
//   _SplashScreenState createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   static const platform = MethodChannel("com.adsservice.focusfun");

//   @override
//   void initState() {
//     super.initState();
//     _checkPermissionsAndNavigate();
//   }

//   Future<void> _checkPermissionsAndNavigate() async {
//     try {
//       // Ask native Android to check & request permission
//       final bool granted = await platform.invokeMethod("checkAndRequestPermissions");

//       if (granted) {
//         await Future.delayed(Duration(seconds: 2));
//         showLoaderAndNavigateByRoute1(context, AppRoutes.welcome);
//       } else {
//         _showPermissionDialog();
//       }
//     } on PlatformException catch (e) {
//       print("Permission check failed: '${e.message}'.");
//     }
//   }

//   void _showPermissionDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (_) => AlertDialog(
//         title: Text("Permissions Required"),
//         content: Text(
//           "This app requires 'Appear on top' and 'Alarm' permissions to function properly.",
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//               _checkPermissionsAndNavigate(); // Retry after dialog
//             },
//             child: Text("Retry"),
//           )
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SizedBox.expand(
//         child: Image.asset(
//           'assets/images/splash_img.png',
//           fit: BoxFit.cover,
//         ),
//       ),
//     );
//   }
// }





import 'package:flutter/material.dart';
//import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

import '/Routes/loader.dart';
import '/Routes/route.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }

  Future<void> _navigate() async {
    

    await Future.delayed(Duration(seconds: 2)); 

   
      showLoaderAndNavigateByRoute1(context, AppRoutes.welcome);
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Image.asset(
          'assets/images/splash_img.png',
          fit: BoxFit.cover,
        ),
      )
    );
  }
}