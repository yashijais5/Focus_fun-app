import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
//import 'package:task_1/screens/question0.dart';
//import 'package:task_1/screens/question0.dart';
import '../Routes/loader.dart';
import '../Routes/route.dart';
//import 'package:task_1/screens/signup_screen.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _model = LoginScreenModel(); 

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }
  Future<UserCredential?> loginWithGoogle() async {
  try {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) {
      print("❌ Login cancelled by user.");
      return null;
    }

    final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);

    print("✅ User logged in: ${userCredential.user?.displayName}");
    return userCredential;
  } catch (e) {
    print("❌ Login error: $e");
    return null;
  }
}

void handleLogin() async {
  final userCredential = await loginWithGoogle();
  if (userCredential != null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Logged in as ${userCredential.user?.displayName}")),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Login failed.")),
    );
  }
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCEBD5),
      resizeToAvoidBottomInset: true, // Allow resizing when keyboard appears
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom:
                MediaQuery.of(context).viewInsets.bottom, // Adjust for keyboard
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  'assets/images/img16.png',
                  fit: BoxFit.cover,
                ),
              ),
              Align(
                alignment: const Alignment(-0.04, -0.74),
                child: Container(
                  width: 350,
                  padding: const EdgeInsets.only(top: 15),
                  decoration: const BoxDecoration(color: Color(0xFFFCEBD5)),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(height: 25),
                        Text(
                          'LOG IN',
                          style: GoogleFonts.oswald(
                            fontSize: 34,
                            color: const Color(0xFAED637A),
                            shadows: const [
                              Shadow(
                                color: Colors.black,
                                offset: Offset(3.0, 2.0),
                                blurRadius: 0.2,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 45),
                        // Mobile/Email Field
                        SizedBox(
                          width: 345,
                          child: TextFormField(
                            controller: _model.mobileEmailController,
                            autofocus: false,
                            autofillHints: const [
                              AutofillHints.email,
                              AutofillHints.telephoneNumber,
                            ],
                            decoration: InputDecoration(
                              isDense: false,
                              labelText: 'Mobile/Email',
                              labelStyle: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey[800],
                              ),
                              hintText: 'Enter mobile or email',
                              hintStyle: GoogleFonts.inter( 
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey[600],
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.black87,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.blue,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.redAccent,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.redAccent,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                            cursorColor: Colors.black87,
                            validator: _model.validateMobileEmail,
                          ),
                        ),
                        const SizedBox(height: 23),
                        // Password Field
                        SizedBox(
                          width: 345,
                          child: TextFormField(
                            controller: _model.passwordController,
                            autofocus: false,
                            textInputAction: TextInputAction.done,
                            obscureText: !_model.isPasswordVisible,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              hintText: 'Enter your password',
                              labelStyle: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey[800],
                              ),
                              hintStyle: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.grey[600],
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.black87,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.blue,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.redAccent,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                  color: Colors.redAccent,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              filled: true,
                              fillColor: Colors.grey[200],
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _model.isPasswordVisible
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  size: 20,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _model.togglePasswordVisibility();
                                  });
                                },
                              ),
                            ),
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                            cursorColor: Colors.black87,
                            validator: _model.validatePassword,
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Login Button
                        SizedBox(
                          width: 345,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                showLoaderAndNavigateByRoute1(
                                  context,
                                  AppRoutes.question0,
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF0AF20),
                              foregroundColor: Theme.of(context).primaryColor,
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

                        ElevatedButton.icon(
  onPressed: () async {
    final userCredential = await loginWithGoogle();
    if (userCredential != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signed in as ${userCredential.user?.displayName}")),
       
      );
      showLoaderAndNavigateByRoute1(context, AppRoutes.question0);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Google Sign-In failed")),
      );
    }
  },
  
  label: const Text('Sign in with Google'),
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: Colors.black,
    elevation: 2,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
  ),
),
                        const SizedBox(height: 28),
                        // Signup Button
                        ElevatedButton(
                          onPressed: () {
                            showLoaderAndNavigateByRoute1(
                              context,
                              AppRoutes.signup,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).primaryColor,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Signup',
                            style: GoogleFonts.inter(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ), // Extra padding at the bottom
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class LoginScreenModel {
  final TextEditingController mobileEmailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  void togglePasswordVisibility() {
    isPasswordVisible = !isPasswordVisible;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible = !isConfirmPasswordVisible;
  }

  String? validateMobileEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a mobile number or email';
    }
    // Basic email or mobile number validation
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value) &&
        !RegExp(r'^\d{10}$').hasMatch(value)) {
      return 'Please enter a valid mobile number or email';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter a password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  String? validateConfirmPassword(String? value, BuildContext context) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password';
    }
    if (value != passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  String? validateAge(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your age';
    }
    final age = int.tryParse(value);
    if (age == null || age < 13 || age > 120) {
      return 'Please enter a valid age (13-120)';
    }
    return null;
  }

  void dispose() {
    mobileEmailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    ageController.dispose();
  }
}
