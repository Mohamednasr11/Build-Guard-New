import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:build_guard/feature/reports/presentation/widgets/status_report.dart';
import 'package:build_guard/feature/reports/presentation/widgets/thumbnail_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

class ReportCard extends StatelessWidget {
  final AnalysisResultModel report;
  final VoidCallback onDelete;
  final VoidCallback onDownload;
  final Function(String newName) onRename;
  final bool isSelected;
  final VoidCallback onSelect;
  final bool isSelectionEnabled;

  const ReportCard({
    super.key,
    required this.report,
    required this.onDelete,
    required this.onSelect,
    required this.onRename,
    required this.onDownload,
    this.isSelected = false,
    this.isSelectionEnabled = false,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('MMM d, yyyy').format(report.createdAt);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      constraints: BoxConstraints(minHeight: 70.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff000000).withValues(alpha: .25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ThumbnailImageWidget(report: report),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  report.name ?? 'Ai Analysis',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF013958),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4.h),
                Text(
                  dateStr,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xff797979),
                  ),
                ),
              ],
            ),
          ),
          StatusReportWidget(report: report),
          SizedBox(width: 8.w),
          if (!isSelectionEnabled)
            IconButton(
              onPressed: () => _showOptions(context),
              icon: SvgPicture.asset(
                AppIcons.editDots,
                color: const Color(0xFF013958),
              ),
            ),
          if (isSelectionEnabled)
            GestureDetector(
              onTap: onSelect,
              child: SvgPicture.asset(
                isSelected
                    ? AppIcons.selectedReport
                    : AppIcons.unSelectedReport,
              ),
            ),
        ],
      ),
    );
  }

  void _showOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.download_outlined,color: Color(0xFF013958),),
              title: const Text('Download PDF'),
              onTap: () {
                Navigator.pop(context);
                onDownload();
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Rename'),
              onTap: () {
                Navigator.pop(context);
                _showRenameDialog(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: Colors.red),
              title: const Text('Delete', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                _showDeleteConfirmation(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showRenameDialog(BuildContext context) {
    final controller = TextEditingController(
      text: report.name ?? 'Ai Building Analysis',
    );
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rename Report'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Enter new name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                onRename(controller.text.trim());
                Navigator.pop(context);
              }
            },
            child: const Text('Rename'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Report'),
        content: const Text('Are you sure you want to delete this report?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              onDelete();
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
