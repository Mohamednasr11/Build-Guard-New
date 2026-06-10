import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/network_service/api_result.dart';
import '../../data/repo/ai_analysis_repo.dart';
import 'ai_analysis_state.dart';

class AiAnalysisCubit extends Cubit<AiAnalysisState> {
  final AiAnalysisRepository _repository;

  AiAnalysisCubit(this._repository) : super(AiAnalysisInitial());

  Future<void> analyzeImage(String imagePath) async {
    emit(AiAnalysisLoading());
    final result = await _repository.analyzeImage(imagePath);
    
    result.when(
      success: (analysisModel) {
        emit(AiAnalysisSuccess(analysisModel));
      },
      failure: (errorHandler) {
        debugPrint('AiAnalysis Error: ${errorHandler.apiErrorModel.message}');
        emit(AiAnalysisFailure(
          errorHandler.apiErrorModel.message ?? 'حدث خطأ أثناء التحليل',
        ));
      },
    );
  }
}
