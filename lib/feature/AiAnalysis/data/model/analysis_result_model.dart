import 'package:build_guard/core/extensions/color_ai.dart';
import 'package:flutter/material.dart';

import 'defects_details_model.dart';

enum RiskLevel { veryLow, low, mediumLow, mediumHigh, high, critical }

class AnalysisResultModel {
  final String id;
  final double overallScore;
  final String colorHex;
  final bool hasDefects;
  final String overallLabel;
  final String heatmapBase64;
  final int totalDefects;
  final List<DefectDetails> defects;
  final DefectDetails? primaryDefect;
  final DateTime timestamp;
  final bool requiresClosure;
  final String? imagePath;

  AnalysisResultModel({
    required this.id,
    this.imagePath,
    required this.overallScore,
    required this.overallLabel,
    required this.heatmapBase64,
    required this.totalDefects,
    required this.defects,
    required this.timestamp,
    required this.requiresClosure,
    required this.colorHex,
     this.primaryDefect,
    required this.hasDefects,
  });

  factory AnalysisResultModel.fromJson(
    Map<String, dynamic> json, {
    String? imagePath,
  }) {
    // تسجيل البيانات المستلمة للمساعدة في التشخيص
    debugPrint('--- [AnalysisResultModel.fromJson] JSON: $json ---');

    var list = json['defects'] as List? ?? [];
    List<DefectDetails> defectList = list
        .map((i) => DefectDetails.fromJson(i))
        .toList();

    // محاولة استخراج العنوان (Label) من عدة أماكن محتملة
    String extractedLabel = 'Unknown';
    if (json['overall']?['label'] != null) {
      extractedLabel = json['overall']['label'];
    } else if (json['label'] != null) {
      extractedLabel = json['label'];
    } else if (json['name'] != null) {
      extractedLabel = json['name'];
    }

    // محاولة استخراج اللون
    String extractedColor = json['overall']?['color_hex'] ?? json['color_hex'] ?? '#000000';

    // محاولة استخراج النتيجة (Score)
    double extractedScore = (json['overall']?['score'] ?? json['score'] ?? 0).toDouble();

    return AnalysisResultModel(
      primaryDefect: json['primary_defect'] != null
          ? DefectDetails.fromJson(json['primary_defect'])
          : null,
      id:
          json['id']?.toString() ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      imagePath: imagePath ?? json['image_path'],
      hasDefects: json['has_defects'] ?? (defectList.isNotEmpty),
      colorHex: extractedColor,
      overallScore: extractedScore,
      overallLabel: extractedLabel,
      heatmapBase64: json['heatmap_base64'] ?? '',
      totalDefects: json['total_instances'] ?? json['total_defects'] ?? defectList.length,
      defects: defectList,
      timestamp: json['timestamp'] != null
          ? _parseCustomTimestamp(json['timestamp'].toString())
          : DateTime.now(),
      requiresClosure: json['overall']?['requires_closure'] ?? json['requires_closure'] ?? false,
    );
  }
  static DateTime _parseCustomTimestamp(String timestamp) {
    try {
      if (timestamp.length >= 15 && timestamp.contains('_')) {
        final parts = timestamp.split('_');
        final datePart = parts[0];
        final timePart = parts[1];

        if (datePart.length == 8 && timePart.length == 6) {
          int year = int.parse(datePart.substring(0, 4));
          int month = int.parse(datePart.substring(4, 6));
          int day = int.parse(datePart.substring(6, 8));
          int hour = int.parse(timePart.substring(0, 2));
          int minute = int.parse(timePart.substring(2, 4));
          int second = int.parse(timePart.substring(4, 6));
          return DateTime(year, month, day, hour, minute, second);
        }
      }
      return DateTime.parse(timestamp);
    } catch (e) {
      debugPrint(
        'Error parsing timestamp: $timestamp. Falling back to now(). Error: $e',
      );
      return DateTime.now();
    }
  }

  String? get name => overallLabel;

  /// Risk Level Logic
  bool get isDiySuitable => overallScore < 50;

  String get label => overallLabel;

  double get riskScore => overallScore;

  Color get color => colorHex.toColor();

  RiskLevel get level {
    if (overallScore >= 84) return RiskLevel.critical;
    if (overallScore >= 67) return RiskLevel.high;
    if (overallScore >= 50) return RiskLevel.mediumHigh;
    if (overallScore >= 34) return RiskLevel.mediumLow;
    if (overallScore >= 17) return RiskLevel.low;
    return RiskLevel.veryLow;
  }

  Map<String, dynamic> toJson() {
    try {
      return {
        'id': id,
        'image_path': imagePath,
        'overall': {
          'score': overallScore,
          'label': overallLabel,
          'color_hex': colorHex,
          'requires_closure': requiresClosure,
        },
        'heatmap_base64': heatmapBase64,
        'total_instances': totalDefects,
        'has_defects': hasDefects,
        'defects': defects.map((d) => d.toJson()).toList(),
        'primary_defect': primaryDefect?.toJson(),
        'timestamp': timestamp.toIso8601String(),
      };
    } catch (e, stackTrace) {
      debugPrint('Error in AnalysisResultModel.toJson: $e');
      debugPrint('Stack trace: $stackTrace');
      return {
        'error': 'Failed to convert to JSON',
        'details': e.toString(),
      };
    }
  }
}
