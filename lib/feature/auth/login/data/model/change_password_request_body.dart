
import 'package:freezed_annotation/freezed_annotation.dart';
part 'change_password_request_body.g.dart';

@JsonSerializable()
class ChangePasswordRequestBody {
  final String oldPassword;
  final String newPassword;

  const ChangePasswordRequestBody({
    required this.newPassword,
    required this.oldPassword,
  });
  factory ChangePasswordRequestBody.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordRequestBodyFromJson(json);
  Map<String, dynamic> toJson() => _$ChangePasswordRequestBodyToJson(this);
}
