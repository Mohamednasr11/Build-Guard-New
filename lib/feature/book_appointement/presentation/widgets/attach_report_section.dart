import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/constant/images_const.dart';
import 'package:flutter/material.dart';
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
        padding: const EdgeInsets.symmetric(vertical: 28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            if (reportPath != null) const Icon(
                    Icons.file_upload_outlined,
                    size: 28,
                    color: AppColors.textSecondary,
                  ) else SvgPicture.asset(AppImages.attach, width: 36, height: 32),
            const SizedBox(height: 8),
            Text(
              reportPath != null ? 'Report Attached' : 'Attach Report',
              style: const TextStyle(
                fontSize: 14,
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
