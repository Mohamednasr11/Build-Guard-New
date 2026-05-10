import 'package:build_guard/core/storage/secure_storage_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/models/user_model.dart';
import '../../../../core/network_service/api_result.dart';
import '../../../auth/login/data/model/change_password_request_body.dart';
import '../../data/model/profile_request_body.dart';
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
      success: (authResponse) {
        if (authResponse.user != null) {
          emit(ProfileSuccess(authResponse.user!));
        } else {
          emit(ProfileFailure('لم يتم العثور على بيانات المستخدم'));
        }
      },
      failure: (errorHandler) {
        emit(
          ProfileFailure(
            errorHandler.apiErrorModel.message ?? 'حدث خطأ غير معروف',
          ),
        );
      },
    );
  }

  Future<void> updateProfile({
    String? newFullName,
    String? imagePath,
  }) async {

    final currentState = state;

    if (currentState is ProfileSuccess) {
      emit(ProfileUpdating(currentState.user));
    }

    final currentEmail = await SecureStorageService.getEmail();
    final currentPhone = await SecureStorageService.getPhoneNumber();
    final currentFullName = await SecureStorageService.getFullName();
    final currentImage = await SecureStorageService.getProfileImage();

    final requestBody = ProfileRequestBody(
      fullName: newFullName ?? currentFullName,
      image: imagePath ?? currentImage,
      email: currentEmail,
      phoneNumber: currentPhone,
    );

    final result = await _profileRepo.updateProfile(requestBody);

    result.when(
      success: (authResponse) async {
        if (authResponse.user != null) {

          await SecureStorageService.saveFullName(
            authResponse.user!.fullName ?? '',
          );

          if (authResponse.user!.image != null) {
            await SecureStorageService.saveProfileImage(
              authResponse.user!.image!,
            );
          }

          emit(ProfileUpdated(authResponse.user!));

          emit(ProfileSuccess(authResponse.user!));

        } else {
          emit(ProfileFailure('فشل في تحديث البيانات'));
        }
      },
      failure: (errorHandler) {
        emit(
          ProfileFailure(
            errorHandler.apiErrorModel.message ??
                'حدث خطأ غير معروف',
          ),
        );
      },
    );
  }
  Future<void> changePassword({required String oldPassword, required String newPassword}) async {
    emit(ProfileLoading());
    final requestBody = ChangePasswordRequestBody(
      oldPassword: oldPassword,
      newPassword: newPassword,
    );
    final result = await _profileRepo.changePassword(requestBody);
    result.when(
      success: (authResponse) {
        emit(
          ProfileChangePasswordSuccess(
            authResponse.message ?? 'تم تغيير كلمة المرور بنجاح',
          ),
        );
      },
      failure: (errorHandler) {
        emit(
          ProfileFailure(
            errorHandler.apiErrorModel.message ??
                'حدث خطأ في تغيير كلمة المرور',
          ),
        );
      },
    );
  }

  Future<void> deactivateAccount() async {
    emit(ProfileLoading());
    final result = await _profileRepo.deactivateProfile();
    result.when(
      success: (authResponse) async {
        await SecureStorageService.clearData();
        emit(
          ProfileDeactivateSuccess(
            authResponse.message ?? 'تم إلغاء تنشيط الحساب بنجاح',
          ),
        );
      },
      failure: (errorHandler) {
        emit(
          ProfileFailure(
            errorHandler.apiErrorModel.message ?? 'حدث خطأ في إلغاء التنشيط',
          ),
        );
      },
    );
  }
}
