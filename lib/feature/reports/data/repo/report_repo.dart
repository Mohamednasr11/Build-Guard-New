import 'dart:convert';

import 'package:build_guard/feature/AiAnalysis/data/model/AnalysisResultModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReportRepo {
  static const _key = 'saved_reports';

  Future<List<AnalysisResultModel>> fetchReports() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw
        .map((e) => _fromJson(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }
  Future<void>deleteReport(String id)async{
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    raw.removeWhere((e) {
      final map = jsonDecode(e) as Map<String, dynamic>;
      return map['id'] == id;
    });
    await prefs.setStringList(_key, raw);
  }
  AnalysisResultModel _fromJson(Map<String, dynamic> json) {
    return AnalysisResultModel(
      id: json['id'] as String? ?? '',
      riskScore: json['riskScore'] as int? ?? 0,
      imagePath: json['path'] as String?,
      createdAt: json['date'] != null
          ? DateTime.tryParse(json['date'] as String)
          : null,
    );
  }
}
