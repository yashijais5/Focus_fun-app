import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../Routes/loader.dart';
import '../Routes/route.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _model = SignUpScreenModel();

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  // Google Sign-Up Logic (same as provided)
  Future<UserCredential?> signUpWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        print("Sign up cancelled by user");
        return null;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      if (userCredential.additionalUserInfo?.isNewUser ?? false) {
        print("✅ New user signed up successfully!");
        // Store additional user data in Firestore
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .set({
              'email': googleUser.email,
              'createdAt': FieldValue.serverTimestamp(),
            });
        showLoaderAndNavigateByRoute1(context, AppRoutes.question0);
      } else {
        print("⚠ User already exists. This is not a new sign-up.");
      }

      return userCredential;
    } catch (e) {
      print("❌ Sign up with Google failed: $e");
      return null;
    }
  }

  // Email/Password Sign-Up Logic
  Future<UserCredential?> signUpWithEmailAndPassword() async {
    if (_formKey.currentState!.validate()) {
      try {
        // Create user with email and password
        final UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
              email: _model.mobileEmailController.text.trim(),
              password: _model.passwordController.text.trim(),
            );

        // Store additional user data in Firestore
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .set({
              'email': _model.mobileEmailController.text.trim(),
              'age': int.parse(_model.ageController.text.trim()),
              'createdAt': FieldValue.serverTimestamp(),
            });

        print("✅ New user signed up successfully with email!");
        showLoaderAndNavigateByRoute1(context, AppRoutes.question0);
        return userCredential;
      } catch (e) {
        print("❌ Sign up with email failed: $e");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Sign-up failed: ${e.toString()}")),
        );
        return null;
      }
    }
    return null;
  }

  // Handle Google Sign-Up
  void handleGoogleSignUp() async {
    UserCredential? user = await signUpWithGoogle();
    if (user != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signed in as ${user.user?.email ?? 'User'}")),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Google Sign-In failed")));
    }
  }

  // Handle Email/Password Sign-Up
  void handleEmailSignUp() async {
    UserCredential? user = await signUpWithEmailAndPassword();
    if (user != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Signed up as ${user.user?.email ?? 'User'}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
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
                alignment: const AlignmentDirectional(-0.04, -0.74),
                child: Container(
                  width: 364,
                  height: 681.1,
                  decoration: const BoxDecoration(color: Color(0xFFFCEBD5)),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            0,
                            25,
                            0,
                            45,
                          ),
                          child: Text(
                            'SIGN UP',
                            style: GoogleFonts.oswald(
                              fontSize: 32,
                              fontWeight: FontWeight.w600,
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
                        ),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            0,
                            0,
                            0,
                            23,
                          ),
                          child: SizedBox(
                            width: 345,
                            child: TextFormField(
                              controller: _model.mobileEmailController,
                              autofocus: false,
                              autofillHints: const [AutofillHints.email],
                              decoration: InputDecoration(
                                isDense: false,
                                labelText: 'Email',
                                labelStyle: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey[800],
                                ),
                                hintText: 'Enter your email',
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
                        ),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            0,
                            0,
                            0,
                            23,
                          ),
                          child: SizedBox(
                            width: 345,
                            child: TextFormField(
                              controller: _model.passwordController,
                              autofocus: false,
                              textInputAction: TextInputAction.next,
                              obscureText: !_model.isPasswordVisible,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                hintText: 'Enter your password',
                                labelStyle: GoogleFonts.inter(
                                  fontSize: 16,
                                  color: Colors.grey[700],
                                ),
                                hintStyle: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: Colors.grey[500],
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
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
                                    color: Colors.red,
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
                                fillColor: Colors.grey[100],
                                suffixIcon: InkWell(
                                  onTap: () {
                                    setState(() {
                                      _model.togglePasswordVisibility();
                                    });
                                  },
                                  child: Icon(
                                    _model.isPasswordVisible
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    size: 19,
                                  ),
                                ),
                              ),
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                              cursorColor: Colors.black,
                              validator: _model.validatePassword,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            0,
                            0,
                            0,
                            23,
                          ),
                          child: SizedBox(
                            width: 345,
                            child: TextFormField(
                              controller: _model.confirmPasswordController,
                              autofocus: false,
                              textInputAction: TextInputAction.next,
                              obscureText: !_model.isConfirmPasswordVisible,
                              decoration: InputDecoration(
                                labelText: 'Confirm Password',
                                hintText: 'Confirm your password',
                                labelStyle: GoogleFonts.inter(
                                  fontSize: 16,
                                  color: Colors.grey[700],
                                ),
                                hintStyle: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: Colors.grey[500],
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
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
                                    color: Colors.red,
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
                                fillColor: Colors.grey[100],
                                suffixIcon: InkWell(
                                  onTap: () {
                                    setState(() {
                                      _model.toggleConfirmPasswordVisibility();
                                    });
                                  },
                                  child: Icon(
                                    _model.isConfirmPasswordVisible
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    size: 19,
                                  ),
                                ),
                              ),
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                              cursorColor: Colors.black,
                              validator:
                                  (value) => _model.validateConfirmPassword(
                                    value,
                                    context,
                                  ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            0,
                            0,
                            0,
                            30,
                          ),
                          child: SizedBox(
                            width: 345,
                            child: TextFormField(
                              controller: _model.ageController,
                              autofocus: false,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Age',
                                hintText: 'Enter your age',
                                labelStyle: GoogleFonts.inter(
                                  fontSize: 16,
                                  color: Colors.grey[700],
                                ),
                                hintStyle: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: Colors.grey[500],
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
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
                                    color: Colors.red,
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
                                fillColor: Colors.grey[100],
                              ),
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                              cursorColor: Colors.black,
                              validator: _model.validateAge,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                            ),
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: handleGoogleSignUp,
                          icon: const Icon(Icons.login),
                          label: const Text("Sign up with Google"),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            0,
                            0,
                            0,
                            55,
                          ),
                          child: ElevatedButton(
                            onPressed: handleEmailSignUp,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF0AF20),
                              foregroundColor: Theme.of(context).primaryColor,
                              elevation: 0,
                              minimumSize: const Size(345, 50),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                                side: const BorderSide(
                                  color: Color(0xFFF0AF20),
                                  width: 1,
                                ),
                              ),
                              textStyle: GoogleFonts.interTight(
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                            child: const Text('Sign up'),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            0,
                            0,
                            0,
                            14,
                          ),
                          child: Text(
                            'Already Have an Account?',
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color:
                                  Theme.of(context).textTheme.bodyMedium?.color,
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            showLoaderAndNavigateByRoute1(
                              context,
                              AppRoutes.login,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).primaryColor,
                            elevation: 0,
                            minimumSize: const Size(160, 46),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            'Login',
                            style: GoogleFonts.interTight(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color:
                                      Theme.of(
                                        context,
                                      ).textTheme.bodyMedium?.color ??
                                      Colors.black,
                                  offset: const Offset(2.0, 2.0),
                                  blurRadius: 2.0,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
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

class SignUpScreenModel {
  final TextEditingController mobileEmailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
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
      return 'Please enter an email';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Please enter a valid email';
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


