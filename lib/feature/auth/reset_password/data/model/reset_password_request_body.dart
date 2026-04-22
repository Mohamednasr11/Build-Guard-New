import 'package:freezed_annotation/freezed_annotation.dart';
part 'reset_password_request_body.g.dart';

@JsonSerializable()

class ResetPasswordRequestBody {
  final String email;
  final String newPassword;
  final String confirmPassword;

  const ResetPasswordRequestBody({
    required this.email,
    required this.newPassword,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() => {
    'email': email,
    'newPassword': newPassword,
    'confirmPassword': confirmPassword,
  };
}
