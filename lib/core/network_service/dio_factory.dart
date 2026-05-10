import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:dio/dio.dart';

import '../storage/secure_storage_service.dart';
import 'api_endpoints.dart';

class DioFactory {
  DioFactory._();

  static Dio? _dio;

  static Dio getDio() {
    Duration timeOut = const Duration(seconds: 60);
    if (_dio == null) {
      _dio = Dio();
      _dio!
        ..options.connectTimeout = timeOut
        ..options.receiveTimeout = timeOut
        ..options.baseUrl = ApiEndpoints.baseUrl;
      _addDioInterceptors();
    }
    return _dio!;
  }

  static void _addDioInterceptors() {
    _dio!.interceptors.addAll([
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await SecureStorageService.getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
            print("--- Current Token in Interceptor: $token ---");
          }
          handler.next(options);
        },
        onError: (DioException e, handler) async {
          if (e.response?.statusCode == 401) {
            print("--- [DioFactory] 401 Unauthorized detected ---");
            // هنا يمكن إضافة منطق Refresh Token إذا كان متوفراً في الـ API
            // حالياً سنقوم بتنبيه النظام بانتهاء صلاحية الجلسة
            await SecureStorageService.clearData();
          }
          handler.next(e);
        },
      ),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
      ),
    ]);
  }
}
