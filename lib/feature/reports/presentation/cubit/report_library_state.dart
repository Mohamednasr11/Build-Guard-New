part of 'report_library_cubit.dart';


abstract class ReportLibraryState extends Equatable {
  @override
  List<Object> get props => [];
}

class ReportLibraryLoading extends ReportLibraryState {}
class ReportLibraryEmpty extends ReportLibraryState {}


class ReportLibraryLoaded extends ReportLibraryState {
  final List<AnalysisResultModel> reports;
  final RiskFilter activeFilter;
  final SortOrder activeSort;

  ReportLibraryLoaded({
    required this.reports,
    required this.activeFilter,
    required this.activeSort,
  });

  @override
  List<Object> get props => [reports, activeFilter, activeSort];
}

class ReportsLibraryError extends ReportLibraryState {
  final String errorMessage;

  ReportsLibraryError(this.errorMessage);

  @override
  List<Object> get props => [errorMessage];
}
