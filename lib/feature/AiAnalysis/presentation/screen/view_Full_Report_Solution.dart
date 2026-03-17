import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomBodyViewFullReport.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomUPBageFullReport.dart';
import 'package:flutter/material.dart';

class ViewfullreportSolution extends StatelessWidget {
  ViewfullreportSolution({super.key, this.capturedImagePath});

  final dataModel = AnalysisResultModel(
    riskScore: 90,
    id: DateTime.now().millisecondsSinceEpoch.toString(),
  );
  final String? capturedImagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 118),

                    CustomBodyViewFullReport(
                      imagePath: capturedImagePath,
                      dataModel: dataModel,
                    ),
                  ],
                ),
              ),
            ),

            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: CustomUPBageFullReport(),
            ),
          ],
        ),
      ),
    );
  }
}
