import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class LifeLogsWidget extends StatelessWidget {
  final Map<String, String> lifeLogs;
  const LifeLogsWidget({super.key, required this.lifeLogs});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return ageLogoEntry(
          age: lifeLogs['age'].toString(),
          log: lifeLogs['log'].toString(),
        );
      },
    );
  }

  Widget ageLogoEntry({required String age, required String log}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Age: $age years',
            style: GoogleFonts.inter(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              color: Color(0xff005BA6),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            log,
            style: GoogleFonts.inter(
              fontSize: 10.sp,
              fontWeight: FontWeight.w300,
              color: Color(0xff7E7E7E),
            ),
          ),
        ],
      ),
    );
  }
}
