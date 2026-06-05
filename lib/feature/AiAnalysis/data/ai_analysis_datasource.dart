import 'dart:io';
import 'package:build_guard/core/network_service/api_endpoints.dart';
import 'package:build_guard/core/network_service/dio_factory.dart';
import 'package:dio/dio.dart';
import 'model/analysis_result_model.dart';

class AiAnalysisDatasource {
  static Future<AnalysisResultModel> analyzeImage(String imagePath) async {
    if (imagePath.isEmpty) {
      throw Exception('من فضلك قم باختيار صورة أولاً');
    }

    final file = File(imagePath);
    if (!await file.exists()) {
      throw Exception('ملف الصورة غير موجود: $imagePath');
    }

    final dio = DioFactory.getDio();
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(imagePath, filename: imagePath.split('/').last),
    });

    final response = await dio.post(
      ApiEndpoints.analyze,
      data: formData,
      options: Options(
        sendTimeout: const Duration(seconds: 120),
        receiveTimeout: const Duration(seconds: 120),
      ),
    );

    if (response.statusCode == 200) {
      return AnalysisResultModel.fromJson(response.data as Map<String, dynamic>, imagePath: imagePath);
    } else {
      throw Exception('فشل الاتصال بخادم الذكاء الاصطناعي (${response.statusCode})');
    }
  }
}
