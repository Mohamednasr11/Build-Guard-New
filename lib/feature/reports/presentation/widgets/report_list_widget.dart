import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:build_guard/feature/reports/presentation/widgets/report_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportListWidget extends StatelessWidget {
  List<AnalysisResultModel> reports;
  final void Function(String id) onDelete;
  final void Function(String id, String newName) onRename;

  ReportListWidget({
    required this.reports,
    required this.onRename,
    required this.onDelete,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      itemCount: reports.length,
      itemBuilder: (_, index) {
        final report = reports[index];
        return ReportCard(
          report: report,
          onDelete: () => onDelete(report.id),
          onRename: (newName) => onRename(report.id, newName),
        );
      },
    );
  }
}
