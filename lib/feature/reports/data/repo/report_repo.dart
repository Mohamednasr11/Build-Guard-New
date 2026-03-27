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

  Future<void> deleteReport(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    raw.removeWhere((e) {
      final map = jsonDecode(e) as Map<String, dynamic>;
      return map['id'] == id;
    });
    await prefs.setStringList(_key, raw);
  }
  Future<void> saveReport(AnalysisResultModel report) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];

    bool isExist = raw.any((element) {
      final map = jsonDecode(element) as Map<String, dynamic>;
      return map['id'] == report.id;
    });

    if (isExist) return;

    final Map<String, dynamic> jsonMap = {
      'id': report.id,
      'riskScore': report.riskScore,
      'imagePath': report.imagePath,
      'name': report.name ?? 'AI Building Analysis',
      'date': report.createdAt.toIso8601String(),
    };

    raw.add(jsonEncode(jsonMap));
    await prefs.setStringList(_key, raw);
  }

  Future<void> renameReport(String id, String newName) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    final index = raw.indexWhere((r) {
      final map = jsonDecode(r) as Map<String, dynamic>;
      return map['id'] == id;
    });
    if (index == -1) return;
    final jsonMap = jsonDecode(raw[index]) as Map<String, dynamic>;
    jsonMap['name'] = newName;
    final updatedJsonString = jsonEncode(jsonMap);
    raw[index] = updatedJsonString;
    await prefs.setStringList(_key, raw);
  }

  AnalysisResultModel _fromJson(Map<String, dynamic> json) {
    return AnalysisResultModel(
      name: json['name'] as String?,
      id: json['id'] as String? ?? '',
      riskScore: json['riskScore'] as int? ?? 0,
      imagePath: json['imagePath'] as String?,
      createdAt: json['date'] != null
          ? DateTime.tryParse(json['date'] as String)
          : null,
    );
  }
}
