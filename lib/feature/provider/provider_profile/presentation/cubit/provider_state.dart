import 'package:build_guard/feature/provider/provider_profile/data/model/provider_entity.dart';
import 'package:equatable/equatable.dart';

abstract class ProviderState extends Equatable {
  const ProviderState();

  @override
  List<Object?> get props => [];
}

class ProviderInitial extends ProviderState {}

class ProviderLoading extends ProviderState {}

class ProviderLoaded extends ProviderState {
  final List<ProviderEntity> providers;

  const ProviderLoaded(this.providers);

  @override
  List<Object?> get props => [providers];
}

class ProviderSingleLoaded extends ProviderState {
  final ProviderEntity provider;

  const ProviderSingleLoaded(this.provider);

  @override
  List<Object?> get props => [provider];
}

class ProviderSuccess extends ProviderState {
  final String message;

  const ProviderSuccess(this.message);

  @override
  List<Object?> get props => [message];
}

class ProviderError extends ProviderState {
  final String message;

  const ProviderError(this.message);

  @override
  List<Object?> get props => [message];
}
