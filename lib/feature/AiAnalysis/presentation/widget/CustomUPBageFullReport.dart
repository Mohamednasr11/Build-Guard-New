import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomHeaderSectionFullReport.dart';
import 'package:flutter/material.dart';

class CustomUPBageFullReport extends StatelessWidget {
  const CustomUPBageFullReport({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    final double backgroundHeight = 125;

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          height: backgroundHeight,
          width: screenWidth,
          decoration: const BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
          ),
        ),

        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top + 60),

            CustomHeaderSectionFullReport(title: "Analysis Result"),
          ],
        ),
      ],
    );
  }
}
