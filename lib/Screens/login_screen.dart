import 'package:flutter/material.dart';
import 'package:focus_fun_app/Routes/loader.dart';
import 'package:focus_fun_app/Routes/route.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _passwordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCEBD5),
      body: SafeArea(
        child: Stack(
          children: [
            Align(
              alignment: const Alignment(0, 1.17),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                   'assets/images/img13.png',
                  width: 390,
                  height: 250,
                  fit: BoxFit.cover,
                  alignment: const Alignment(0, 1),
                ),
              ),
            ),
            Align(
              alignment: const Alignment(-0.04, -0.74),
              child: Container(
                width: 350,
                padding: const EdgeInsets.only(top: 15),
                decoration: const BoxDecoration(color: Color(0xFFFCEBD5)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 25),
                    Text(
                      'LOG IN',
                      style: GoogleFonts.oswald(
                        fontSize: 34,
                        color: const Color(0xFAED637A),
                        shadows: [
                          const Shadow(
                            color: Colors.black,
                            offset: Offset(3.0, 2.0),
                            blurRadius: 0.2,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 45),

                    // Username Field
                    SizedBox(
                      width: 345,
                      child: TextField(
                        controller: _usernameController,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: 'Username',
                          hintStyle: GoogleFonts.inter(),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          suffixIcon:
                              _usernameController.text.isNotEmpty
                                  ? IconButton(
                                    icon: const Icon(Icons.clear),
                                    onPressed: () {
                                      _usernameController.clear();
                                      setState(() {});
                                    },
                                  )
                                  : null,
                        ),
                        style: GoogleFonts.inter(),
                      ),
                    ),

                    const SizedBox(height: 23),

                    // Password Field
                    SizedBox(
                      width: 345,
                      child: TextField(
                        controller: _passwordController,
                        obscureText: !_passwordVisible,
                        decoration: InputDecoration(
                          hintText: 'Password',
                          hintStyle: GoogleFonts.inter(),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _passwordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              size: 20,
                            ),
                            onPressed: () {
                              setState(() {
                                _passwordVisible = !_passwordVisible;
                              });
                            },
                          ),
                        ),
                        style: GoogleFonts.inter(),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Login Button
                    SizedBox(
                      width: 345,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          showLoaderAndNavigateByRoute(
                            context,
                            AppRoutes.question0,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF0AF20),
                          foregroundColor: Colors.black,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: const BorderSide(
                              color: Color(0xFFF0AF20),
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          'Log in',
                          style: GoogleFonts.inter(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    ElevatedButton(onPressed: () {
                          showLoaderAndNavigateByRoute(context,AppRoutes.signup);
                        }, child: Text("Signup"))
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
