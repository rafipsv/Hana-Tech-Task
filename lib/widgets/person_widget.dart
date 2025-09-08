import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class PersonWidget extends StatelessWidget {
  const PersonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 18.w, right: 10.w, top: 5.h, bottom: 5.h),
      color: Color(0xffE6EBEF),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [personDetails(), bankBalanceWidget()],
      ),
    );
  }

  Widget personDetails() {
    return Row(
      children: [
        Image.asset(
          "assets/icons/person_icon.png",
          height: 38.h,
          width: 38.w,
          fit: BoxFit.fill,
        ),
        SizedBox(width: 6.w),
        Column(
          children: [
            Image.asset(
              "assets/icons/usa_icon.png",
              height: 14.h,
              width: 14.w,
              fit: BoxFit.fill,
            ),
            SizedBox(height: 6.h),
            Image.asset(
              "assets/icons/smile_icon.png",
              height: 14.h,
              width: 14.w,
              fit: BoxFit.fill,
            ),
          ],
        ),
        SizedBox(width: 12.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Julian Slaughter",
              style: GoogleFonts.inter(
                fontSize: 17.sp,
                fontWeight: FontWeight.w700,
                color: Color(0xff0058A0),
                decoration: TextDecoration.underline,
                decorationColor: Color(0xff0058A0),
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              "Unemployed",
              style: GoogleFonts.inter(
                fontSize: 10.sp,
                fontWeight: FontWeight.w400,
                color: Color(0xff0058A0),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget bankBalanceWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          "\$0",
          style: GoogleFonts.inter(
            fontSize: 16.sp,
            fontWeight: FontWeight.w700,
            color: Color(0xff0058A0),
          ),
        ),
        Text(
          "Bank Balance",
          style: GoogleFonts.inter(
            fontSize: 10.sp,
            fontWeight: FontWeight.w400,
            color: Color(0xff0058A0),
          ),
        ),
      ],
    );
  }
}
