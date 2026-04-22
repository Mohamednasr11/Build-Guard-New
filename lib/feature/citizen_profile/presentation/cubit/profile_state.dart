part of 'profile_cubit.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileSuccess extends ProfileState {
  final AuthResponse profileData;

  ProfileSuccess(this.profileData);
}

class ProfileFailure extends ProfileState {
  final String message;

  ProfileFailure(this.message);
}
