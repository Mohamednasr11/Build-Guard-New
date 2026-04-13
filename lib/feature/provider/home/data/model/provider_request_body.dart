import 'package:freezed_annotation/freezed_annotation.dart';
part'provider_request_body.g.dart';
@JsonSerializable()
class ProviderRequestBody {
  final int? providerType;
  final String? businessName;
  final String? description;
  final List<String?> servicesOffered;
  final List<String?> certifications;
  final List<String?> coverageAreas;
  final String? licenseNumber;
  final int? yearsOfExperience;

  const ProviderRequestBody({
    this.providerType,
    this.businessName,
    this.description,
    required this.servicesOffered,
    required this.certifications,
    required this.coverageAreas,
    this.licenseNumber,
    this.yearsOfExperience,
  });
  factory ProviderRequestBody.fromJson(Map<String,dynamic>json)=>
      _$ProviderRequestBodyFromJson(json);
  Map<String,dynamic>toJson()=>_$ProviderRequestBodyToJson(this);
}