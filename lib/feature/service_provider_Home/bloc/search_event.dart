import 'package:equatable/equatable.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';

enum SearchFilter { all, available }

abstract class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object?> get props => [];
}

class LoadProviders extends SearchEvent {
  final List<Provider> providers;

  const LoadProviders(this.providers);

  @override
  List<Object?> get props => [providers];
}

class SearchQueryChanged extends SearchEvent {
  final String query;

  const SearchQueryChanged(this.query);

  @override
  List<Object?> get props => [query];
}

class SearchQueryCleared extends SearchEvent {
  const SearchQueryCleared();
}
class PerformSearchRequested extends SearchEvent {
  const PerformSearchRequested();
}

class SearchQueryFiltered extends SearchEvent {
  final SearchFilter filter;

  const SearchQueryFiltered(this.filter);

  @override
  List<Object?> get props => [filter];
}