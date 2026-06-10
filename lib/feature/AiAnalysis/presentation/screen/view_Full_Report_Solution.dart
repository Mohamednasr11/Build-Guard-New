import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomBodyViewFullReport.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomUPBageFullReport.dart';
import 'package:flutter/material.dart';

class ViewFullReportSolution extends StatefulWidget {
  const ViewFullReportSolution({super.key, this.capturedImagePath, this.analysisResult});
  final String? capturedImagePath;
  final AnalysisResultModel? analysisResult;

  @override
  State<ViewFullReportSolution> createState() => _ViewFullReportSolutionState();
}

class _ViewFullReportSolutionState extends State<ViewFullReportSolution> {
  late final AnalysisResultModel dataModel;

  @override
  void initState() {
    super.initState();
    // استخدام البيانات القادمة من التحليل إذا وجدت، وإلا استخدام بيانات افتراضية
    dataModel = widget.analysisResult ?? AnalysisResultModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      imagePath: widget.capturedImagePath,
      overallScore: 90,
      overallLabel: 'Critical',
      heatmapBase64: '',
      totalDefects: 0,
      defects: [],
      timestamp: DateTime.now(),
      requiresClosure: true,
      colorHex: '#e90303',
      hasDefects: true,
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