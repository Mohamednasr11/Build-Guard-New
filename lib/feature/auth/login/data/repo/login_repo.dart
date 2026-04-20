import 'package:build_guard/core/models/auth_response.dart';
import 'package:build_guard/core/network_service/api_error_handler.dart';
import 'package:build_guard/core/network_service/api_services.dart';
import 'package:build_guard/feature/auth/login/data/model/login_request_body.dart';

import '../../../../../core/network_service/api_result.dart';
import '../model/login_with_google_request_body.dart';

class LoginRepo {
  final ApiServices _apiServices;

  LoginRepo(this._apiServices);

  Future<ApiResult<AuthResponse>> logIn(
    LoginRequestBody loginRequestBody,
  ) async {
    try {
      final response = await _apiServices.logIn(loginRequestBody);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  Future<ApiResult<AuthResponse>> loginWithGoogle(
    LoginWithGoogleRequestBody loginWithGoogleRequestBody,
  ) async {
    try {
      final response = await _apiServices.socialLoginWithGoogle(
        loginWithGoogleRequestBody,
      );
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
