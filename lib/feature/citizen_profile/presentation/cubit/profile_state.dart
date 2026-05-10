part of 'profile_cubit.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}


class ProfileLoading extends ProfileState {}


class ProfileSuccess extends ProfileState {
  final UserModel user;

  ProfileSuccess(this.user);
}


class ProfileUpdating extends ProfileState {
  final UserModel user;

  ProfileUpdating(this.user);
}


class ProfileUpdated extends ProfileState {
  final UserModel user;

  ProfileUpdated(this.user);
}


class ProfileChangePasswordSuccess extends ProfileState {
  final String message;

  ProfileChangePasswordSuccess(this.message);
}


class ProfileDeactivateSuccess extends ProfileState {
  final String message;

  ProfileDeactivateSuccess(this.message);
}

class ProfileFailure extends ProfileState {
  final String message;

  ProfileFailure(this.message);
}