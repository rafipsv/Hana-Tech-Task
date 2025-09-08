import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      color: Color(0xffE53317),
      child: Row(
        children: [
          menuIcon(),
          SizedBox(width: 15.w),
          textWidget(),
        ],
      ),
    );
  }

  Widget menuIcon() {
    return Container(
      height: 35.h,
      width: 35.w,
      margin: EdgeInsets.only(left: 15.w),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xffE53317),
        border: Border.all(color: Colors.white, width: 1.w),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 6,
            spreadRadius: 2,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Icon(Icons.menu, color: Colors.white, size: 20.sp),
    );
  }

  Widget textWidget() {
    return Row(
      children: [
        Image.asset(
          "assets/icons/top_icon.png",
          height: 21.h,
          width: 28.w,
          fit: BoxFit.fill,
        ),
        SizedBox(width: 6.w),
        Text(
          "LifeBook",
          style: GoogleFonts.jaro(
            fontSize: 28.sp,
            fontWeight: FontWeight.w400,
            color: Color(0xffFEF301),
          ),
        ),
      ],
    );
  }
}
