import 'package:build_guard/feature/auth/login/data/model/login_response_body.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';

import '../../feature/auth/login/data/model/login_request_body.dart';
import 'api_constants.dart';

part 'api_services.g.dart';
@RestApi(baseUrl: ApiEndpoints.baseUrl)
abstract class ApiServices {
  factory ApiServices(Dio dio, {String baseUrl}) = _ApiServices;
  @POST(ApiEndpoints.signUp)
  Future<SignUpResponse> signUp(@Body() SignUpRequestBody body);
  @POST(ApiEndpoints.logIn)
  Future<LoginResponseBody> logIn(@Body() LoginRequestBody body);
}
