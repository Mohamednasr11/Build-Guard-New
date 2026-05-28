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
      phoneNumber: json['phoneNumber'] as String?,
    );

Map<String, dynamic> _$ProfileRequestBodyToJson(ProfileRequestBody instance) =>
    <String, dynamic>{
      'fullName': instance.fullName,
      'phoneNumber': instance.phoneNumber,
      'image': instance.image,
      'password': instance.password,
      'email': instance.email,
    };
