import 'package:flutter/material.dart';
import 'package:focus_fun_app/app_controller/parent_control.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../Routes/route.dart';
import '../Routes/loader.dart';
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
    await prefs.setString('age', selectedAge.toString());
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

@override
void initState() {
  super.initState();
  checkIfProfileExists();
}

Future<void> checkIfProfileExists() async {
  final prefs = await SharedPreferences.getInstance();
  final name = prefs.getString('name') ?? '';
  final email = prefs.getString('email') ?? '';
  final childName = prefs.getString('childName') ?? '';
  final age = prefs.getString('age') ?? '';

  if (name.isNotEmpty && email.isNotEmpty && childName.isNotEmpty && age.isNotEmpty) {
    // Navigate to profile if all fields are already set
    Future.microtask(() {
      Navigator.push(context, MaterialPageRoute(builder:(context)=>ProfilePage() ));
    });
  }
}


  Future<void> _pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2018),
      firstDate: DateTime(2000),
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
        

             Align(
               child: Positioned(
                           top: 10.0, // Adjust these values for desired padding
                           right: 10.0, // Adjust these values for desired padding
                           child: SafeArea( // Wrap with SafeArea to avoid system UI overlap
                child: ElevatedButton(
                  onPressed: () {
                    // Your button's action goes here
                    Navigator.push(context,MaterialPageRoute(builder: (context)=>AppListPagess()));
                    print('Skip button pressed!');
                    // Example: Navigator.of(context).pushReplacementNamed('/home');
                  },
                  child: const Text(
                    'Parent Control', // Your button text
                    style: TextStyle(
                      color: Colors.orange, // Choose a color that stands out
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                           ),
                         ),
             ),
          SafeArea(


            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: ListView(
                padding: EdgeInsets.only(bottom: 100),
                children: [
                  SizedBox(height: 10),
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
                  SizedBox(height: 15),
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
                            padding: const EdgeInsets.symmetric(vertical: 7),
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
                            padding: const EdgeInsets.symmetric(vertical: 7),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Preferred Learning Style",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.brown[700])),
                                SizedBox(height: 5),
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
  padding: const EdgeInsets.symmetric(vertical: 7),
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

                          SizedBox(height: 10),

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
                                    'assets/images/img9.png',
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Text(
                                'Home',
                                style: GoogleFonts.poppins(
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
                                    color: Color.fromARGB(255, 152, 153, 155),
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
                    ],
                  ),
                ),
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
