import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ThumbnailImageWidget extends StatelessWidget {
  final AnalysisResultModel report;

  const ThumbnailImageWidget({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final hasLocalPath = report.imagePath != null && report.imagePath!.isNotEmpty;
    final hasBase64 = report.heatmapBase64.isNotEmpty;
    
    debugPrint('--- [ThumbnailImageWidget] LocalPath: $hasLocalPath, Base64: $hasBase64 ---');

    return Container(
      width: 80.w,
      height: 60.h,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10.r),
        child: _buildImage(hasLocalPath, hasBase64),
      ),
    );
  }

  Widget _buildImage(bool hasLocalPath, bool hasBase64) {
    if (hasLocalPath) {
      final file = File(report.imagePath!);
      if (file.existsSync()) {
        debugPrint('--- [ThumbnailImageWidget] Loading from File: ${report.imagePath} ---');
        return Image.file(
          file,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            debugPrint('--- [ThumbnailImageWidget] File loading error: $error ---');
            return _fallbackImage(hasBase64);
          },
        );
      } else {
        debugPrint('--- [ThumbnailImageWidget] File does not exist: ${report.imagePath} ---');
      }
    }
    return _fallbackImage(hasBase64);
  }

  Widget _fallbackImage(bool hasBase64) {
    if (hasBase64) {
      try {
        // تنظيف سلسلة Base64 إذا كانت تحتوي على بادئة
        String base64String = report.heatmapBase64;
        if (base64String.contains(',')) {
          base64String = base64String.split(',').last;
        }
        final Uint8List bytes = base64.decode(base64String);
        return Image.memory(
          bytes,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _defaultIcon(),
        );
      } catch (e) {
        debugPrint('--- [ThumbnailImageWidget] Base64 decode error: $e ---');
      }
    }
    return _defaultIcon();
  }

  Widget _defaultIcon() {
    return Icon(
      Icons.analytics_outlined,
      color: Colors.grey[400],
    );
  }
}