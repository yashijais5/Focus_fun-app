import 'package:flutter/material.dart';
import '/Routes/route.dart';


import 'package:flutter_spinkit/flutter_spinkit.dart';


void showLoaderAndNavigateByRoute(BuildContext context, String routeName, {Duration duration = const Duration(milliseconds: 1500)}) {
  final builder = AppRoutes.routes[routeName];

  if (builder != null) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );

    Future.delayed(duration, () {
      Navigator.of(context).pop(); 
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => builder(context)),
      );
    });
  } else {
    print("Route $routeName not found");
  }
}

void showLoaderAndNavigateByRoute1(
  BuildContext context,
  String routeName, {
  Duration duration = const Duration(milliseconds: 1500),
  bool removeAllPreviousRoutes = false,
}) {
  final builder = AppRoutes.routes[routeName];

  if (builder != null) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      return const Center(
        child: SpinKitWave(
          color: Colors.white10, // You can change the color
          size: 50.0,
        ),
      );
    },
  );


    Future.delayed(duration, () {
      Navigator.of(context).pop(); // Remove loader

      if (removeAllPreviousRoutes) {
        // Remove all previous routes
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => builder(context)),
          (route) => false,
        );
      } else {
        // Replace current screen only
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => builder(context)),
        );
      }
    });
  } else {
    print("Route $routeName not found");
  }
}
