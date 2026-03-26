import 'package:build_guard/core/models/auth_response.dart';
import 'package:build_guard/core/network_service/api_error_handler.dart';
import 'package:build_guard/core/network_service/api_result.dart';
import 'package:build_guard/core/network_service/api_services.dart';
import 'package:build_guard/feature/auth/SignUp/data/model/sign_up_request_body.dart';

class SignUpRepo {
  final ApiServices _apiServices;

  const SignUpRepo(this._apiServices);

  Future<ApiResult<AuthResponse>> signUp(
    SignUpRequestBody signUpRequestBody,
  ) async {
    try {
      final response = await _apiServices.signUp(signUpRequestBody);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
