// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) => AuthResponse(
  token: json['token'] as String?,
  userId: json['userId'] as String?,
  name: json['name'] as String?,
  userName: json['userName'] as String?,
  fullName: json['fullName'] as String?,
  email: json['email'] as String?,
  role: (json['role'] as num?)?.toInt(),
  isVerified: json['isVerified'] as bool?,
  password: json['password'] as String?,
  image: json['image'] as String?,
);

Map<String, dynamic> _$AuthResponseToJson(AuthResponse instance) =>
    <String, dynamic>{
      'token': instance.token,
      'userId': instance.userId,
      'userName': instance.userName,
      'password': instance.password,
      'image': instance.image,
      'name': instance.name,
      'fullName': instance.fullName,
      'email': instance.email,
      'role': instance.role,
      'isVerified': instance.isVerified,
    };
