import 'package:equatable/equatable.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';
import 'search_event.dart';

abstract class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object?> get props => [];
}

// الحالة الأولية
class SearchInitialState extends SearchState {
  const SearchInitialState();
}

class SearchLoadingState extends SearchState {
  const SearchLoadingState();
}
class SearchSuccessState extends SearchState {
  final List<Provider> providers;

  const SearchSuccessState({required this.providers});

  @override
  List<Object?> get props => [providers];
}

class SearchErrorState extends SearchState {
  final String message;

  const SearchErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}

class SearchFilteredChangedState extends SearchState {
  final SearchFilter filter;

  const SearchFilteredChangedState({required this.filter});

  @override
  List<Object?> get props => [filter];
}