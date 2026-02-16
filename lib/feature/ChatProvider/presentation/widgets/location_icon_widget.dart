import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationIconWidget extends StatelessWidget {
  const LocationIconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120.w,
      height: 120.w,
      decoration: BoxDecoration(
        color: const Color(0xFF013958).withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.location_on,
        size: 60.sp,
        color: const Color(0xFF013958),
      ),
    );
  }
}