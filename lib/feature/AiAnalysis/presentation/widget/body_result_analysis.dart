import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/buildActionSection.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/buildImageHeader.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/buildResultCard.dart';
import 'package:flutter/material.dart';

class BodyResultAnalysis extends StatelessWidget {
  final String? imagePath;
  final AnalysisResultModel dataModel;

  const BodyResultAnalysis({
    super.key,
    required this.imagePath,
    required this.dataModel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Buildimageheader(imagePath: imagePath ?? ""),
        // تمرير البيانات للكارت
        BuildResultCard(dataModel: dataModel),
        // إضافة Padding حول الأزرار لضمان التنسيق
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: BuildActionSection(
            imagePath: imagePath,
            dataModel: dataModel,
          ),
        ),
      ],
    );
  }
}
