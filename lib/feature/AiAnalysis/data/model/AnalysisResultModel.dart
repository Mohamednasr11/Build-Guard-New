import 'package:flutter/material.dart';

enum RiskLevel { low, medium, high }

class AnalysisResultModel {
  final int riskScore;
  final String? imagePath;

  AnalysisResultModel({required this.riskScore, this.imagePath});

  RiskLevel get level {
    if (riskScore >= 70) return RiskLevel.high;
    if (riskScore >= 40) return RiskLevel.medium;
    return RiskLevel.low;
  }

  Color get color {
    switch (level) {
      case RiskLevel.high:
        return Colors.red;
      case RiskLevel.medium:
        return Colors.orange;
      case RiskLevel.low:
        return Colors.green;
    }
  }

  String get label {
    switch (level) {
      case RiskLevel.high:
        return "High Risk";
      case RiskLevel.medium:
        return "Medium Risk";
      case RiskLevel.low:
        return "Low Risk";
    }
  }
}
