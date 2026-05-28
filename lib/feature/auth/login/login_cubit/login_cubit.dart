import 'package:build_guard/core/models/auth_response.dart';
import 'package:build_guard/core/network_service/api_result.dart';
import 'package:build_guard/feature/auth/login/data/repo/login_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/storage/secure_storage_service.dart';
import '../../../provider/provider_profile/database/provider_database.dart';
import '../data/model/login_request_body.dart';
import '../data/model/login_with_google_request_body.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  static LoginCubit get(BuildContext context) =>
      BlocProvider.of<LoginCubit>(context);

  final LoginRepo _loginRepo;

  LoginCubit(this._loginRepo) : super(LoginInitial());

  Future<void> logIn({required String email, required String password}) async {
    emit(LoginLoading());
    final result = await _loginRepo.logIn(
      LoginRequestBody(email: email, password: password),
    );

    result.when(
      success: (response) async => await _handleAuthSuccess(response),
      failure: (errorHandler) => emit(
        LoginFailure(errorHandler.apiErrorModel.message ?? 'Unknown error'),
      ),
    );
  }

  Future<void> loginWithGoogle(String idToken) async {
    emit(LoginLoading());
    final result = await _loginRepo.loginWithGoogle(
      LoginWithGoogleRequestBody(idToken: idToken),
    );

    result.when(
      success: (response) async => await _handleAuthSuccess(response),
      failure: (errorHandler) => emit(
        LoginFailure(errorHandler.apiErrorModel.message ?? 'Unknown error'),
      ),
    );
  }

  Future<void> _handleAuthSuccess(AuthResponse response) async {
    try {
      final user = response.user;

      if (user == null) {
        emit(LoginFailure('لم يتم العثور على بيانات المستخدم من الخادم'));
        return;
      }

      final timestamp = DateTime.now().toIso8601String();
      debugPrint(
        '--- [$timestamp] [LoginCubit] Success response role: ${user.role}, userId: ${user.userId} ---',
      );

      String roleStr = user.role ?? 'CITIZEN';
      if (roleStr == '0') {
        roleStr = 'CITIZEN';
      } else if (roleStr == '1') {
        roleStr = 'ENGINEER';
      } else if (roleStr == '2') {
        roleStr = 'GOVERNMENT';
      }

      if (response.token != null && user.userId != null) {
        await SecureStorageService.saveAuthData(
          token: response.token!,
          userId: user.userId!,
          fullName: user.fullName ?? '',
          email: user.email ?? '',
          role: roleStr,
          phoneNumber: user.phoneNumber,
          image: user.image,
          isVerified: response.isVerified,
        );

        // Save to local database for persistence if user is a provider/engineer
        if (roleStr == 'ENGINEER' || roleStr == 'PROVIDER') {
          await DatabaseHelper.instance.insertProviders({
            'name': user.fullName ?? '',
            'email': user.email ?? '',
            'phone': user.phoneNumber ?? '',
            'password': '', // No need to store password locally after login
            'image': user.image,
            'profession': roleStr,
          });
        }

        emit(LoginSuccess(response));
      } else {
        emit(LoginFailure('بيانات الدخول غير مكتملة (التوكن أو المعرف مفقود)'));
      }
    } catch (e) {
      emit(LoginFailure('حدث خطأ غير متوقع أثناء حفظ البيانات: $e'));
    }
  }
}