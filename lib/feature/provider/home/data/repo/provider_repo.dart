import 'package:build_guard/core/models/provider_response.dart';
import 'package:build_guard/core/network_service/api_result.dart';
import 'package:build_guard/core/network_service/api_services.dart';
import 'package:build_guard/feature/provider/home/data/model/provider_request_body.dart';

import '../../../../../core/network_service/api_error_handler.dart';

class ProviderRepo {
  final ApiServices _apiServices;

  ProviderRepo(this._apiServices);

  Future<ApiResult<ProviderResponse>> createProviderAccount(
    ProviderRequestBody providerRequestBody,
  ) async {
    try {
      final response = await _apiServices.createProviderAccount(providerRequestBody);
      return ApiResult.success(response);
    } catch (e) {
      return ApiResult.failure(ErrorHandler.handle(e));
    }
  }
}
