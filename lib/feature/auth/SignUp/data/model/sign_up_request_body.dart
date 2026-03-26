import 'package:freezed_annotation/freezed_annotation.dart';
part 'sign_up_request_body.g.dart';
@JsonSerializable()
class SignUpRequestBody {
  final String? userName;
  final String?fullName;
  final String? email;
  final String? password;
  const SignUpRequestBody({
    this.userName,
    this.email,
    this.password,
    this.fullName
  });

  factory SignUpRequestBody.fromJson(Map<String, dynamic> json) =>
      _$SignUpRequestBodyFromJson(json);


  Map<String, dynamic> toJson() => _$SignUpRequestBodyToJson(this);
}

