import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:build_guard/feature/reports/presentation/widgets/report_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportListWidget extends StatelessWidget {
  final List<AnalysisResultModel> reports;
  final void Function(String id) onDelete;
  final void Function(String id) onDownload;
  final void Function(String id, String newName) onRename;
  final Function(AnalysisResultModel) onReportSelected;
  final String? selectedReportId;
  final bool isSelectionEnabled;

  const ReportListWidget({
    required this.reports,
    required this.onRename,
    required this.onDelete,
    required this.onDownload,
    required this.onReportSelected,
    this.selectedReportId,
    this.isSelectionEnabled = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      itemCount: reports.length,
      separatorBuilder: (_, __) => SizedBox(height: 12.h),
      itemBuilder: (_, index) {
        final report = reports[index];
        return ReportCard(
          report: report,
          onDelete: () => onDelete(report.id),
          onRename: (newName) => onRename(report.id, newName),
          isSelected: selectedReportId == report.id,
          onSelect: () => onReportSelected(report),
          isSelectionEnabled: isSelectionEnabled,
          onDownload: () async => onDownload(report.id),
        );
      },
    );
  }
}