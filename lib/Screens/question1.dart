import 'package:flutter/material.dart';
import 'package:focus_fun_app/Routes/loader.dart';
import 'package:focus_fun_app/Routes/route.dart';

class Question1 extends StatefulWidget {
  const Question1({super.key});

  @override
  State<Question1> createState() => _Question1State();
}

class _Question1State extends State<Question1> {
  // void _navigateToNextPage() {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => const Question2(), // Replace with actual screen
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(
              'assets/images/img16.png',
            ),
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.083),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 25),
                          child: Container(
                            width: 224,
                            height: 102,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: AssetImage(
                                   'assets/images/img14.png',
                                ),
                              ),
                            ),
                            child: const Align(
                              alignment: Alignment.topCenter,
                              child: Padding(
                                padding: EdgeInsets.only(
                                  top: 14,
                                  left: 1,
                                  right: 6,
                                ),
                                child: Text(
                                  'Nice to meet you Peter!\nHow old are you?',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 65),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                               'assets/images/img 15.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                buildAgeButton('4-6 years old'),
                buildAgeButton('7-9 years old'),
                buildAgeButton('10-12 years old'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildAgeButton(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 15),
      child: InkWell(
        onTap: () {
                          showLoaderAndNavigateByRoute(context,AppRoutes.question2);
                        },
        child: Container(
          width: double.infinity,
          height: 68,
          decoration: BoxDecoration(
            color: const Color(0xFF3C9BF2),
            boxShadow: const [
              BoxShadow(
                blurRadius: 0,
                color: Colors.black26,
                offset: Offset(4, 4),
              ),
            ],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.black26, width: 4),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
