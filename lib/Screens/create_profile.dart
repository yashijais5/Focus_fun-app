import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'profile.dart';

class CreateProfilePage extends StatefulWidget {
  const CreateProfilePage({super.key});

  @override
  _CreateProfilePageState createState() => _CreateProfilePageState();
}

class _CreateProfilePageState extends State<CreateProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final childNameController = TextEditingController();
  final schoolController = TextEditingController();
  final subscriptionController = TextEditingController();
  final dobController = TextEditingController();
  String? selectedSubscription;
  String? selectedAge;
  String? selectedGender;
  String? selectedLearningStyle;

  Future<void> saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', nameController.text);
    await prefs.setString('email', emailController.text);
    await prefs.setString('childName', childNameController.text);
    await prefs.setString('age', selectedAge ?? '');
    await prefs.setString('dob', dobController.text);
    await prefs.setString('school', schoolController.text);
    await prefs.setString('subscription', selectedSubscription ?? '');
   
    await prefs.setString('gender', selectedGender ?? '');
    await prefs.setString('learningStyle', selectedLearningStyle ?? '');
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProfilePage()),
    );
  }

  Future<void> _pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2018),
      firstDate: DateTime(2010),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        dobController.text = DateFormat('yyyy-MM-dd').format(pickedDate);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF46D36),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/img1.png',
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: ListView(
                children: [
                  SizedBox(height: 30),
                  Center(
                    child: Text(
                      'Create Profile',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.yellow[100],
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFE7B3),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepOrange.shade200,
                          offset: Offset(4, 4),
                          blurRadius: 8,
                        )
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          customInput(nameController, 'Name'),
                          customInput(emailController, 'Email'),
                          customInput(childNameController, "Child's Name"),
                          customInput(schoolController, 'School Name'),

                          // Age dropdown
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: DropdownButtonFormField<String>(
                              value: selectedAge,
                              items: List.generate(
                                  13,
                                  (index) => DropdownMenuItem(
                                        value: '${3 + index}',
                                        child: Text('${3 + index}'),
                                      )),
                              onChanged: (value) {
                                setState(() => selectedAge = value);
                              },
                              decoration: inputDecoration('Age'),
                            ),
                          ),

                          // Date of Birth
                          GestureDetector(
                            onTap: _pickDate,
                            child: AbsorbPointer(
                              child: customInput(dobController, 'Date of Birth'),
                            ),
                          ),

                          // Gender buttons
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: ['Boy', 'Girl', 'Other']
                                  .map((gender) => ChoiceChip(
                                        label: Text(gender),
                                        selected: selectedGender == gender,
                                        selectedColor: Colors.deepOrange,
                                        backgroundColor: Colors.orange[100],
                                        labelStyle: TextStyle(
                                            color: selectedGender == gender
                                                ? Colors.white
                                                : Colors.brown),
                                        onSelected: (_) {
                                          setState(() {
                                            selectedGender = gender;
                                          });
                                        },
                                      ))
                                  .toList(),
                            ),
                          ),

                          // Learning Style chips
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Preferred Learning Style",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.brown[700])),
                                SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  children: ['Visual', 'Auditory', 'Kinesthetic']
                                      .map((style) => ChoiceChip(
                                            label: Text(style),
                                            selected:
                                                selectedLearningStyle == style,
                                            selectedColor: Colors.teal,
                                            backgroundColor: Colors.teal[100],
                                            labelStyle: TextStyle(
                                                color: selectedLearningStyle ==
                                                        style
                                                    ? Colors.white
                                                    : Colors.brown),
                                            onSelected: (_) {
                                              setState(() {
                                                selectedLearningStyle = style;
                                              });
                                            },
                                          ))
                                      .toList(),
                                ),
                              ],
                            ),
                          ),

                          // customInput(subscriptionController, 'Subscription'),
                          Padding(
  padding: const EdgeInsets.symmetric(vertical: 10),
  child: DropdownButtonFormField<String>(
    value: selectedSubscription,
    items: ['Free', 'Monthly', 'Quarterly', 'Yearly']
        .map((sub) => DropdownMenuItem(
              value: sub,
              child: Text(sub),
            ))
        .toList(),
    onChanged: (value) {
      setState(() => selectedSubscription = value);
    },
    decoration: inputDecoration('Subscription'),
  ),
),

                          SizedBox(height: 24),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepOrange[700],
                              padding: EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: saveData,
                            child: Center(
                              child: Text(
                                'Submit',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.yellow[100],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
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
        ],
      ),
    );
  }

  Widget customInput(TextEditingController controller, String hint) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        style: TextStyle(color: Colors.brown[900]),
        decoration: inputDecoration(hint),
      ),
    );
  }

  InputDecoration inputDecoration(String hint) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.yellow[200],
      hintText: hint,
      hintStyle: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.brown[700],
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.brown, width: 2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Colors.deepOrange, width: 2),
      ),
    );
  }
}
