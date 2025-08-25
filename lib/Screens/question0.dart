import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/Routes/loader.dart';
import '/Routes/route.dart';

class Question0 extends StatefulWidget {
  const Question0({super.key});

  @override
  _Question0State createState() => _Question0State();
}

class _Question0State extends State<Question0> {
  final _textController = TextEditingController();
  final _focusNode = FocusNode();

  final user = FirebaseAuth.instance.currentUser;
  bool _isGoogleUser = false;

  @override
  void initState() {
    super.initState();
    _initializeName();
  }

  Future<void> _initializeName() async {
    if (user != null) {
      final isGoogle = user!.providerData.any((info) => info.providerId == 'google.com');

      final prefs = await SharedPreferences.getInstance();

      if (isGoogle && user!.displayName != null) {
        setState(() {
          _textController.text = user!.displayName!;
          _isGoogleUser = true;
        });
        await prefs.setString('user_name', user!.displayName!);
      }
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final shadowColor =
        _focusNode.hasFocus ? Colors.black.withOpacity(0.5) : Colors.transparent;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage('assets/images/img16.png'),
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: screenHeight * 0.083),
                Stack(
                  children: [
                    Align(
                      alignment: const Alignment(-1, 0),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 25),
                        child: Container(
                          width: 224,
                          height: 102,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage('assets/images/img14.png'),
                            ),
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(1, 14, 6, 9),
                              child: Text(
                                'Hi! I am Pippo, your new friend\nWhat is your name?',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: const Alignment(1, 0),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 65),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            'assets/images/img15.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 33),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 35),
                  child: Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 0,
                          color: shadowColor,
                          offset: const Offset(4, 4),
                        ),
                      ],
                    ),
                    child: TextFormField(
                      controller: _textController,
                      focusNode: _focusNode,
                      enabled: !_isGoogleUser, // Disable if Google user
                      autofocus: false,
                      decoration: InputDecoration(
                        hintText: 'Your name',
                        hintStyle: GoogleFonts.inter(
                          fontSize: 16,
                          color: Colors.grey[600],
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Colors.black87,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Colors.black87,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                      cursorColor: Colors.black87,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Name cannot be empty';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 35),
                  child: InkWell(
                    onTap: () async {
                      final name = _textController.text.trim();

                      if (name.isNotEmpty) {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setString('user_name', name); // Save name

                        showLoaderAndNavigateByRoute1(context, AppRoutes.question1);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please enter your name')),
                        );
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      height: 68,
                      decoration: BoxDecoration(
                        color: Colors.orange.shade300,
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 0,
                            color: Colors.grey,
                            offset: Offset(4, 4),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey, width: 4),
                      ),
                      child: Center(
                        child: Text(
                          'Submit',
                          style: GoogleFonts.inter(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}