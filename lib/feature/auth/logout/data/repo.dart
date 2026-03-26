// lib/feature/auth/logout/data/repo/logout_repo.dart
import 'package:build_guard/core/models/message_response.dart';
import 'package:build_guard/core/network_service/api_error_handler.dart';
import 'package:build_guard/core/network_service/api_result.dart';
import 'package:build_guard/core/network_service/api_services.dart';

import '../../../../core/storage/secure_storage_service.dart';

class LogoutRepo {
  final ApiServices _apiServices;
  const LogoutRepo(this._apiServices);

  Future<ApiResult<MessageResponse>> logout() async {
    try {
      final response = await _apiServices.logout();
      await SecureStorageService.clearData();
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}