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
  

  @override
  void dispose() {
    

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
    body: SafeArea(child: Stack(
            children: [
             Positioned.fill(
            child: Image.asset(
              'assets/images/img16.png',
              fit: BoxFit.cover,
            ),
          ),
              Align(
                alignment: AlignmentDirectional(-0.14, -0.6),
                child: Container(
                  width: 364,
                  height: 581.1,
                  decoration: BoxDecoration(
                    color: Color(0xFFFCEBD5),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 25, 0, 45),
                        child: Text(
  'SIGN UP',
  style: GoogleFonts.oswald(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.normal,
    color: const Color(0xFAED637A),
    letterSpacing: 0.0,
    shadows: [
      const Shadow(
        color: Colors.black, // or any color you prefer
        offset: Offset(3.0, 2.0),
        blurRadius: 0.2,
      ),
    ],
  ),
),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 23),
                        child: SizedBox(
                          width: 345,
                          child: TextFormField(
  
  autofocus: false,
  autofillHints: [AutofillHints.password],
  obscureText: false,
  decoration: InputDecoration(
    isDense: false,
    labelText: 'Username',
    labelStyle: GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontStyle: FontStyle.normal,
      color: Colors.grey[800],
    ),
    hintText: 'Username',
    hintStyle: GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontStyle: FontStyle.normal,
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
        color: Colors.transparent,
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
    fillColor: Colors.grey[200], // Secondary background
  ),
  style: GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.normal,
    color: Colors.black87,
  ),
  cursorColor: Colors.black87,
  

),

                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 23),
                        child: SizedBox(
                          width: 345,
                          child: TextFormField(
  
  autofocus: false,
  textInputAction: TextInputAction.next,
  
  decoration: InputDecoration(
    labelText: 'Password',
    hintText: 'Enter your password',
    labelStyle: TextStyle(
      fontSize: 16,
      color: Colors.grey[700],
    ),
    hintStyle: TextStyle(
      fontSize: 14,
      color: Colors.grey[500],
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.grey,
        width: 1.5,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.blue,
        width: 1.5,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.red,
        width: 1.5,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(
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
         
        });
      },
      child: Icon(
       
             Icons.visibility_outlined,
            
        size: 19,
      ),
    ),
  ),
  style: TextStyle(
    fontSize: 16,
    color: Colors.black,
  ),
  cursorColor: Colors.black,
  
),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 30),
                        child: SizedBox(
                          width: 345,
                          child: TextFormField(
  
  autofocus: false,
  autofillHints: [AutofillHints.birthday],
  obscureText: false,
  decoration: InputDecoration(
    labelText: 'Age',
    hintText: 'Enter your age',
    labelStyle: TextStyle(
      fontSize: 16,
      color: Colors.grey[700],
    ),
    hintStyle: TextStyle(
      fontSize: 14,
      color: Colors.grey[500],
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.grey,
        width: 1.5,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.blue,
        width: 1.5,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.red,
        width: 1.5,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.redAccent,
        width: 1.5,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    filled: true,
    fillColor: Colors.grey[100],
  ),
  style: TextStyle(
    fontSize: 16,
    color: Colors.black,
  ),
  cursorColor: Colors.black,
  
),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 75),
                        child: ElevatedButton(
  onPressed: () {
   showLoaderAndNavigateByRoute(context,AppRoutes.question0);
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFFF0AF20),
    foregroundColor: Theme.of(context).primaryColor,
    elevation: 0,
    minimumSize: const Size(345, 50),
    padding: const EdgeInsets.symmetric(horizontal: 16),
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
                        padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 14),
                        child: Text(
  'Already Have an Account?',
  style: GoogleFonts.inter(
    fontWeight: FontWeight.w600,
    fontSize: 14, // Adjust to match FlutterFlow's bodyMedium size
    fontStyle: FontStyle.normal, // You can set to italic if needed
    letterSpacing: 0.0,
    color: Theme.of(context).textTheme.bodyMedium?.color,
  ),
),
                      ),
                      ElevatedButton(
  onPressed: () {
                          showLoaderAndNavigateByRoute(context,AppRoutes.login);
                        },
  style: ElevatedButton.styleFrom(
    backgroundColor: Theme.of(context).primaryColor,
    elevation: 0,
    minimumSize: Size(160, 46),
    padding: const EdgeInsets.symmetric(horizontal: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),
    ),
  ),
  child: Text(
    'Login',
    style: GoogleFonts.interTight(
      fontSize: 16, // Adjust this if your `titleSmall` has a different size
      fontWeight: FontWeight.w600, // Adjust if needed
      fontStyle: FontStyle.normal, // Or .italic if applicable
      letterSpacing: 0.0,
      color: Colors.white,
      shadows: [
        Shadow(
          color: Theme.of(context).textTheme.bodyMedium?.color ?? Colors.black,
          offset: Offset(2.0, 2.0),
          blurRadius: 2.0,
        ),
      ],
    ),
  ),
),
                    ],
                  ),
                ),
              ),
            ],
          ),),
    );
  }
}




typedef ValidatorFunction = String? Function(BuildContext, String? value);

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

