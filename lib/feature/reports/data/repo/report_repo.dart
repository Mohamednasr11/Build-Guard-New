import 'dart:convert';

import 'package:build_guard/core/di/service_locator.dart';
import 'package:build_guard/core/network_service/api_services.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../AiAnalysis/data/model/image_request_body.dart';

class ReportRepo {
  final ApiServices _apiServices;
  static const _key = 'saved_reports';

  ReportRepo() : _apiServices = getIt<ApiServices>();

  Future<List<AnalysisResultModel>> fetchAllFromDeviceInfo() =>
      _apiServices.getMyDiagnostic();

  Future<AnalysisResultModel> fetchDiagnosticById(String id) =>
      _apiServices.getDiagnosticById(id);

  Future<List<AnalysisResultModel>> fetchSavedReports() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw.map((e) => AnalysisResultModel.fromJson(jsonDecode(e))).toList();
  }

  Future<void> saveReportLocally(AnalysisResultModel report) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    if (raw.any((e) => jsonDecode(e)['id'] == report.id)) return;
    raw.add(jsonEncode(report.toJson()));
    await prefs.setStringList(_key, raw);
  }

  Future<List<AnalysisResultModel>> fetchReports() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw
        .map(
          (e) => AnalysisResultModel.fromJson(
            jsonDecode(e) as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  Future<void> saveReport(AnalysisResultModel report) async {
    final prefs = await SharedPreferences.getInstance();

    final raw = prefs.getStringList(_key) ?? [];

    final alreadyExists = raw.any((e) {
      final map = jsonDecode(e) as Map<String, dynamic>;

      return map['id'] == report.id;
    });

    if (alreadyExists) return;

    raw.add(jsonEncode(report.toJson()));

    await prefs.setStringList(_key, raw);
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

  Future<void> renameReport(String id, String newName) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];

    final index = raw.indexWhere((e) {
      final map = jsonDecode(e) as Map<String, dynamic>;
      return map['id'] == id;
    });

    if (index == -1) return;

    final jsonMap = jsonDecode(raw[index]) as Map<String, dynamic>;
    
    // تحديث الاسم في كل الأماكن المحتملة لضمان التوافق
    jsonMap['name'] = newName;
    jsonMap['label'] = newName;
    if (jsonMap['overall'] != null) {
      jsonMap['overall']['label'] = newName;
    }
    
    raw[index] = jsonEncode(jsonMap);
    await prefs.setStringList(_key, raw);
  }

  Future<List<AnalysisResultModel>> fetchRecentDiagnostic() =>
      _apiServices.getRecentDiagnostic();

  Future<List<AnalysisResultModel>> fetchMyDiagnostic() =>
      _apiServices.getMyDiagnostic();

  Future<AnalysisResultModel> analysisImage(AnalysisImageRequestBody body) =>
      _apiServices.analysisImage(body);

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
