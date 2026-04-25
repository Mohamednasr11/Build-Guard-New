import 'dart:io';
import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ThumbnailImageWidget extends StatelessWidget {
  final AnalysisResultModel report;

  const ThumbnailImageWidget({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final hasImage = report.imagePath != null && report.imagePath!.isNotEmpty;

    return Container(
      width: 80.w,
      height: 60.h,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.r),
        child: hasImage
            ? Image.file(
          File(report.imagePath!),
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Icon(
            Icons.broken_image_outlined,
            color: Colors.grey[400],
          ),
        )
            : Icon(
          Icons.analytics_outlined,
          color: Colors.grey[400],
        ),
      ),
    );
  }
}