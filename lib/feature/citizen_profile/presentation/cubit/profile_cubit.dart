import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/models/auth_response.dart';
import '../../../../core/network_service/api_result.dart';
import '../../data/repos/profile_repo.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepo _profileRepo;

  ProfileCubit(this._profileRepo) : super(ProfileInitial());

  static ProfileCubit get(BuildContext context) =>
      BlocProvider.of<ProfileCubit>(context);

  Future<void> getProfile() async {
    emit(ProfileLoading());
    final result = await _profileRepo.getProfile();
    result.when(
      success: (response) => emit(ProfileSuccess(response)),
      failure: (errorHandler) => emit(
        ProfileFailure(errorHandler.apiErrorModel.message ?? 'Unknown error'),
      ),
    );
  }
}
