import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_up_request_body.g.dart';

@JsonSerializable()
class SignUpRequestBody {
  final String? fullName;
  final String? email;
  final String? password;
  final int? role;
  final String? phoneNumber;

  const SignUpRequestBody({
    this.email,
    this.password,
    this.fullName,
    this.role,
    this.phoneNumber,
  });

  factory SignUpRequestBody.fromJson(Map<String, dynamic> json) =>
      _$SignUpRequestBodyFromJson(json);

  Map<String, dynamic> toJson() => _$SignUpRequestBodyToJson(this);
}
