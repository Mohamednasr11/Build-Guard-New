import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DateChat extends StatelessWidget {
  final String date;

  const DateChat({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 12.w),
          decoration: BoxDecoration(
            color: Color(0xffC3C3C3),
            borderRadius: BorderRadius.circular(50.r),
          ),

          child: Text(
            date,
            style: TextStyle(
              color: Color(0xff013958),
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ),
    );
  }
}
