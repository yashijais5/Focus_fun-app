import 'dart:io';
import 'package:flutter/material.dart';

import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
import '../Routes/route.dart';
import '../Routes/loader.dart';
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String? _imagePath;

  @override
  void initState() {
    super.initState();
    _loadImagePath();
  }

  Future<void> _loadImagePath() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _imagePath = prefs.getString('profile_image');
    });
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('profile_image', pickedFile.path);

      setState(() {
        _imagePath = pickedFile.path;
      });
    }
  }
  final Map<String, dynamic> progressData = {
    'Lessons': 12,
    'Quizzes': 8,
    'Points': 750,
  };

  final Map<String, String> personalInfo = {
    'Date of Birth': 'April 2, 2018',
    'School': 'Greenwood Elementary',
    'Parent’s Name': 'Olivia Brown',
    'Parent’s Email': 'parent@example.com',
  };
  Future<Map<String, String?>> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'Name': prefs.getString('name') ?? 'Emma',
      'ChildName': prefs.getString('childname') ?? 'Emma',
      'Email': prefs.getString('email') ?? 'emma@example.com',
      'Age': prefs.getString('age') ?? '5',
      'Grade': prefs.getString('grade') ?? 'Kindergarten',
      'ID': prefs.getString('id') ?? '1234567890',
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<Map<String, String?>>(
        future: loadData(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
          final data = snapshot.data!;
          return Stack(
            children: [
              // Background image

            
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/img1.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Foreground content
              SingleChildScrollView(
                child: Column(
                  children: [
                   
                    const SizedBox(height: 30),
                      Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 50), // placeholder for symmetry
                        Text(
                          "Profile",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.purple[700],
                          ),
                        ),
                        // 🎨 EDIT Button
                        ElevatedButton.icon(
                          onPressed: () {
                            // TODO: Navigate to Edit Profile page
                             showLoaderAndNavigateByRoute(context, AppRoutes.createProfile);

                            print("Edit Profile Clicked");
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7E5BA0), // purple theme
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 6,
                            shadowColor: const Color(0xFF5B3F7C),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          ),
                          icon: const Icon(Icons.edit, size: 18, color: Colors.white),
                          label: const Text(
                            "Edit",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),

                       const SizedBox(height: 20),
                    GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: _imagePath != null
                            ? FileImage(File(_imagePath!)) as ImageProvider
                            : NetworkImage('assets/images/quiz_sport.png'),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.orange[100],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: EdgeInsets.all(16),
                      child: Text(
                        data['ChildName'] ?? 'Emma',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.purple),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Card(
                      color: Colors.orange[100]?.withOpacity(0.9),
                      margin: EdgeInsets.symmetric(horizontal: 30),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            infoRow('Age', data['Age']),
                            infoRow('Grade', data['Grade']),
                            infoRow('ID', data['ID']),
                            infoRow('Email', data['Email']),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                   Wrap(
  spacing: 8,
  runSpacing: 8,
  alignment: WrapAlignment.center,
  children: [
    buildButton(
      icon: Icons.star,
      label: "Learning",
      bgColor: Color(0xFFF2723A),           // matched from image
      shadowColor: Color(0xFFD45A26),       // darker shadow
    ),
    buildButton(
      icon: Icons.menu_book,
      label: "Courses",
      bgColor: Color(0xFF4E9A9A),
      shadowColor: Color(0xFF3C7D7D),
    ),
    buildButton(
      icon: Icons.emoji_events,
      label: "Rewards",
      bgColor: Color(0xFF7E5BA0),
      shadowColor: Color(0xFF5B3F7C),
    ),
    buildButton(
      icon: Icons.settings,
      label: "Settings",
      bgColor: Color(0xFFFFD25C),
      shadowColor: Color(0xFFCCAD41),
    ),
  ],
),
                    const SizedBox(height: 20),

                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.orange[100],
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  padding: EdgeInsets.all(20),
                                  child: Column(
                                    children: [
                    Text("Progress", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: progressData.entries.map((entry) {
                        return Column(
                          children: [
                            Icon(Icons.star, size: 30),
                            Text(entry.key),
                            Text(entry.value.toString(), style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        );
                      }).toList(),
                    )
                                    ],
                                  ),
                                ),
                  ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.orange[100],
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.all(20),


                child: Column(
                  


                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [


                    Padding(
  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
  child: Container(
    decoration: BoxDecoration(
      color: Colors.orange[100],
      borderRadius: BorderRadius.circular(20),
    ),
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Parental Controls", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
    
      ],
    ),
  ),
),

                    Text("Personal Info", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    ...personalInfo.entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 3, child: Text(entry.key, style: TextStyle(fontWeight: FontWeight.bold))),
                            Expanded(flex: 5, child: Text(entry.value)),
                          ],
                        ),
                      );
                    })
                  ],
                ),
              ),
            ),
      Padding(padding: const EdgeInsets.only(bottom: 100)),
                  ],
                ),
              ),
Align(
            alignment: AlignmentDirectional(0, 1),
            child: SafeArea(
              child: Container(
                width: double.infinity,
                height: 70,
                decoration: BoxDecoration(
                  color: Color(0xFFF1F4F8),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(0),
                    bottomRight: Radius.circular(0),
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16, 12, 16, 8),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          showLoaderAndNavigateByRoute(context, AppRoutes.home);
                        },
                        child: Container(
                          width: 72,
                          height: 50,
                          decoration: BoxDecoration(),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(0),
                                  child: Image.asset(
                                    'assets/images/home_off.png',
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Text(
                                'Home',
                                style: GoogleFonts.poppins(
                                  color: Color(0xFFA9ABAD),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                        InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () {
                          showLoaderAndNavigateByRoute(
                            context,
                            AppRoutes.scratchCard,
                          );
                        },
                        child: Container(
                          width: 72,
                          height: 50,
                          decoration: BoxDecoration(),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  0,
                                  0,
                                  0,
                                  4,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(0),
                                  child: Image.asset(
                                    'assets/images/img11.png',
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Text(
                                'Games',
                                style: GoogleFonts.poppins(
                                  color: Color(0xFFA9ABAD),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () {
                          showLoaderAndNavigateByRoute(
                            context,
                            AppRoutes.program,
                          );
                        },
                        child: Container(
                          width: 72,
                          height: 50,
                          decoration: BoxDecoration(),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  0,
                                  0,
                                  0,
                                  4,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(0),
                                  child: Image.asset(
                                    'assets/images/img10.png',
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Text(
                                'Program',
                                style: GoogleFonts.poppins(
                                  color: Color(0xFFA9ABAD),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () {
                          showLoaderAndNavigateByRoute(
                            context,
                            AppRoutes.createProfile,
                          );
                        },
                        child: Container(
                          width: 72,
                          height: 50,
                          decoration: BoxDecoration(),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  0,
                                  0,
                                  0,
                                  4,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(0),
                                  child:Icon(
                                    Icons.person,
                                    color: Color.fromARGB(255, 13, 10, 206),
                                    size: 24,
                                  ),
                                  // child: Image.network(
                                  //   'assets/images/img12.png',
                                  //   width: 24,
                                  //   height: 24,
                                  //   fit: BoxFit.cover,
                                  // ),
                                ),
                              ),
                              Text(
                                'Profile',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  color: Color(0xFF4B39EF),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

            ],
           

          );
        },
      ),
    );
  }

  Widget infoRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
          Text(value ?? ''),
        ],
      ),
    );
  }

 Widget buildButton({
  required IconData icon,
  required String label,
  required Color bgColor,
  required Color shadowColor,
}) {
  return Container(
    width: 160,
    height: 80,
    margin: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: shadowColor,
          offset: Offset(6, 6), // X and Y offset as in image
          blurRadius: 0,
        ),
      ],
    ),
    child: Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28, color: Colors.white),
          SizedBox(width: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      ),
    ),
  );
}

}
