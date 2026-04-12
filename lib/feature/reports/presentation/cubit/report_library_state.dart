part of 'report_library_cubit.dart';

sealed class ReportLibraryState extends Equatable {
  const ReportLibraryState();
}

class ReportLibraryLoading extends ReportLibraryState {
  @override
  List<Object?> get props => [];
}

class ReportLibraryEmpty extends ReportLibraryState {
  @override
  List<Object?> get props => [];
}

class ReportLibraryLoaded extends ReportLibraryState {
  final List<AnalysisResultModel> reports;
  final RiskFilter activeFilter;
  final SortOrder activeSort;
  final String? selectedReportId;

  const ReportLibraryLoaded({
    required this.reports,
    required this.activeFilter,
    required this.activeSort,
    this.selectedReportId,
  });

  @override
  List<Object?> get props => [
    reports,
    activeFilter,
    activeSort,
    selectedReportId,
  ];
}

class ReportsLibraryError extends ReportLibraryState {
  final String errorMessage;

  const ReportsLibraryError(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}