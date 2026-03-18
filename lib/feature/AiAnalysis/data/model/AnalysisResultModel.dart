// import 'package:flutter/material.dart';

// enum RiskLevel { low, medium, high }

// class AnalysisResultModel {
//   final int riskScore;
//   final String? imagePath;

//   AnalysisResultModel({required this.riskScore, this.imagePath});

//   RiskLevel get level {
//     if (riskScore >= 70) return RiskLevel.high;
//     if (riskScore >= 40) return RiskLevel.medium;
//     return RiskLevel.low;
//   }

//   Color get color {
//     switch (level) {
//       case RiskLevel.high:
//         return Colors.red;
//       case RiskLevel.medium:
//         return Colors.orange;
//       case RiskLevel.low:
//         return Colors.green;
//     }
//   }

//   String get label {
//     switch (level) {
//       case RiskLevel.high:
//         return "High Risk";
//       case RiskLevel.medium:
//         return "Medium Risk";
//       case RiskLevel.low:
//         return "Low Risk";
//     }
//   }
// }

// // تدرج ألوان أكثر سطوعاً وتعدداً لمطابقة الديزاين (6 أقواس)
// final List<Color> colors = [
//   const Color(0xFF4CAF50), // أخضر زاهي
//   const Color(0xFF8BC34A), // أخضر فاتح
//   const Color(0xFFFFEB3B), // أصفر
//   const Color(0xFFFFC107), // برتقالي فاتح
//   const Color(0xFFFF9800), // برتقالي
//   const Color(0xFFF44336), // أحمر زاهي
// ];

import 'package:flutter/material.dart';

// قمنا بزيادة المستويات لتطابق قائمة الألوان الستة
enum RiskLevel { veryLow, low, mediumLow, mediumHigh, high, critical }

class AnalysisResultModel {
  final String id;
  final DateTime createdAt;
  final int riskScore;
  final String? imagePath;
  final String? name;

  bool get isDiySuitable => riskScore < 50;
  String get image =>imagePath??'';


  AnalysisResultModel({
     this.name,
    required this.riskScore,
    required this.id,
    this.imagePath,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // تقسيم الـ Score على 6 مستويات (كل مستوى حوالي 16-17 درجة)
  RiskLevel get level {
    if (riskScore >= 84) return RiskLevel.critical;
    if (riskScore >= 67) return RiskLevel.high;
    if (riskScore >= 50) return RiskLevel.mediumHigh;
    if (riskScore >= 34) return RiskLevel.mediumLow;
    if (riskScore >= 17) return RiskLevel.low;
    return RiskLevel.veryLow;
  }

  // استخدام نفس قائمة الألوان الستة الخاصة بالـ Painter
  Color get color {
    switch (level) {
      case RiskLevel.veryLow:
        return const Color(0xFF4CAF50); // أخضر زاهي
      case RiskLevel.low:
        return const Color(0xff22D073); // أخضر فاتح
      case RiskLevel.mediumLow:
        return const Color(0xFFFFEB3B); // أصفر
      case RiskLevel.mediumHigh:
        return const Color(0xFFFFC107); // برتقالي فاتح
      case RiskLevel.high:
        return const Color(0xFFFF9800); // برتقالي
      case RiskLevel.critical:
        return const Color(0xffe90303); // أحمر زاهي
    }
  }

  // تسميات معبرة لكل مستوى
  String get label {
    switch (level) {
      case RiskLevel.veryLow:
        return "Safe / Very Low";
      case RiskLevel.low:
        return "Low ";
      case RiskLevel.mediumLow:
        return "Moderate ";
      case RiskLevel.mediumHigh:
        return "Significant ";
      case RiskLevel.high:
        return "High ";
      case RiskLevel.critical:
        return "Critical ";
    }
  }
}
