import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/UPBageAnalysisResult.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/body_result_analysis.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnalysisResultImage extends StatefulWidget {
  final String? capturedImagePath;
  final AnalysisResultModel? analysisResult;


  const AnalysisResultImage({super.key, this.capturedImagePath, this.analysisResult});

  @override
  State<AnalysisResultImage> createState() => _AnalysisResultImageState();
}

class _AnalysisResultImageState extends State<AnalysisResultImage>
    with SingleTickerProviderStateMixin {

  late final AnalysisResultModel dataModel;

  @override
  void initState() {
    super.initState();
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
      appBar: AppBar(
        leading: SizedBox.shrink(),
        toolbarHeight:
        21.h,
      ),
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 55),
                    BodyResultAnalysis(
                      imagePath: widget.capturedImagePath,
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
              child: UPBageAnalysisResult(),
            ),
          ],
        ),
      ),
    );
  }
}
