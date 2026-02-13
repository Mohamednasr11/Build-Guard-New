import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/ActionDecisionSection.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/BuildactionsectionFullReport.dart';

import 'package:build_guard/feature/AiAnalysis/presentation/widget/DefectStatusTile.dart';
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // تم حذف CustomUPBageFullReport من هنا لأنه أصبح ثابتاً في الأعلى
        Buildimageheader(imagePath: imagePath ?? ""),

        BuildResultCard(dataModel: dataModel),

        // مساحة إضافية في الأسفل لضمان ظهور الكارت بالكامل عند السكرول
        const SizedBox(height: 8),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            "Advanced Analysis Result",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(height: 16),

        DefectStatusTile(
          title: "1. Cavity",
          statusText: "Low",
          statusColor: Colors.green,
        ),
        DefectStatusTile(
          title: "2. Efflorescence",
          statusText: "Medium",
          statusColor: Colors.orange,
        ),
        DefectStatusTile(
          title: "3. Peeling",
          statusText: "High", // مثال لحالة مختلفة
          statusColor: Colors.red,
        ),
        SizedBox(height: 14),
        ActionDecisionSection(dataModel: dataModel),
        SizedBox(height: 43),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: BuildactionsectionFullReport(),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
