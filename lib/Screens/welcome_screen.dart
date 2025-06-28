import 'package:flutter/material.dart';
import 'package:focus_fun_app/Screens/login_screen.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:myapp/screens/login_screen.dart';
//import 'package:myapp/screens/signup_screen.dart';
//import 'package:task_1/screens/login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCEBD5),
      body: SafeArea(
        child: Stack(
          children: [

            Positioned.fill(
            child: Image.asset(
              'assets/images/img16.png',
              fit: BoxFit.cover,
            ),
          ),
            // Align(
            //   alignment: AlignmentDirectional(0, 1.17),
            //   child: ClipRRect(
            //     borderRadius: BorderRadius.circular(8),
            //     child: Image.network(
            //       'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/task1-b2c30u/assets/6oqyayvztoed/create_an_image_simi.png',
            //       width: 390,
            //       height: 250,
            //       fit: BoxFit.cover,
            //       alignment: Alignment(0, 1),
            //     ),
            //   ),
            // ),
            Align(
              alignment: AlignmentDirectional(0.07, -0.39),
              child: Container(
                width: 335.5,
                height: 517.5,
                decoration: BoxDecoration(),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0, -1),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 20),
                        child: Text(
                          'FOCUS FUN FOR KIDS',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.interTight(
                            fontSize:
                                36, // Adjust based on FlutterFlow's displayMedium
                            fontWeight:
                                FontWeight
                                    .w400, // Replace if you need bold, etc.
                            fontStyle: FontStyle.normal, // Or FontStyle.italic
                            color: Color(0xFFF0AF20),
                            letterSpacing: 1.5,
                            shadows: [
                              Shadow(
                                color:
                                    Colors
                                        .black, // Replace with your desired shadow color
                                offset: Offset(4.0, 3.0),
                                blurRadius: 0.1,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(0, 0),
                      child: Text(
                        'Finally, Math that\'s',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.interTight(
                          fontSize: 29,
                          fontWeight:
                              FontWeight
                                  .w500, // Adjust if needed (e.g., FontWeight.w600)
                          fontStyle: FontStyle.normal, // Or FontStyle.italic
                          letterSpacing: 0.0,
                          height: 3.0, // This is equivalent to `lineHeight: 3`
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(0, 0),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 75),
                        child: SelectionArea(
                          child: AnimatedDefaultTextStyle(
                            style: GoogleFonts.interTight(
                              fontSize:
                                  24, // adjust based on your `headlineMedium` size
                              fontWeight:
                                  FontWeight
                                      .w600, // adjust as per `headlineMedium`
                              fontStyle: FontStyle.italic,
                              color: Color(0xFAED637A),
                              letterSpacing: 1,
                              shadows: [
                                Shadow(
                                  color:
                                      Theme.of(
                                        context,
                                      ).textTheme.headlineMedium!.color ??
                                      Colors.black,
                                  offset: Offset(3.0, 3.0),
                                  blurRadius: 0.2,
                                ),
                              ],
                            ),
                            duration: Duration(milliseconds: 600),
                            curve: Curves.easeIn,
                            child: Text(
                              'ACTUALLY FUN',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(0, 1),
                      child: SizedBox(
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                            ); // Replace with your route
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFF0AF20),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                              side: BorderSide(color: Color(0xFFF0AF20)),
                            ),
                          ),
                          child: Text(
                            "Let's Go",
                            style: GoogleFonts.interTight(
                              fontSize: 20, // adjust if needed
                              fontWeight:
                                  FontWeight.w600, // adjust to match titleLarge
                              fontStyle: FontStyle.normal,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
