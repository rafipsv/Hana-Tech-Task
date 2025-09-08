import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class BottomActionBar extends StatelessWidget {
  const BottomActionBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95.h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            top: 10.h,
            bottom: 15.h,
            child: Container(
              height: 77.h,
              color: const Color(0xff0058A0),
              child: Row(
                children: [
                  // Left side actions
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        actionButton(
                          icon: Icons.work,
                          label: 'Job',
                          isOrange: true,
                        ),
                        divider(),
                        actionButton(icon: Icons.assessment, label: 'Assets'),
                      ],
                    ),
                  ),
                  SizedBox(width: 95.w),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        actionButton(
                          icon: Icons.favorite,
                          label: 'Relationships',
                        ),
                        divider(),
                        actionButton(
                          icon: Icons.more_horiz,
                          label: 'Activities',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: -10.h,
            bottom: -5.h,
            left: 0,
            right: 0,
            child: Center(child: ageButton()),
          ),
        ],
      ),
    );
  }

  Widget actionButton({
    required IconData icon,
    required String label,
    bool isOrange = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 31.w,
          height: 31.h,
          decoration: BoxDecoration(
            color: isOrange ? Color(0xFFFC7001) : Color(0xFF00DDD8),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 15.sp),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 10.sp,
            fontWeight: FontWeight.w400,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget divider() {
    return Container(
      width: 1.w,
      height: 40.h,
      color: Colors.white.withValues(alpha: 0.5),
    );
  }

  Widget ageButton() {
    return Container(
      width: 95.w,
      height: 95.h,
      decoration: BoxDecoration(
        color: const Color(0xFF50B948),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 3.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 6,
            spreadRadius: 2,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add, color: Colors.white, size: 40.sp),
          Text(
            "Age",
            style: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
