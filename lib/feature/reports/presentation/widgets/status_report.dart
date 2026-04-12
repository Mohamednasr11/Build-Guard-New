import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class StatusReportWidget extends StatelessWidget {
  final AnalysisResultModel report;

  const StatusReportWidget({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: report.color.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(21.r),
          ),
          child: Text(
            report.label,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}
