import 'package:flutter/material.dart';
import 'package:focus_fun_app/Routes/route.dart';

// void showLoaderAndNavigate(BuildContext context, Widget destination, {Duration duration = const Duration(seconds: 2)}) {
//   // Show loading dialog
//   showDialog(
//     context: context,
//     barrierDismissible: false,
//     builder: (BuildContext dialogContext) {
//       return const Center(
//         child: CircularProgressIndicator(),
//       );
//     },
//   );

//   // Wait for the specified duration, then navigate
//   Future.delayed(duration, () {
//     // Close the dialog
//     Navigator.of(context).pop();
//     // Navigate to the destination screen
//     Navigator.push(
//       context,
//       MaterialPageRoute(builder: (context) => destination),
//     );
//   });
// }
void showLoaderAndNavigateByRoute(BuildContext context, String routeName, {Duration duration = const Duration(seconds: 2)}) {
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
      Navigator.of(context).pop(); // remove loader
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => builder(context)),
      );
    });
  } else {
    print("Route $routeName not found");
  }
}