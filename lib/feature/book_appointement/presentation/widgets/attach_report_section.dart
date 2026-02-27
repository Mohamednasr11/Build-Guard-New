import 'dart:io';
import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AttachReportSection extends StatefulWidget {
  final String? reportPath;
  final String? reportName;
  final String? fileSize;
  final VoidCallback onAttach;
  final VoidCallback? onRemove;
  final VoidCallback? onPreview;

  const AttachReportSection({
    super.key,
    this.reportPath,
    this.reportName,
    this.fileSize,
    required this.onAttach,
    this.onRemove,
    this.onPreview,
  });

  @override
  State<AttachReportSection> createState() => _AttachReportSectionState();
}

class _AttachReportSectionState extends State<AttachReportSection> {
  String? _calculatedSize;

  @override
  void initState() {
    super.initState();
    _updateFileSize();
  }

  @override
  void didUpdateWidget(covariant AttachReportSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.reportPath != widget.reportPath) {
      _updateFileSize();
    }
  }

  Future<void> _updateFileSize() async {
    if (widget.reportPath != null && widget.reportPath!.isNotEmpty) {
      try {
        final file = File(widget.reportPath!);
        if (await file.exists()) {
          final bytes = await file.length();
          setState(() {
            _calculatedSize = _formatFileSize(bytes);
          });
        }
      } catch (e) {
        debugPrint("Error getting file size: $e");
        setState(() {
          _calculatedSize = null;
        });
      }
    } else {
      setState(() {
        _calculatedSize = null;
      });
    }
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  @override
  Widget build(BuildContext context) {
    bool hasReport = widget.reportPath != null && widget.reportPath!.isNotEmpty;

    if (hasReport) {
      return Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              AppIcons.docAttach,
              width: 24.w,
              height: 24.h,
              colorFilter: const ColorFilter.mode(
                Color(0xFF013958),
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 12.w),
            // File Name
            Expanded(
              child: Text(
                widget.reportName ?? 'Report File',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF797979),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: widget.onPreview != null ? () => widget.onPreview!() : null,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    child: Text(
                      'Preview',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14.sp,
                        color: widget.onPreview != null
                            ? const Color(0xFF013958)
                            : Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                if (_calculatedSize != null) ...[
                  SizedBox(width: 8.w),
                  Text(
                    _calculatedSize!,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.sp,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ],
            ),
            SizedBox(width: 12.w),
            GestureDetector(
              onTap: widget.onRemove!=null?()=>{widget.onRemove!()}:null,
              child: Container(
                padding: const EdgeInsets.all(4.0),
                child: Icon(
                  Icons.close,
                  size: 20.sp,
                  color: widget.onRemove != null ? Colors.grey[400] : Colors.grey[200],                ),
              ),
            ),
          ],
        ),
      );
    }
    return GestureDetector(
      onTap: widget.onAttach,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: 28.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            SvgPicture.asset(
              AppImages.attach,
              width: 36.r,
              height: 32.h,
              colorFilter: const ColorFilter.mode(
                AppColors.textSecondary,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Attach Report',
              style: TextStyle(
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
