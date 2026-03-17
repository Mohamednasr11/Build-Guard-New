import 'dart:io';

import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class ReportCard extends StatelessWidget {
  final AnalysisResultModel report;
  final VoidCallback onDelete;

  const ReportCard({
    super.key,
    required this.report,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('MMM d, yyyy').format(report.createdAt);

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Thumbnail
          _Thumbnail(imagePath: report.imagePath),
          SizedBox(width: 12.w),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Report #${report.id.substring(0, 6)}',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF013958),
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  dateStr,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),

          // Status Badge
          _StatusBadge(report: report),

          // Delete
          IconButton(
            icon: Icon(
              Icons.delete_outline,
              color: Colors.red[200],
              size: 20.sp,
            ),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  final String? imagePath;
  const _Thumbnail({this.imagePath});

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null && File(imagePath!).existsSync();
    return Container(
      width: 62.w,
      height: 62.w,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: hasImage
          ? ClipRRect(
        borderRadius: BorderRadius.circular(10.r),
        child: Image.file(File(imagePath!), fit: BoxFit.cover),
      )
          : Icon(Icons.analytics_outlined, color: Colors.grey[400]),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final AnalysisResultModel report;
  const _StatusBadge({required this.report});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: report.color.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        report.label,
        style: TextStyle(
          fontSize: 15.sp,
          fontWeight: FontWeight.bold,
          color: Color(0xff1A202C)
        ),
      ),
    );
  }
}