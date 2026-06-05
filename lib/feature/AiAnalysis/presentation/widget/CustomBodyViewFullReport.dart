import 'dart:convert';

import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/ActionDecisionSection.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/BuildactionsectionFullReport.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/DefectStatusTile.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/buildImageHeader.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/buildResultCard.dart';

import 'package:build_guard/feature/reports/data/repo/report_repo.dart';
import 'package:flutter/material.dart';

class CustomBodyViewFullReport extends StatefulWidget {
  const CustomBodyViewFullReport({
    super.key,
    this.imagePath,
    required this.dataModel,
  });

  final String? imagePath;
  final AnalysisResultModel dataModel;

  @override
  State<CustomBodyViewFullReport> createState() =>
      _CustomBodyViewFullReportState();
}

class _CustomBodyViewFullReportState
    extends State<CustomBodyViewFullReport> {
  @override
  void initState() {
    super.initState();
    _saveReport();
  }

  Future<void> _saveReport() async {
    try {
      final repo = ReportRepo();
      await repo.saveReport(widget.dataModel);
      debugPrint("✅ Report Saved Successfully via Repo!");
    } catch (e) {
      debugPrint("❌ Failed to save report via repo: $e");
    }
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
      case 'high':
      case 'severe':
        return Colors.red;

      case 'medium':
      case 'moderate':
        return Colors.orange;

      case 'low':
      case 'safe':
        return Colors.green;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        /// ---------------- Image Header ----------------
        Buildimageheader(
          imagePath: widget.imagePath ?? "",
        ),

        /// ---------------- Result Card ----------------
        BuildResultCard(
          dataModel: widget.dataModel,
        ),

        const SizedBox(height: 8),

        /// ---------------- Title ----------------
        const Padding(
          padding:
          EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Advanced Analysis ",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0XFF1A202C),
            ),
          ),
        ),

        const SizedBox(height: 16),

        /// ---------------- Dynamic Defects ----------------
        Padding(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 14,
          ),
          child: Column(
            children: List.generate(
              widget.dataModel.defects.length,
                  (index) {
                final defect =
                widget.dataModel.defects[index];

                return Padding(
                  padding:
                  const EdgeInsets.only(
                    bottom: 12,
                  ),
                  child: DefectStatusTile(
                    title:
                    "${index + 1}. ${defect.label}",
                    statusText:
                    defect.severityLabel,
                    statusColor:
                    _getSeverityColor(
                      defect.severityLabel,
                    ),
                    locationCount: 1,
                    areaPercentage: defect.areaPercentage,
                    requiresClosure: widget.dataModel.requiresClosure,
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 14),

        /// ---------------- Action Decision ----------------
        ActionDecisionSection(
          dataModel: widget.dataModel,
        ),

        const SizedBox(height: 43),

        /// ---------------- Full Report Button ----------------
        const Padding(
          padding:
          EdgeInsets.symmetric(horizontal: 16),
          child: BuildactionsectionFullReport(),
        ),

        const SizedBox(height: 30),
      ],
    );
  }
}