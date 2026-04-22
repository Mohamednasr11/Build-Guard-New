import 'package:build_guard/core/models/auth_response.dart';
import 'package:build_guard/core/network_service/api_result.dart';
import 'package:build_guard/core/network_service/api_services.dart';

import '../../../../../core/network_service/api_error_handler.dart';
import '../model/profile_request_body.dart';

class ProfileRepo {
  final ApiServices _apiServices;

  const ProfileRepo(this._apiServices);

  // get profile
  Future<ApiResult<AuthResponse>> getProfile() async {
    try {
      final response = await _apiServices.getProfile();
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  // update profile
  Future<ApiResult<AuthResponse>> updateProfile(
    ProfileRequestBody profileRequestBody,
  ) async {
    try {
      final response = await _apiServices.updateProfile(profileRequestBody);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  // update password
  Future<ApiResult<AuthResponse>> updatePassword(
    ProfileRequestBody profileRequestBody,
  ) async {
    try {
      final response = await _apiServices.updatePassword(profileRequestBody);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }

  // deactivate profile
  Future<ApiResult<AuthResponse>> deactivateProfile(
    ProfileRequestBody profileRequestBody,
  ) async {
    try {
      final response = await _apiServices.deactivateProfile(profileRequestBody);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
