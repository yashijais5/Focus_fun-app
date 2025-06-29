import 'package:flutter/material.dart';
import 'package:focus_fun_app/Routes/loader.dart';
import 'package:focus_fun_app/Routes/route.dart';
import 'package:google_fonts/google_fonts.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/imagees/img16.png',
                fit: BoxFit.cover,
              ),
            ),
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width * 0.9,
                padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFCEBD5),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    )
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Text(
                        'SIGN UP',
                        style: GoogleFonts.oswald(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFAED637A),
                          shadows: [
                            Shadow(
                              color: Colors.black,
                              offset: Offset(2.0, 2.0),
                              blurRadius: 0.5,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      _buildTextField(
                        label: "Mobile/Email",
                        hint: "Enter your mobile or email",
                        icon: Icons.person_outline,
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        label: "Password",
                        hint: "Enter your password",
                        icon: Icons.lock_outline,
                        obscure: !_isPasswordVisible,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              _isPasswordVisible = !_isPasswordVisible;
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        label: "Confirm Password",
                        hint: "Re-enter your password",
                        icon: Icons.lock_outline,
                        obscure: !_isConfirmPasswordVisible,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            showLoaderAndNavigateByRoute(context, AppRoutes.question0);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF0AF20),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            textStyle: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          child: const Text('Sign Up'),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Already have an account?',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: () {
                          showLoaderAndNavigateByRoute(context, AppRoutes.login);
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.black87),
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          'Login',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required IconData icon,
    bool obscure = false,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      obscureText: obscure,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        suffixIcon: suffixIcon,
        labelText: label,
        hintText: hint,
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade700, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blueAccent, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}


// class SignUpScreenModel {
//   // Controllers & Focus Nodes
//   TextEditingController? textController1;
//   FocusNode? textFieldFocusNode1;

//   TextEditingController? textController2;
//   FocusNode? textFieldFocusNode2;

//   TextEditingController? textController3;
//   FocusNode? textFieldFocusNode3;

//   // Password visibility toggle
//   bool passwordVisibility = false;

//   // Validator function
//   ValidatorFunction textController1Validator = (context, value) {
//     if (value == null || value.trim().isEmpty) {
//       return 'Username cannot be empty';
//     }
//     if (value.length < 4) {
//       return 'Username must be at least 4 characters';
//     }
//     return null;
//   };
  
//   ValidatorFunction textController2Validator = (context, value) {
//     if (value == null || value.trim().isEmpty) {
//       return 'Password is required';
//     }
//     if (value.length < 6) {
//       return 'Password must be at least 6 characters';
//     }
//     return null;
//   };

//   ValidatorFunction textController3Validator = (context, value) {
//     if (value == null || value.trim().isEmpty) {
//       return 'Confirm Password is required';
//     }
//     return null;
//   };
//   SignUpScreenModel();

//   void initControllers() {
//     textController1 ??= TextEditingController();
//     textFieldFocusNode1 ??= FocusNode();

//     textController2 ??= TextEditingController();
//     textFieldFocusNode2 ??= FocusNode();

//     textController3 ??= TextEditingController();
//     textFieldFocusNode3 ??= FocusNode();
//   }

//   void dispose() {
//     textController1?.dispose();
//     textFieldFocusNode1?.dispose();

//     textController2?.dispose();
//     textFieldFocusNode2?.dispose();

//     textController3?.dispose();
//     textFieldFocusNode3?.dispose();
//   }

//   // ✅ Converts a (BuildContext, String?) validator to a (String?) validator
//   FormFieldValidator<String> asValidator(BuildContext context, ValidatorFunction validator) {
//     return (value) => validator(context, value);
//   }
// }

