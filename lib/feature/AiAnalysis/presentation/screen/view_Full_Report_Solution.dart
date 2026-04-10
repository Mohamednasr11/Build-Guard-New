import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomBodyViewFullReport.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomUPBageFullReport.dart';
import 'package:flutter/material.dart';

class ViewfullreportSolution extends StatefulWidget {
  const ViewfullreportSolution({super.key, this.capturedImagePath});
  final String? capturedImagePath;


  @override
  State<ViewfullreportSolution> createState() => _ViewfullreportSolutionState();
}

class _ViewfullreportSolutionState extends State<ViewfullreportSolution> {
  late final AnalysisResultModel dataModel;

  @override
  void initState() {
    super.initState();
    dataModel = AnalysisResultModel(
      riskScore: 90,
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      imagePath: widget.capturedImagePath, // ✅ إضافة الـ imagePath
    );
  }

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
                      imagePath: widget.capturedImagePath,
                      dataModel: dataModel,
                    ),
                  ],
                ),
              ),
            ),
             Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: CustomUPBageFullReport(
                reportsData: dataModel,
              ),
            ),
          ],
        ),
      ),
    );
  }
}