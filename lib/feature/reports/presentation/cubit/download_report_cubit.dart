import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../AiAnalysis/data/model/analysis_result_model.dart';
import '../widgets/pdf_generator_service.dart';
import 'download_report_state.dart';

class DownloadReportCubit extends Cubit<DownloadReportState> {
  final PdfGeneratorService _pdfService;

  DownloadReportCubit(this._pdfService) : super(DownloadReportInitial());

  Future<void> downloadReport(AnalysisResultModel report) async {
    emit(DownloadReportLoading());
    try {
      final file = await _pdfService.generateAndSave(report);
      emit(DownloadReportSuccess(file.path));
    } catch (e) {
      emit(DownloadReportFailure(e.toString()));
    }
  }
}