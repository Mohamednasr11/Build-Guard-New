part of 'provider_home_cubit.dart';

abstract class ProviderHomeState {}

class ProviderHomeInitial extends ProviderHomeState {}

class ProviderHomeLoading extends ProviderHomeState {}

class ProviderHomeSuccess extends ProviderHomeState {
  final ProviderResponse providerResponse;
  ProviderHomeSuccess(this.providerResponse);
}

class ProviderHomeFailure extends ProviderHomeState {
  final String errorMessage;

  ProviderHomeFailure(this.errorMessage);
}
