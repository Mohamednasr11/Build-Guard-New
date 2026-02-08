import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AttachmentOptionsWidget extends StatelessWidget {
  final SvgPicture image;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const AttachmentOptionsWidget({
    required this.image,
    required this.label,
    required this.color,
    required this.onTap,

    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Center(child: image),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: Color(0XFF4D4D4D),
            ),
          ),
        ],
      ),
    );
  }
}
