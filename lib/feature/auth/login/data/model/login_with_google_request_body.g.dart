// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_with_google_request_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginWithGoogleRequestBody _$LoginWithGoogleRequestBodyFromJson(
  Map<String, dynamic> json,
) => LoginWithGoogleRequestBody(
  idToken: json['idToken'] as String?,
  role: json['role'] as String? ?? "CITIZEN",
  provider: json['provider'] as String? ?? "google",
);

Map<String, dynamic> _$LoginWithGoogleRequestBodyToJson(
  LoginWithGoogleRequestBody instance,
) => <String, dynamic>{
  'idToken': instance.idToken,
  'role': instance.role,
  'provider': instance.provider,
};
