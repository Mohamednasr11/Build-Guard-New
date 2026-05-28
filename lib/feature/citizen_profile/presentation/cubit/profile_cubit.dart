import 'package:build_guard/core/storage/secure_storage_service.dart';
import 'package:build_guard/feature/provider/provider_profile/database/provider_database.dart';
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
      success: (authResponse) async {
        if (authResponse.user != null) {
          final user = authResponse.user!;
          
          // Save to local database
          if (user.role == 'ENGINEER' || user.role == 'PROVIDER' || user.role == '1') {
            await DatabaseHelper.instance.insertProviders({
              'name': user.fullName ?? '',
              'email': user.email ?? '',
              'phone': user.phoneNumber ?? '',
              'password': '',
              'image': user.image,
              'profession': user.role,
            });
          }

          emit(ProfileSuccess(user));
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
          final user = authResponse.user!;

          await SecureStorageService.saveFullName(
            user.fullName ?? '',
          );

          if (user.image != null) {
            await SecureStorageService.saveProfileImage(
              user.image!,
            );
          }

          // Update local database
          if (user.role == 'ENGINEER' || user.role == 'PROVIDER' || user.role == '1') {
            await DatabaseHelper.instance.insertProviders({
              'name': user.fullName ?? '',
              'email': user.email ?? '',
              'phone': user.phoneNumber ?? '',
              'password': '',
              'image': user.image,
              'profession': user.role,
            });
          }

          emit(ProfileUpdated(user));
          emit(ProfileSuccess(user));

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
