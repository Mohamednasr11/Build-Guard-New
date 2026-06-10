import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:flutter/foundation.dart';

@immutable
abstract class AiAnalysisState {}

class AiAnalysisInitial extends AiAnalysisState {}

class AiAnalysisLoading extends AiAnalysisState {}

class AiAnalysisSuccess extends AiAnalysisState {
  final AnalysisResultModel result;
  AiAnalysisSuccess(this.result);
}

class AiAnalysisFailure extends AiAnalysisState {
  final String errorMessage;
  AiAnalysisFailure(this.errorMessage);
}
