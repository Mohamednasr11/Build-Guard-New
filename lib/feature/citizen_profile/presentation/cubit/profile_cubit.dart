import 'dart:convert';
import 'dart:io';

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
    debugPrint('--- [Cubit] updateProfile called ---');
    final currentState = state;

    if (currentState is ProfileSuccess) {
      emit(ProfileUpdating(currentState.user));
    }

    // التحقق من حجم الصورة إذا كانت موجودة (مثلاً بحد أقصى 5 ميجابايت)
    if (imagePath != null && imagePath.isNotEmpty && !imagePath.startsWith('http')) {
      debugPrint('--- [Cubit] Checking image: $imagePath ---');
      final file = File(imagePath);
      final sizeInBytes = await file.length();
      final sizeInMb = sizeInBytes / (1024 * 1024);
      debugPrint('--- [Cubit] Image size: $sizeInMb MB ---');

      if (sizeInMb > 5) {
        debugPrint('--- [Cubit] Image too large! ---');
        emit(ProfileFailure('حجم الصورة كبير جداً، يرجى اختيار صورة أقل من 5 ميجابايت'));
        if (currentState is ProfileSuccess) emit(ProfileSuccess(currentState.user));
        return;
      }

      // التحقق من الامتداد
      final extension = imagePath.split('.').last.toLowerCase();
      debugPrint('--- [Cubit] Image extension: $extension ---');
      if (!['jpg', 'jpeg', 'png'].contains(extension)) {
        debugPrint('--- [Cubit] Unsupported extension! ---');
        emit(ProfileFailure('صيغة الصورة غير مدعومة، يرجى اختيار JPG أو PNG'));
        if (currentState is ProfileSuccess) emit(ProfileSuccess(currentState.user));
        return;
      }
    }

    final currentEmail = await SecureStorageService.getEmail();
    final currentPhone = await SecureStorageService.getPhoneNumber();
    final currentFullName = await SecureStorageService.getFullName();
    final currentImage = await SecureStorageService.getProfileImage();

    debugPrint('--- [Cubit] Preparing RequestBody ---');


    final requestBody = ProfileRequestBody(
      fullName: newFullName ?? currentFullName,
      image: currentImage, // نحافظ على الرابط الحالي للصورة
      email: currentEmail,
      phoneNumber: currentPhone,
    );

    debugPrint('--- [Cubit] Calling Repo.updateProfile ---');
    final result = await _profileRepo.updateProfile(requestBody);

    result.when(
      success: (authResponse) async {
        debugPrint('--- [Cubit] Update Success! ---');
        if (authResponse.user != null) {
          final user = authResponse.user!;

          // حفظ البيانات الجديدة محلياً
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
        debugPrint('--- [Cubit] Update Failed: ${errorHandler.apiErrorModel.message} ---');
        emit(
          ProfileFailure(
            errorHandler.apiErrorModel.message ??
                'حدث خطأ غير معروف',
          ),
        );
        if (currentState is ProfileSuccess) {
          emit(ProfileSuccess(currentState.user));
        }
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
