import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationLoadingState extends StatelessWidget {
  const LocationLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(color: Color(0xFF013958)),
          SizedBox(height: 16.h),
          Text(
            'Getting your location...',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16.sp,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }
}