import 'dart:convert';
import 'dart:io';

import 'package:build_guard/core/network_service/api_endpoints.dart';
import 'package:http/http.dart' as http;

import 'model/analysis_result_model.dart';

class AiAnalysisDatasource {
  // Send Image File To the api and returns the full analysis result
  static Future<AnalysisResultModel> analyzeImage(String imagePath) async {
    final file = File(imagePath);
    if (!await file.exists()) {
      throw Exception('Image file not found: $imagePath');
    }
    final request = http.MultipartRequest(
      'POST',
      Uri.parse(ApiEndpoints.analyze),
    );
    request.files.add(await http.MultipartFile.fromPath('file', imagePath));
    final streamedResponse = await request.send().timeout(
      const Duration(seconds: 60),
    );
    final response = await http.Response.fromStream(streamedResponse);
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return AnalysisResultModel.fromJson(json, imagePath: imagePath);
    } else {
      throw Exception(
        'API error ${response.statusCode}: ${response.body}',
      );
    }
  }
}
