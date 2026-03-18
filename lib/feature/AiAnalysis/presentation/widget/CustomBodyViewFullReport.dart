import 'dart:convert';

import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/ActionDecisionSection.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/BuildactionsectionFullReport.dart';

import 'package:build_guard/feature/AiAnalysis/presentation/widget/DefectStatusTile.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/buildImageHeader.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/buildResultCard.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomBodyViewFullReport extends StatelessWidget {
  const CustomBodyViewFullReport({
    super.key,
    this.imagePath,
    required this.dataModel,
  });

  final String? imagePath;
  final AnalysisResultModel dataModel;

  Future<void> _saveReport() async {
    debugPrint('saving imagePath = ${dataModel.imagePath}');

    final prefs = await SharedPreferences.getInstance();
    List<String> reports = prefs.getStringList('saved_reports') ?? [];

    Map<String, dynamic> newReport = {
      'id': dataModel.id,
      'name': "Report #${dataModel.id.substring(0, 5)}",
      'date': dataModel.createdAt.toIso8601String(),
      'imagePath': dataModel.imagePath,
      'status': dataModel.label,
      'riskScore': dataModel.riskScore,
    };

    String newReportEncoded = jsonEncode(newReport);

    bool alreadyExists = reports.any(
      (item) => jsonDecode(item)['id'] == dataModel.id,
    );

    if (!alreadyExists) {
      reports.add(newReportEncoded);
      await prefs.setStringList('saved_reports', reports);
      print("✅ Report Saved Successfully!");
    } else {
      print("ℹ️ Report already exists in local storage.");
    }
  }

  @override
  Widget build(BuildContext context) {
    Future.microtask(() => _saveReport());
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
