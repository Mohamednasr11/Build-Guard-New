import 'package:build_guard/feature/provider/home/data/model/provider_request_body.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

import '../../feature/auth/SignUp/data/model/sign_up_request_body.dart';
import '../../feature/auth/login/data/model/login_request_body.dart';
import '../../feature/auth/login/data/model/login_with_google_request_body.dart';
import '../models/auth_response.dart';
import '../models/message_response.dart';
import 'api_constants.dart';

part 'api_services.g.dart';

@RestApi(baseUrl: ApiEndpoints.baseUrl)
abstract class ApiServices {
  factory ApiServices(Dio dio, {String baseUrl}) = _ApiServices;

  @POST(ApiEndpoints.signUp)
  Future<AuthResponse> signUp(@Body() SignUpRequestBody body);

  @POST(ApiEndpoints.logIn)
  Future<AuthResponse> logIn(@Body() LoginRequestBody body);

  @POST(ApiEndpoints.socialLoginWithGoogle)
  Future<AuthResponse> socialLoginWithGoogle(
    @Body() LoginWithGoogleRequestBody body,
  );

  @POST(ApiEndpoints.verify)
  Future<MessageResponse> verify();

  @POST(ApiEndpoints.logout)
  Future<MessageResponse> logout();

  @POST(ApiEndpoints.resetPassword)
  Future<MessageResponse> resetPassword();

  @POST(ApiEndpoints.createProviderAccount)
  Future<ProviderRequestBody> createProviderAccount(
    @Body() ProviderRequestBody providerRequestBody,
  );
}
