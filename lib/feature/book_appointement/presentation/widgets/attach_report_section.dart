import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AttachReportSection extends StatelessWidget {
  final String? reportPath;
  final VoidCallback onAttach;

  const AttachReportSection({
    super.key,
    this.reportPath,
    required this.onAttach,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onAttach,
      child: Container(
        width: double.infinity,
        padding:  EdgeInsets.symmetric(vertical: 28.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            if (reportPath != null)  Icon(
                    Icons.file_upload_outlined,
                    size: 28.sp,
                    color: AppColors.textSecondary,
                  ) else SvgPicture.asset(AppImages.attach, width: 36.r, height: 32.h),
             SizedBox(height: 8.h),
            Text(
              reportPath != null ? 'Report Attached' : 'Attach Report',
              style:  TextStyle(
                fontSize: 14.sp,
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
