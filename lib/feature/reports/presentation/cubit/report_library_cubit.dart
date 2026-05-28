import 'package:build_guard/feature/AiAnalysis/data/model/analysis_result_model.dart';
import 'package:build_guard/feature/reports/data/repo/report_repo.dart';
import 'package:build_guard/feature/reports/domain/filter_sort_enums.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'report_library_state.dart';

class ReportLibraryCubit extends Cubit<ReportLibraryState> {
  final ReportRepo _repo;
  AnalysisResultModel? _selectedReport;

  AnalysisResultModel? get selectedReport => _selectedReport;

  static ReportLibraryCubit get(context) => BlocProvider.of(context);

  ReportLibraryCubit(this._repo) : super(ReportLibraryLoading());

  List<AnalysisResultModel> _allReports = [];
  RiskFilter _activeFilter = RiskFilter.all;
  SortOrder _activeSort = SortOrder.newest;

  // ── Load ──────────────────────────────────────────────────────────────────
  Future<void> loadReports() async {
    emit(ReportLibraryLoading());
    try {
      _allReports = await _repo.fetchReports();
      _emitFiltered();
    } catch (e) {
      emit(ReportsLibraryError('Failed to load reports'));
    }
  }

  // ── Delete ────────────────────────────────────────────────────────────────
  Future<void> deleteReport(String id) async {
    await _repo.deleteReport(id);
    _allReports.removeWhere((r) => r.id == id);
    if (_selectedReport?.id == id) _selectedReport = null;
    _emitFiltered();
  }

  // ── Rename ────────────────────────────────────────────────────────────────
  Future<void> renameReport(String id, String newName) async {
    try {
      await _repo.renameReport(id, newName);
      await loadReports();
    } catch (e) {
      emit(ReportsLibraryError('Failed to rename report: $e'));
    }
  }

  // ── Filter & Sort ─────────────────────────────────────────────────────────
  void applyFilterAndSort(RiskFilter filter, SortOrder sort) {
    _activeFilter = filter;
    _activeSort = sort;
    _emitFiltered();
  }

  void resetFilterAndSort() {
    _activeFilter = RiskFilter.all;
    _activeSort = SortOrder.newest;
    _emitFiltered();
  }

  // ── Toggle Selection ──────────────────────────────────────────────────────
  void toggleSelection(AnalysisResultModel report) {
    if (_selectedReport?.id == report.id) {
      _selectedReport = null;
    } else {
      _selectedReport = report;
    }
    _emitFiltered();
  }

  // ── Private ───────────────────────────────────────────────────────────────
  void _emitFiltered() {
    final filtered = _applyFilter(_allReports);
    final sorted = _applySort(filtered);

    if (sorted.isEmpty) {
      emit(ReportLibraryEmpty());
    } else {
      emit(
        ReportLibraryLoaded(
          reports: sorted,
          activeFilter: _activeFilter,
          activeSort: _activeSort,
          selectedReportId: _selectedReport?.id,
        ),
      );
    }
  }

  AnalysisResultModel? getReportById(String id) {
    try {
      return _allReports.firstWhere((r) => r.id == id);
    } catch (e) {
      return null;
    }
  }

  List<AnalysisResultModel> _applyFilter(List<AnalysisResultModel> list) {
    if (_activeFilter == RiskFilter.all) return list;
    return list.where((r) {
      final label = (r.overallLabel).toLowerCase();
      return switch (_activeFilter) {
        RiskFilter.critical => label.contains('critical'),
        RiskFilter.warning =>
          label.contains('moderate') ||
              label.contains('significant') ||
              label.contains('high'),
        RiskFilter.safe => label.contains('safe') || label.contains('low'),
        RiskFilter.all => true,
      };
    }).toList();
  }

  List<AnalysisResultModel> _applySort(List<AnalysisResultModel> list) {
    final sorted = List<AnalysisResultModel>.from(list);
    sorted.sort(
      (a, b) => _activeSort == SortOrder.newest
          ? b.timestamp.compareTo(a.timestamp)
          : a.timestamp.compareTo(b.timestamp),
    );
    return sorted;
  }
}
