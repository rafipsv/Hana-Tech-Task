import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MoodWidget extends StatelessWidget {
  const MoodWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18.w),
      child: Column(
        children: [
          barWidget(
            label: 'Happiness',
            emoji: '😄',
            value: 0.88,
            color: Color(0xFF289A3A),
          ),
          SizedBox(height: 8.h),
          barWidget(
            label: 'Health',
            emoji: '❤️',
            value: 0.90,
            color: Color(0xFF289A3A),
          ),
          SizedBox(height: 8.h),
          barWidget(
            label: 'Smarts',
            emoji: '🧠',
            value: 0.66,
            color: Color(0xFF289A3A),
          ),
          SizedBox(height: 8.h),
          barWidget(
            label: 'Looks',
            emoji: '🤩',
            value: 0.16,
            color: Color(0xFFFC7001),
          ),
        ],
      ),
    );
  }

  Widget barWidget({
    required String emoji,
    required String label,
    required double value,
    required Color color,
  }) {
    double barWidth = 230.w;

    return Row(
      children: [
        SizedBox(
          width: 100.w,
          child: Row(
            children: [
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xff0058A0),
                ),
              ),
              SizedBox(width: 6.w),
              Text(emoji, style: TextStyle(fontSize: 17.sp)),
            ],
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: barWidth,
          height: 20.h,
          child: Stack(
            children: [
              LinearProgressIndicator(
                value: value,
                backgroundColor: const Color(0xffE2E9F3),
                color: color,
                minHeight: 20.h,
              ),
              Positioned(
                left: (barWidth * value) - 30.w, // Text position dynamically
                top: 2.h,
                bottom: 0,
                child: Padding(
                  padding: EdgeInsets.only(left: 5.w),
                  child: Text(
                    "${(value * 100).toStringAsFixed(0)}%",
                    style: GoogleFonts.inter(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
