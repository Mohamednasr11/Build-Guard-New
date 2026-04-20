import 'package:build_guard/core/models/auth_response.dart';
import 'package:build_guard/core/network_service/api_result.dart';
import 'package:build_guard/feature/auth/login/data/repo/login_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/storage/secure_storage_service.dart';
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
    debugPrint('--- [LoginCubit] Success response role: ${response.role} ---');

    if (response.token != null && response.userId != null) {
      await SecureStorageService.saveAuthData(
        token: response.token!,
        userId: response.userId!,
        fullName: response.fullName ?? '',
        email: response.email ?? '',
        role: response.role ?? 0,
      );
      emit(LoginSuccess(response));
    } else {
      emit(LoginFailure('بيانات الدخول غير مكتملة من الخادم'));
    }
  }
}