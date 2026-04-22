// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileRequestBody _$ProfileRequestBodyFromJson(Map<String, dynamic> json) =>
    ProfileRequestBody(
      image: json['image'] as String?,
      fullName: json['fullName'] as String?,
      email: json['email'] as String?,
      password: json['password'] as String?,
    );

Map<String, dynamic> _$ProfileRequestBodyToJson(ProfileRequestBody instance) =>
    <String, dynamic>{
      'image': instance.image,
      'fullName': instance.fullName,
      'email': instance.email,
      'password': instance.password,
    };
