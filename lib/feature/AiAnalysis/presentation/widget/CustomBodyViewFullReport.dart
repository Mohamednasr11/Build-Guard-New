import 'dart:convert';

import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/ActionDecisionSection.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/BuildactionsectionFullReport.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/DefectStatusTile.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/buildImageHeader.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/buildResultCard.dart';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
    debugPrint(
      'saving imagePath = ${widget.dataModel.imagePath}',
    );

    final prefs = await SharedPreferences.getInstance();

    List<String> reports =
        prefs.getStringList('saved_reports') ?? [];

    Map<String, dynamic> newReport = {
      'id': widget.dataModel.id,

      'name':
      "${widget.dataModel.overallLabel} ",

      'date':
      widget.dataModel.timestamp.toIso8601String(),

      'imagePath': widget.dataModel.imagePath,

      'status':
      widget.dataModel.overallLabel,

      'riskScore':
      widget.dataModel.overallScore,

      'colorHex':
      widget.dataModel.colorHex,

      'totalDefects':
      widget.dataModel.totalDefects,

      'requiresClosure':
      widget.dataModel.requiresClosure,

      'hasDefects':
      widget.dataModel.hasDefects,
    };

    String newReportEncoded =
    jsonEncode(newReport);

    bool alreadyExists = reports.any(
          (item) =>
      jsonDecode(item)['id'] ==
          widget.dataModel.id,
    );

    if (!alreadyExists) {
      reports.add(newReportEncoded);

      await prefs.setStringList(
        'saved_reports',
        reports,
      );

      debugPrint(
        "✅ Report Saved Successfully!",
      );
    } else {
      debugPrint(
        "ℹ️ Report already exists in local storage.",
      );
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
          EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            "Advanced Analysis Result",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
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
                    locationCount: 1, // Default to 1 as seen in design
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