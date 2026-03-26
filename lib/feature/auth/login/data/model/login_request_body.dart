import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_request_body.g.dart';

@JsonSerializable()
class LoginRequestBody {
  final String? email;
  final String? password;

  const LoginRequestBody({required this.email, required this.password});
  factory LoginRequestBody.fromJson(Map<String, dynamic> json) {
    return _$LoginRequestBodyFromJson(json);
  }
  Map<String,dynamic>toJson(){
    return _$LoginRequestBodyToJson(this);
  }

}