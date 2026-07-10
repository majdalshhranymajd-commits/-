import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../config/theme/app_colors.dart';

class LessonsScreen extends StatelessWidget {
  final String subjectId;

  const LessonsScreen({Key? key, required this.subjectId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'الدروس',
          style: GoogleFonts.cairo(fontSize: 20.sp, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Text('Lessons for subject: $subjectId'),
      ),
    );
  }
}
