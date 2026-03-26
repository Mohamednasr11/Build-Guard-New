import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_response.g.dart';

@JsonSerializable()
class AuthResponse {
  final String? token;
  final String? userId;
  final String? userName;
  final int? role;
  final bool? isVerified;

  const AuthResponse({
    this.token,
    this.userId,
    this.userName,
    this.role,
    this.isVerified,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);
}
