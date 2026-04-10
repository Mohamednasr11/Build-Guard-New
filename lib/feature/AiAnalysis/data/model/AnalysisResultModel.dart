import 'package:flutter/material.dart';

enum RiskLevel { veryLow, low, mediumLow, mediumHigh, high, critical }

class AnalysisResultModel {
  final String id;
  final DateTime createdAt;
  final int riskScore;
  final String? imagePath;
  final String? name;

  bool get isDiySuitable => riskScore < 50;
  String get image => imagePath ?? '';

  AnalysisResultModel({
    this.name,
    required this.riskScore,
    required this.id,
    this.imagePath,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // ==========================================
  // 👇 الكود الجديد اللي لازم تضيفه للحفظ والاسترجاع 👇
  // ==========================================

  // تحويل الموديل لـ Map عشان نقدر نحفظه في الـ Local Storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdAt': createdAt.toIso8601String(), // حفظ التاريخ كنص
      'riskScore': riskScore,
      'imagePath': imagePath,
      'name': name,
    };
  }

  // استرجاع الموديل من الـ Local Storage
  factory AnalysisResultModel.fromJson(Map<String, dynamic> json) {
    return AnalysisResultModel(
      id: json['id'],
      createdAt: DateTime.tryParse(json['createdAt'] ?? ''),
      riskScore: json['riskScore'],
      imagePath: json['imagePath'],
      name: json['name'],
    );
  }
  // ==========================================

  RiskLevel get level {
    if (riskScore >= 84) return RiskLevel.critical;
    if (riskScore >= 67) return RiskLevel.high;
    if (riskScore >= 50) return RiskLevel.mediumHigh;
    if (riskScore >= 34) return RiskLevel.mediumLow;
    if (riskScore >= 17) return RiskLevel.low;
    return RiskLevel.veryLow;
  }

  Color get color {
    switch (level) {
      case RiskLevel.veryLow: return const Color(0xFF4CAF50);
      case RiskLevel.low: return const Color(0xff22D073);
      case RiskLevel.mediumLow: return const Color(0xFFFFEB3B);
      case RiskLevel.mediumHigh: return const Color(0xFFFFC107);
      case RiskLevel.high: return const Color(0xFFFF9800);
      case RiskLevel.critical: return const Color(0xffe90303);
    }
  }

  String get label {
    switch (level) {
      case RiskLevel.veryLow: return "Safe / Very Low";
      case RiskLevel.low: return "Low";
      case RiskLevel.mediumLow: return "Moderate";
      case RiskLevel.mediumHigh: return "Significant";
      case RiskLevel.high: return "High";
      case RiskLevel.critical: return "Critical";
    }
  }
}