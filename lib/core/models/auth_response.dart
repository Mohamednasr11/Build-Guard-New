import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_response.g.dart';

@JsonSerializable()
class AuthResponse {
  final String? token;
  final String? userId;
  final String? userName;
  final String? password;
  final String? image;
  final String? name;
  final String? fullName;
  final String? email;
  final int? role;
  final bool? isVerified;

  const AuthResponse({
    this.token,
    this.userId,
    this.name,
    this.userName,
    this.fullName,
    this.email,
    this.role,
    this.isVerified,
    this.password,
    this.image,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);
}
