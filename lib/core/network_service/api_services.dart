import 'dart:io';

import 'package:build_guard/feature/AiAnalysis/data/model/image_request_body.dart';
import 'package:build_guard/feature/auth/verify/data/model/verify_request_body.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';

import '../../feature/AiAnalysis/data/model/analysis_result_model.dart';
import '../../feature/auth/SignUp/data/model/sign_up_request_body.dart';
import '../../feature/auth/login/data/model/change_password_request_body.dart';
import '../../feature/auth/login/data/model/login_request_body.dart';
import '../../feature/auth/login/data/model/login_with_google_request_body.dart';
import '../../feature/auth/reset_password/data/model/reset_password_request_body.dart';
import '../../feature/citizen_profile/data/model/profile_request_body.dart';
import '../../feature/provider/home/data/model/provider_request_body.dart';
import '../models/auth_response.dart';
import '../models/message_response.dart';
import '../models/provider_response.dart';
import 'api_endpoints.dart';

part 'api_services.g.dart';

@RestApi(baseUrl: ApiEndpoints.baseUrl)
abstract class ApiServices {
  factory ApiServices(Dio dio, {String baseUrl}) = _ApiServices;

  /// ─── Auth ───────────────────────────────────────────
  @POST(ApiEndpoints.signUp)
  Future<AuthResponse> signUp(@Body() SignUpRequestBody body);

  @POST(ApiEndpoints.logIn)
  Future<AuthResponse> logIn(@Body() LoginRequestBody body);

  @POST(ApiEndpoints.socialLogin)
  Future<AuthResponse> socialLoginWithGoogle(@Body() LoginWithGoogleRequestBody body);

  @POST(ApiEndpoints.verify)
  Future<MessageResponse> verify(@Body() VerifyRequestBody body);

  @POST(ApiEndpoints.resetPassword)
  Future<MessageResponse> resetPassword(@Body() ResetPasswordRequestBody body);

  @POST(ApiEndpoints.logout)
  Future<MessageResponse> logout();

  /// ─── Profile ────────────────────────────────────────
  @GET(ApiEndpoints.profile)
  Future<AuthResponse> getProfile();

  @PUT(ApiEndpoints.profile)
  Future<AuthResponse> updateProfile(@Body() ProfileRequestBody body);

  @POST(ApiEndpoints.uploadProfileImage)
  @MultiPart()
  Future<AuthResponse> uploadImage(@Part(name: "file") File image);

  @POST(ApiEndpoints.changePassword)
  Future<AuthResponse> updatePassword(@Body() ChangePasswordRequestBody body);

  @POST(ApiEndpoints.deactivateAccount)
  Future<AuthResponse> deactivateProfile();

  /// ─── Diagnostic ─────────────────────────────────────
  @POST(ApiEndpoints.analyze)
  Future<AnalysisResultModel> analysisImage(@Body() AnalysisImageRequestBody body);

  @GET(ApiEndpoints.recentDiagnostics)
  Future<List<AnalysisResultModel>> getRecentDiagnostic();

  @GET(ApiEndpoints.diagnosticById)
  Future<AnalysisResultModel> getDiagnosticById(@Path("id") String id);

  @GET(ApiEndpoints.myDiagnostics)
  Future<List<AnalysisResultModel>> getMyDiagnostic();

  /// ─── Provider ───────────────────────────────────────
  @POST(ApiEndpoints.createProviderAccount)
  Future<ProviderResponse> createProviderAccount(
    @Body() ProviderRequestBody body,
  );
}
