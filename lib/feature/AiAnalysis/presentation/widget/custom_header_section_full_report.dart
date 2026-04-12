import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../data/model/analysis_result_model.dart';

class CustomHeaderSectionFullReport extends StatelessWidget {
  final String title;
  final VoidCallback? onDownload;
  final VoidCallback? onShare;
  final List<AnalysisResultModel>? reports;

  const CustomHeaderSectionFullReport({
    super.key,
    required this.title,
    this.onDownload,
    this.onShare,
    this.reports,
  });

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: statusBarHeight + 60,
      width: double.infinity,
      color: AppColors.primaryColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
        child: Row(
          children: [
            // زر الرجوع
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: SvgPicture.asset("assets/icon/arrow2.svg"),
            ),
            const SizedBox(width: 6.5),
            // العنوان
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const Spacer(),

            IconButton(
              icon: const Icon(
                Icons.file_download_outlined,
                color: Colors.white,
              ),
              onPressed: onDownload,
            ),

            // أيقونة المشاركة
            IconButton(
              icon: SvgPicture.asset("assets/icon/share.svg"),
              onPressed: onShare,
            ),
          ],
        ),
      ),
    );
  }
}
