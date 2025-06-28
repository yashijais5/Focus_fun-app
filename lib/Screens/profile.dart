import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
                    image: AssetImage('assets/images/img1'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Foreground content
              SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 60),
                    GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: _imagePath != null
                            ? FileImage(File(_imagePath!)) as ImageProvider
                            : NetworkImage('assets/emma_avatar.png'),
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
            )

                  ],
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
