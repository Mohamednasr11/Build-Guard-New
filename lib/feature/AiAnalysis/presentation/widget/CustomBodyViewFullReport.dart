import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomUPBageFullReport.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/buildImageHeader.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/buildResultCard.dart';
import 'package:flutter/material.dart';

class CustomBodyViewFullReport extends StatelessWidget {
  const CustomBodyViewFullReport({
    super.key,
    this.imagePath,
    required this.dataModel,
  });

  final String? imagePath;
  final AnalysisResultModel dataModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // تم حذف CustomUPBageFullReport من هنا لأنه أصبح ثابتاً في الأعلى
        Buildimageheader(imagePath: imagePath ?? ""),

        BuildResultCard(dataModel: dataModel),

        // مساحة إضافية في الأسفل لضمان ظهور الكارت بالكامل عند السكرول
        const SizedBox(height: 20),
      ],
    );
  }
}
