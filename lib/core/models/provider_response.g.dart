// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProviderResponse _$ProviderResponseFromJson(Map<String, dynamic> json) =>
    ProviderResponse(
      id: (json['id'] as num?)?.toInt(),
      message: json['message'] as String?,
      providerType: (json['providerType'] as num?)?.toInt(),
      businessName: json['businessName'] as String?,
      description: json['description'] as String?,
      servicesOffered: (json['servicesOffered'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      certifications: (json['certifications'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      coverageAreas: (json['coverageAreas'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      licenseNumber: json['licenseNumber'] as String?,
      yearsOfExperience: (json['yearsOfExperience'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ProviderResponseToJson(ProviderResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'message': instance.message,
      'providerType': instance.providerType,
      'businessName': instance.businessName,
      'description': instance.description,
      'servicesOffered': instance.servicesOffered,
      'certifications': instance.certifications,
      'coverageAreas': instance.coverageAreas,
      'licenseNumber': instance.licenseNumber,
      'yearsOfExperience': instance.yearsOfExperience,
    };
