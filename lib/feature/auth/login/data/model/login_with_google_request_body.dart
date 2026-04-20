import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_with_google_request_body.g.dart';

@JsonSerializable()
class LoginWithGoogleRequestBody {
  final String? idToken;
  final String role;
  final String provider;

  const LoginWithGoogleRequestBody({
    required this.idToken,
    this.role = "CITIZEN",
    this.provider = "google",
  });
  factory LoginWithGoogleRequestBody.fromJson(Map<String, dynamic> json) {
    return _$LoginWithGoogleRequestBodyFromJson(json);
  }
  Map<String,dynamic>toJson(){
    return _$LoginWithGoogleRequestBodyToJson(this);
  }
}
