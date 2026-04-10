import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';
import 'package:build_guard/feature/service_provider_Home/models/service_status.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final List<Provider> _allProviders = [];
  String _currentQuery = '';
  SearchFilter _currentFilter = SearchFilter.all;
  Timer? _debounceTimer;

  SearchBloc() : super(const SearchInitialState()) {
    on<SearchQueryChanged>(_onSearchQueryChanged);
    on<SearchQueryCleared>(_onSearchQueryCleared);
    on<SearchQueryFiltered>(_onSearchQueryFiltered);
    on<LoadProviders>(_onLoadProviders);
    on<PerformSearchRequested>(_onPerformSearchRequested);
  }

  // تحميل البيانات
  void _onLoadProviders(LoadProviders event, Emitter<SearchState> emit) {
    _allProviders.clear();
    _allProviders.addAll(event.providers);

    add(const PerformSearchRequested());
  }

  void _onSearchQueryChanged(
      SearchQueryChanged event,
      Emitter<SearchState> emit,
      ) {
    _currentQuery = event.query.trim().toLowerCase();

    _debounceTimer?.cancel();

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      add(const PerformSearchRequested());
    });

    emit(const SearchLoadingState());
  }

  void _onSearchQueryCleared(
      SearchQueryCleared event,
      Emitter<SearchState> emit,
      ) {
    _currentQuery = '';
    _debounceTimer?.cancel();
    add(const PerformSearchRequested());
  }

  void _onSearchQueryFiltered(
      SearchQueryFiltered event,
      Emitter<SearchState> emit,
      ) {
    _currentFilter = event.filter;
    add(const PerformSearchRequested());
  }

  void _onPerformSearchRequested(
      PerformSearchRequested event,
      Emitter<SearchState> emit,
      ) {
    _performSearch(emit);
  }

  void _performSearch(Emitter<SearchState> emit) {
    try {
      var results = _allProviders;

      if (_currentQuery.isNotEmpty) {
        results = results.where((provider) {
          return provider.name.toLowerCase().contains(_currentQuery) ||
              provider.profession.toLowerCase().contains(_currentQuery);
        }).toList();
      }

      if (_currentFilter == SearchFilter.available) {
        results = results.where((provider) {
          return provider.status is AvailableStatus;
        }).toList();
      }

      emit(SearchSuccessState(providers: results));
    } catch (e) {
      emit(SearchErrorState(message: e.toString()));
    }
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}