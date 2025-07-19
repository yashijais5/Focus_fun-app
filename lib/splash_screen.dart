import 'package:flutter/material.dart';
//import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';

import 'package:task_1/Routes/loader.dart';
import 'package:task_1/Routes/route.dart';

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
    // SharedPreferences prefs = await SharedPreferences.getInstance();
    // bool isFirstTime = prefs.getBool('isFirstTime') ?? true;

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