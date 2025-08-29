import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../Routes/loader.dart';
import '../Routes/route.dart';



 // <-- Replace with your model

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _model = SignUpScreenModel();

  late AnimationController _animationController;
  late Animation<double> _bounceAnimation;

  bool _isLoading = false; // 👈 New state

  @override
  void initState() {
    super.initState();

    _animationController =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat(reverse: true);

    _bounceAnimation =
        Tween<double>(begin: 0, end: 15).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _model.dispose();
    _animationController.dispose();
    super.dispose();
  }

  // 🔹 Google Sign-Up
  Future<UserCredential?> signUpWithGoogle() async {
    setState(() => _isLoading = true);
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return null;

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential =
          await FirebaseAuth.instance.signInWithCredential(credential);

      if (userCredential.additionalUserInfo?.isNewUser ?? false) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .set({
          'email': googleUser.email,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      if (mounted) {
        showLoaderAndNavigateByRoute1(context, AppRoutes.question0);
      }
      return userCredential;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Google Sign-Up failed: $e")),
      );
      return null;
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  // 🔹 Email/Password Sign-Up
  Future<UserCredential?> signUpWithEmailAndPassword() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final userCredential =
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _model.mobileEmailController.text.trim(),
          password: _model.passwordController.text.trim(),
        );

        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .set({
          'email': _model.mobileEmailController.text.trim(),
          'age': int.parse(_model.ageController.text.trim()),
          'createdAt': FieldValue.serverTimestamp(),
        });

        if (mounted) {
          showLoaderAndNavigateByRoute1(context, AppRoutes.question0);
        }
        return userCredential;
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Sign-up failed: $e")),
        );
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F6FF),
      body: Stack(
        children: [
          // 🎨 Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF87CEFA), Color(0xFFEE82EE)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 🎈 Floating Joyful Icons
          AnimatedBuilder(
            animation: _bounceAnimation,
            builder: (context, child) => Positioned(
              top: 40 + _bounceAnimation.value,
              left: 40,
              child: Icon(Icons.videogame_asset_rounded,
                  size: 60, color: Colors.white.withOpacity(0.9)),
            ),
          ),
          Positioned(
            top: 120,
            right: 50,
            child: Icon(Icons.star_rounded,
                size: 40, color: Colors.yellow.shade600.withOpacity(0.8)),
          ),
          Positioned(
            bottom: 120,
            left: 30,
            child: Icon(Icons.favorite_rounded,
                size: 40, color: Colors.pink.shade400.withOpacity(0.8)),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        offset: const Offset(4, 6),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 🎭 Mascot/Icon
                        CircleAvatar(
                          radius: 40,
                          backgroundColor: const Color(0xFF6A1B9A),
                          child: const Icon(Icons.child_care_rounded,
                              size: 50, color: Colors.white),
                        ),
                        const SizedBox(height: 20),

                        // 🎉 Title
                        Text(
                          "🎉 Create Account",
                          style: GoogleFonts.fredoka(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF6A1B9A),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Join the fun and start your adventure! 🚀",
                          style: GoogleFonts.fredoka(
                            fontSize: 16,
                            color: Colors.grey[700],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 30),

                        // ✉️ Email
                        _buildTextField(
                          controller: _model.mobileEmailController,
                          label: "Email",
                          icon: Icons.email_rounded,
                          validator: _model.validateMobileEmail,
                        ),

                        const SizedBox(height: 16),

                        // 🔒 Password
                        _buildTextField(
                          controller: _model.passwordController,
                          label: "Password",
                          icon: Icons.lock_rounded,
                          obscureText: !_model.isPasswordVisible,
                          suffixIcon: IconButton(
                            icon: Icon(_model.isPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off),
                            onPressed: () {
                              setState(() {
                                _model.togglePasswordVisibility();
                              });
                            },
                          ),
                          validator: _model.validatePassword,
                        ),

                        const SizedBox(height: 16),

                        // ✅ Confirm Password
                        _buildTextField(
                          controller: _model.confirmPasswordController,
                          label: "Confirm Password",
                          icon: Icons.check_circle,
                          obscureText: !_model.isConfirmPasswordVisible,
                          suffixIcon: IconButton(
                            icon: Icon(_model.isConfirmPasswordVisible
                                ? Icons.visibility
                                : Icons.visibility_off),
                            onPressed: () {
                              setState(() {
                                _model.toggleConfirmPasswordVisibility();
                              });
                            },
                          ),
                          validator: (value) =>
                              _model.validateConfirmPassword(value, context),
                        ),

                        const SizedBox(height: 16),

                        // 🎂 Age
                        _buildTextField(
                          controller: _model.ageController,
                          label: "Age",
                          icon: Icons.cake_rounded,
                          keyboardType: TextInputType.number,
                          validator: _model.validateAge,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                        ),

                        const SizedBox(height: 25),

                        // 🚀 Sign Up Button
                        ElevatedButton.icon(
                          onPressed: _isLoading
                              ? null
                              : () => signUpWithEmailAndPassword(),
                          icon: _isLoading
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.rocket_launch_rounded,
                                  color: Colors.white),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6A1B9A),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                vertical: 14, horizontal: 40),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 6,
                          ),
                          label: Text(
                            _isLoading ? "Signing Up..." : "Sign Up",
                            style: GoogleFonts.fredoka(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // 🌍 Google Sign-In
                        OutlinedButton.icon(
                          onPressed:
                              _isLoading ? null : () => signUpWithGoogle(),
                          icon: _isLoading
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    color: Colors.black,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Image.asset("assets/images/google_icon.png",
                                  height: 24),
                          label: Text(
                            _isLoading
                                ? "Signing Up..."
                                : "Sign Up with Google",
                            style: GoogleFonts.fredoka(
                                fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                                vertical: 14, horizontal: 24),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            side: const BorderSide(color: Colors.black54),
                          ),
                        ),

                        const SizedBox(height: 25),

                        // 🔑 Already Account
                        Text(
                          "Already have an account?",
                          style: GoogleFonts.fredoka(fontSize: 15),
                        ),
                        TextButton.icon(
                          onPressed: _isLoading
                              ? null
                              : () {
                                  showLoaderAndNavigateByRoute1(
                                      context, AppRoutes.login);
                                },
                          icon: const Icon(Icons.login_rounded,
                              color: Color(0xFF6A1B9A)),
                          label: Text(
                            "Login",
                            style: GoogleFonts.fredoka(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF6A1B9A),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

  // 🎨 Custom Input Field
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: const Color(0xFF6A1B9A)),
        suffixIcon: suffixIcon,
        labelText: label,
        labelStyle: GoogleFonts.fredoka(color: Colors.grey[700]),
        filled: true,
        fillColor: const Color(0xFFF5EAFB),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.purple.shade200, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF6A1B9A), width: 2),
        ),
      ),
    );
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


