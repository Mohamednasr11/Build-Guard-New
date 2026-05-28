import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatusReportWidget extends StatelessWidget {
  final AnalysisResultModel report;

  const StatusReportWidget({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final label = report.overallLabel.toLowerCase();
    Color backgroundColor;
    Color textColor = Colors.black;

    if (label.contains('critical') || label.contains('high')) {
      backgroundColor = const Color(0xFFFF8A8A); // Reddish for Critical/High
    } else if (label.contains('moderate') || label.contains('warning')) {
      backgroundColor = const Color(0xFFFFD98F); // Yellowish for Warning
    } else if (label.contains('safe') || label.contains('low')) {
      backgroundColor = const Color(0xFFB4F8D3); // Greenish for Safe
    } else {
      backgroundColor = const Color(0xFFE0E0E0); // Grey for Unknown
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(21.r),
          ),
          child: Text(
            report.label,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
        ),
      ],
    );
  }
}
