import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationOpenMapsButton extends StatelessWidget {
  final VoidCallback onPressed;

  const LocationOpenMapsButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(
          horizontal: 24.w,
          vertical: 12.h,
        ),
        side: const BorderSide(
          color: Color(0xFF013958),
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      icon: Icon(
        Icons.map,
        color: const Color(0xFF013958),
        size: 20.sp,
      ),
      label: Text(
        'Open in Google Maps',
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 14.sp,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF013958),
        ),
      ),
    );
  }
}