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

  factory AnalysisResultModel.fromJson(Map<String, dynamic> json, {String? imagePath}) {
    try {
      final overall = json['overall'] as Map<String, dynamic>? ?? {};

      // استخراج البيانات بشكل دفاعي جداً
      final double score = (overall['score'] ?? json['score'] ?? 0.0).toDouble();
      final String label = (overall['label'] ?? json['label'] ?? json['name'] ?? 'Unknown').toString();
      final String color = (overall['color_hex'] ?? json['color_hex'] ?? '#000000').toString();
      final bool requiresClosure = overall['requires_closure'] ?? json['requires_closure'] ?? false;

      final int instances = (json['total_instances'] ?? json['total_defects'] ?? 0) as int;
      final bool hasDefects = json['has_defects'] ?? (instances > 0) ?? (label != "No Defects");

      final List<dynamic> defectsJson = json['defects'] as List<dynamic>? ?? [];
      final List<DefectDetails> defectList = defectsJson
          .map((e) => DefectDetails.fromJson(e as Map<String, dynamic>))
          .toList();

      return AnalysisResultModel(
        id: json['id']?.toString() ?? DateTime.now().millisecondsSinceEpoch.toString(),
        imagePath: imagePath ?? json['image_path']?.toString() ?? json['imagePath']?.toString(),
        overallScore: score,
        overallLabel: label,
        colorHex: color,
        requiresClosure: requiresClosure,
        totalDefects: instances,
        hasDefects: hasDefects,
        defects: defectList,
        heatmapBase64: json['heatmap_base64']?.toString() ?? json['heatmapBase64']?.toString() ?? '',
        primaryDefect: json['primary_defect'] != null
            ? DefectDetails.fromJson(json['primary_defect'] as Map<String, dynamic>)
            : null,
        timestamp: _parseCustomTimestamp(json['timestamp'] ?? json['date']),
      );
    } catch (e, stack) {
      debugPrint('Error parsing AnalysisResultModel: $e');
      debugPrint('Stack trace: $stack');
      // العودة ببيانات افتراضية في حالة الفشل التام لمنع الانهيار
      return AnalysisResultModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        imagePath: imagePath,
        overallScore: 0.0,
        overallLabel: 'Error Parsing',
        colorHex: '#000000',
        requiresClosure: false,
        totalDefects: 0,
        hasDefects: false,
        defects: [],
        heatmapBase64: '',
        timestamp: DateTime.now(),
      );
    }
  }

  Map<String, dynamic> toJson() {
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
      'defects': defects.map((e) => e.toJson()).toList(),
      'primary_defect': primaryDefect?.toJson(),
      'timestamp': timestamp.toIso8601String(),
    };
  }

  static DateTime _parseCustomTimestamp(dynamic timestamp) {
    if (timestamp == null) return DateTime.now();
    String ts = timestamp.toString();
    try {
      if (ts.length >= 15 && ts.contains('_')) {
        final parts = ts.split('_');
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
      return DateTime.parse(ts);
    } catch (e) {
      return DateTime.now();
    }
  }

  String? get name => overallLabel;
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
}
