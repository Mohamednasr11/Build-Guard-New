import 'dart:io';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:open_filex/open_filex.dart';

import '../../../AiAnalysis/data/model/analysis_result_model.dart';

class PdfGeneratorService {
  Future<File> generateAndSave(AnalysisResultModel report) async {
    final pdf = pw.Document();

    final font = await rootBundle.load("assets/fonts/Roboto-Regular.ttf");
    final ttf = pw.Font.ttf(font);
    pw.MemoryImage? reportImage;
    if (report.imagePath != null && report.imagePath!.isNotEmpty) {
      final imageFile = File(report.imagePath!);
      if (await imageFile.exists()) {
        final bytes = await imageFile.readAsBytes();
        reportImage = pw.MemoryImage(bytes);
      }
    }

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              _buildHeader(ttf),
              pw.SizedBox(height: 24),
              _buildReportInfo(report, ttf),
              pw.SizedBox(height: 24),
              _buildRiskSection(report, ttf),
              pw.SizedBox(height: 24),
              _buildRecommendation(report, ttf),
              if (reportImage != null) _buildImageSection(reportImage, ttf),              pw.Spacer(),
              _buildFooter(ttf),
            ],
          );
        },
      ),
    );

    return await _saveAndOpenFile(pdf, report.id);
  }


  pw.Widget _buildHeader(pw.Font ttf) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.all(16),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex('#1A237E'),
        borderRadius: pw.BorderRadius.circular(8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            'Build Guard',
            style: pw.TextStyle(
              font: ttf,
              fontSize: 24,
              color: PdfColors.white,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            'Construction Inspection Report',
            style: pw.TextStyle(
              font: ttf,
              fontSize: 14,
              color: PdfColors.grey300,
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildReportInfo(AnalysisResultModel report, pw.Font ttf) {
    final formatted =
    DateFormat('MMM dd, yyyy – hh:mm a').format(report.timestamp);

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _sectionTitle('Report Details', ttf),
        pw.SizedBox(height: 8),
        _infoRow('Report ID', report.id, ttf),
        _infoRow('Name', report.name ?? 'N/A', ttf),
        _infoRow('Date', formatted, ttf),
      ],
    );
  }

  pw.Widget _buildRiskSection(AnalysisResultModel report, pw.Font ttf) {
    final riskColor = _pdfColor(report.level);

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _sectionTitle('Risk Assessment', ttf),
        pw.SizedBox(height: 12),
        pw.Container(
          padding: const pw.EdgeInsets.all(16),
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: riskColor, width: 2),
            borderRadius: pw.BorderRadius.circular(8),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Text(
                    'Risk Level',
                    style: pw.TextStyle(
                        font: ttf, fontSize: 12, color: PdfColors.grey700),
                  ),
                  pw.SizedBox(height: 4),
                  pw.Text(
                    report.label,
                    style: pw.TextStyle(
                      font: ttf,
                      fontSize: 20,
                      fontWeight: pw.FontWeight.bold,
                      color: riskColor,
                    ),
                  ),
                ],
              ),
              pw.Container(
                width: 64,
                height: 64,
                decoration: pw.BoxDecoration(
                  color: riskColor,
                  shape: pw.BoxShape.circle,
                ),
                alignment: pw.Alignment.center,
                child: pw.Text(
                  '${report.riskScore}',
                  style: pw.TextStyle(
                    font: ttf,
                    fontSize: 22,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 12),
        pw.LinearProgressIndicator(
          value: report.riskScore / 100,
          backgroundColor: PdfColors.grey300,
          valueColor: riskColor,
        ),
      ],
    );
  }

  pw.Widget _buildRecommendation(
      AnalysisResultModel report, pw.Font ttf) {
    final isDiy = report.isDiySuitable;

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _sectionTitle('Recommendation', ttf),
        pw.SizedBox(height: 8),
        pw.Container(
          padding: const pw.EdgeInsets.all(12),
          decoration: pw.BoxDecoration(
            color: isDiy
                ? PdfColor.fromHex('#E8F5E9')
                : PdfColor.fromHex('#FFEBEE'),
            borderRadius: pw.BorderRadius.circular(8),
          ),
          child: pw.Text(
            isDiy
                ? ' This issue is suitable for DIY repair.'
                : ' Professional inspection required.',
            style: pw.TextStyle(font: ttf, fontSize: 12),
          ),
        ),
      ],
    );
  }

  pw.Widget _buildFooter(pw.Font ttf) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.only(top: 12),
      decoration: const pw.BoxDecoration(
        border: pw.Border(top: pw.BorderSide(color: PdfColors.grey300)),
      ),
      child: pw.Text(
        'Generated by Build Guard • ${DateFormat('yyyy').format(DateTime.now())}',
        style: pw.TextStyle(font: ttf, fontSize: 10, color: PdfColors.grey600),
        textAlign: pw.TextAlign.center,
      ),
    );
  }

  // ─── Helpers ─────────────────────────────

  pw.Widget _sectionTitle(String title, pw.Font ttf) => pw.Text(
    title,
    style: pw.TextStyle(
      font: ttf,
      fontSize: 16,
      fontWeight: pw.FontWeight.bold,
      color: PdfColor.fromHex('#1A237E'),
    ),
  );

  pw.Widget _infoRow(String label, String value, pw.Font ttf) =>
      pw.Padding(
        padding: const pw.EdgeInsets.symmetric(vertical: 4),
        child: pw.Row(
          children: [
            pw.SizedBox(
              width: 100,
              child: pw.Text(
                '$label:',
                style: pw.TextStyle(
                    font: ttf, fontSize: 12, color: PdfColors.grey700),
              ),
            ),
            pw.Text(value,
                style: pw.TextStyle(font: ttf, fontSize: 12)),
          ],
        ),
      );

  PdfColor _pdfColor(RiskLevel level) {
    switch (level) {
      case RiskLevel.veryLow:
        return PdfColor.fromHex('#4CAF50');
      case RiskLevel.low:
        return PdfColor.fromHex('#22D073');
      case RiskLevel.mediumLow:
        return PdfColor.fromHex('#FFEB3B');
      case RiskLevel.mediumHigh:
        return PdfColor.fromHex('#FFC107');
      case RiskLevel.high:
        return PdfColor.fromHex('#FF9800');
      case RiskLevel.critical:
        return PdfColor.fromHex('#e90303');
    }
  }

  // ─── Save + Open ─────────────────────────────

  Future<File> _saveAndOpenFile(pw.Document pdf, String reportId) async {
    final bytes = await pdf.save();
    final fileName = 'BuildGuard_Report_$reportId.pdf';

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/$fileName');

    await file.writeAsBytes(bytes);

    // 🔥 open automatically
    await OpenFilex.open(file.path);

    return file;
  }

  pw.Widget _buildImageSection(pw.MemoryImage image, pw.Font ttf) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        _sectionTitle('Captured Analysis Image', ttf),
        pw.SizedBox(height: 10),
        pw.Center(
          child: pw.Container(
            height: 220,
            width: double.infinity,
            decoration: pw.BoxDecoration(
              border: pw.Border.all(color: PdfColors.grey300, width: 1),
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.ClipRRect(
              horizontalRadius: 8,
              verticalRadius: 8,
              child: pw.Image(image, fit: pw.BoxFit.cover),
            ),
          ),
        ),
      ],
    );
  }
}