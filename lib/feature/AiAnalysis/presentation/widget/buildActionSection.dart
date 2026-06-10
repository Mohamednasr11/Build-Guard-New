import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomActionButton.dart';
import 'package:flutter/material.dart';

import '../../data/model/analysis_result_model.dart';

class BuildActionSection extends StatefulWidget {
  final VoidCallback? onDIYPressed;
  final VoidCallback? onReportPressed;
  final String? imagePath;
  final AnalysisResultModel? dataModel;

  const BuildActionSection({
    super.key,
    this.onDIYPressed,
    this.onReportPressed,
    this.imagePath,
    this.dataModel,
  });

  @override
  State<BuildActionSection> createState() => _BuildActionSectionState();
}

class _BuildActionSectionState extends State<BuildActionSection> {
  int selectedIndex = 0;

  final Color unselectedColor = AppColors.backgroundColor;
  final Color unselectedTextColor = AppColors.primaryColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomActionButton(
          text: "DIY Repair Steps",

          bgColor: selectedIndex == 0
              ? AppColors.primaryColor
              : unselectedColor,
          textColor: selectedIndex == 0 ? Colors.white : unselectedTextColor,
          onPressed: () {
            setState(() => selectedIndex = 0);
            if (widget.onDIYPressed != null) widget.onDIYPressed!();
            Navigator.pushNamed(context, AppRoute.repairGuideScreen);
          },
        ),

        const SizedBox(height: 12),

        CustomActionButton(
          text: "View Full Report & Solutions",

          bgColor: selectedIndex == 1
              ? AppColors.primaryColor
              : unselectedColor,
          textColor: selectedIndex == 1 ? Colors.white : unselectedTextColor,
          onPressed: () {
            setState(() => selectedIndex = 1);
            if (widget.onReportPressed != null) widget.onReportPressed!();

            Navigator.pushNamed(
              context,
              AppRoute.viewFullReportSolution,
              arguments: {
                'imagePath': widget.imagePath,
                'analysisResult': widget.dataModel,
              },
            );
          },
        ),

        const SizedBox(height: 30),
      ],
    );
  }
}
