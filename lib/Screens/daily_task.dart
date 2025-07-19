import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:swipable_stack/swipable_stack.dart';
import 'package:dotted_line/dotted_line.dart';
class DailyTask extends StatefulWidget {
  const DailyTask({super.key});

  @override
  State<DailyTask> createState() => _DailyTaskState();
}

class _DailyTaskState extends State<DailyTask> {
  final SwipableStackController _controller = SwipableStackController();
  @override
  Widget build(BuildContext context) {
    final List<Widget> cards = [
      _buildCard(
        context,
        question:
            'Lucy has 8 apples, and her friend gives her 5 more apples. Then, she eats 3 apples. How many apples does Lucy have now?',
        options: ['A. 10', 'B. 11', 'C. 12', 'D. 13'],
        correctIndex: 0,
        selectedIndex: 2,
      ),
      _buildEmptyCard(),
      _buildEmptyCard(),
    ];
    return Scaffold(
      body: Material(
          color: Colors.transparent,
          elevation: 0,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              image: DecorationImage(
                fit: BoxFit.fill,
                image: Image.network(
                  'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/loomie-a-i-rinlxa/assets/yc18xdtaju9v/Background.png',
                ).image,
              ),
            ),
            child: SafeArea(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0, 8, 1, 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0, 0, 15, 0),
                                  child: InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: ()  {
                                      
                                    },
                                    child: Icon(
                                      Icons.arrow_back_ios_new,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  ),
                                ),
                               Text(
  'Daily task',
  style: GoogleFonts.getFont(
    'Outfit', // Replace with your desired Google Font
    color: Colors.white, // Replace with your desired color
    fontSize: 24,
    letterSpacing: 0.0,
    fontWeight: FontWeight.w600,
  ),
),
                              ],
                            ),
                            Text(
  'Day 11',
  style: GoogleFonts.getFont(
    'Outfit', // Replace with your preferred font name
    color: Colors.white, // Replace with your desired color
    fontSize: 18,
    letterSpacing: 0.0,
    fontWeight: FontWeight.w500,
  ),
),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 26),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/loomie-a-i-rinlxa/assets/ezhu7ga2zuth/Frame_10137.png',
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: MediaQuery.sizeOf(context).height * 0.74,
                        decoration: BoxDecoration(),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding:
                                  EdgeInsetsDirectional.fromSTEB(16, 0, 16, 15),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  RichText(
                                    textScaler:
                                        MediaQuery.of(context).textScaler,
                                    text: 
  TextSpan(
    children: [
      TextSpan(
        text: 'Question 1',
        style: GoogleFonts.getFont(
          'Outfit', // Replace with your desired font
          color: Colors.white, // Replace with desired color
          fontSize: 30,
          fontWeight: FontWeight.w600,
        ),
      ),
      TextSpan(
        text: ' /10',
        style: GoogleFonts.getFont(
          'Outfit', // Use the same or different font if needed
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
 
),
                                  ),
                                  Container(
                                    width: 82,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: Color(0x21FFFFFF),
                                      borderRadius: BorderRadius.circular(22),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
  'Next',
  textAlign: TextAlign.end,
  style: GoogleFonts.getFont(
    'Outfit', // Replace 'Outfit' with the font family you want
    color: Colors.white, // Replace with your desired color
    fontSize: 13,
    letterSpacing: 0.0,
    fontWeight: FontWeight.w500,
  ),
),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  4, 0, 10, 0),
                                          child: Icon(
                                            Icons.arrow_forward_ios,
                                            color: Colors.white,
                                            size: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                           DottedLine(
  // default horizontal
  dashLength: 4,
  dashGapLength: 4,
  lineThickness: 2,
  dashColor: Colors.white,
),
                            Expanded(
                              child: Padding(
                                padding:
                                    EdgeInsetsDirectional.fromSTEB(0, 15, 0, 0),
                                child: SwipableStack(
          itemCount: cards.length,
          controller: _controller,
          onSwipeCompleted: (index, direction) {
           
          },
          builder: (context, properties) => cards[properties.index],
        ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
    );
  }
}
 Widget _buildCard(BuildContext context,
      {required String question,
      required List<String> options,
      required int correctIndex,
      required int selectedIndex}) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          decoration: BoxDecoration(
            color: Color(0xFFF9E1FF),
            borderRadius: BorderRadius.circular(24),
          ),
          padding: EdgeInsets.fromLTRB(16, 18, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                question,
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 24),
              ...List.generate(options.length, (i) {
                final isCorrect = i == correctIndex;
                final isSelected = i == selectedIndex;

                Color borderColor = Color(0xFFC1C1C1);
                Color bgColor = Colors.white;
                Color textColor = Color(0xFF989898);
                Icon icon = Icon(Icons.circle_outlined, color: borderColor);

                if (isSelected && isCorrect) {
                  borderColor = Color(0xFF6AC259);
                  textColor = borderColor;
                  bgColor = Color(0x1A6AC259);
                  icon = Icon(Icons.check_circle, color: borderColor);
                } else if (isSelected && !isCorrect) {
                  borderColor = Color(0xFFE92E30);
                  textColor = borderColor;
                  bgColor = Color(0x1AE92E30);
                  icon = Icon(Icons.cancel, color: borderColor);
                }

                return Container(
                  margin: EdgeInsets.only(bottom: 20),
                  height: MediaQuery.of(context).size.height * 0.07,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: borderColor, width: 2),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: Text(
                          options[i],
                          style: GoogleFonts.outfit(
                            color: textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 18),
                        child: icon,
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyCard() {
    return Container(
      color: Colors.grey[200],
      child: Center(child: Text('Empty Card')),
    );
  }
