import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/CustomHeaderSectionFullReport.dart';
import 'package:build_guard/feature/reports/data/repo/report_repo.dart';
import 'package:flutter/material.dart';

import '../../data/model/analysis_result_model.dart';

class CustomUPBageFullReport extends StatelessWidget {
  final AnalysisResultModel reportsData;

  const CustomUPBageFullReport({super.key, required this.reportsData});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    final double backgroundHeight = 125;

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          height: backgroundHeight,
          width: screenWidth,
          decoration: const BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
          ),
        ),

        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top + 60),

            CustomHeaderSectionFullReport(
              title: "Analysis Result",
              reports: [reportsData],
              onDownload: () async {
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) =>
                      const Center(child: CircularProgressIndicator()),
                );
                try {
                  await ReportRepo().saveReport(reportsData);
                  if (context.mounted) Navigator.pop(context);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Report downloaded to Library successfully!",
                        ),
                        backgroundColor: Colors.green,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  }
                } catch (e) {
                  if (context.mounted) Navigator.pop(context);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Failed to save report: $e")),
                    );
                  }
                }
              },
            ),
          ],
        ),
      ],
    );
  }
}
