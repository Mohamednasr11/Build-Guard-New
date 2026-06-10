import 'package:build_guard/core/network_service/api_error_handler.dart';
import 'package:build_guard/core/network_service/api_result.dart';
import 'package:build_guard/feature/AiAnalysis/data/ai_analysis_datasource.dart';
import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';

class AiAnalysisRepository {
  final AiAnalysisDatasource _datasource;

  AiAnalysisRepository(this._datasource);

  Future<ApiResult<AnalysisResultModel>> analyzeImage(String imagePath) async {
    try {
      final result = await AiAnalysisDatasource.analyzeImage(imagePath);
      return ApiResult.success(result);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
