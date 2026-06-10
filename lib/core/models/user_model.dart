import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.g.dart';

String? _roleFromJson(dynamic json) {
  if (json is int) return json.toString();
  if (json is String) return json;
  return null;
}

@JsonSerializable()
class UserModel {
  final String? userId;
  final String? email;
  final String? fullName;
  final String? phoneNumber;

  @JsonKey(name: 'profilePictureUrl')
  final String? image;

  @JsonKey(fromJson: _roleFromJson)
  final String? role;

  const UserModel({
    this.userId,
    this.email,
    this.fullName,
    this.phoneNumber,
    this.image,
    this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}