import 'package:build_guard/core/network_service/api_error_handler.dart';
import 'package:build_guard/core/network_service/api_services.dart';
import 'package:build_guard/feature/auth/login/data/model/login_request_body.dart';
import 'package:build_guard/feature/auth/login/data/model/login_response_body.dart';

import '../../../../../core/network_service/api_result.dart';

class LoginRepo {
  final ApiServices _apiServices;

  LoginRepo(this._apiServices);

  Future<ApiResult<LoginResponseBody>> logIn(
    LoginRequestBody loginRequestBody,
  ) async {
    try {
      final response = await _apiServices.logIn(loginRequestBody);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
