import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RightAnswereWidget extends StatefulWidget {
  const RightAnswereWidget({super.key});

  @override
  State<RightAnswereWidget> createState() => _RightAnswereWidgetState();
}

class _RightAnswereWidgetState extends State<RightAnswereWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16, 0, 16, 86),
          child: Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                image: AssetImage('assets/images/img24.png'),
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Align(
              alignment: AlignmentDirectional(0, 1),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 16),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 215,
                    height: 41,
                    decoration: BoxDecoration(
                      color: Color(
                        0xFF4B39EF,
                      ), // Matched to FlutterFlow primary color
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 0,
                          color: Color(0xFF77630D),
                          offset: Offset(2, 2),
                          spreadRadius: 0,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Align(
                      alignment: Alignment.center,
                      child: Text(
                        'Next question',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          letterSpacing: 0.0,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
