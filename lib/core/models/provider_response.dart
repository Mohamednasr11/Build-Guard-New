import 'package:freezed_annotation/freezed_annotation.dart';

part 'provider_response.g.dart';

@JsonSerializable()
class ProviderResponse {
  final int? id;
  final String? message;
  final int? providerType;
  final String? businessName;
  final String? description;
  final List<String>? servicesOffered;
  final List<String>? certifications;
  final List<String>? coverageAreas;
  final String? licenseNumber;
  final int? yearsOfExperience;

  const ProviderResponse({
    this.id,
    this.message,
    this.providerType,
    this.businessName,
    this.description,
    this.servicesOffered,
    this.certifications,
    this.coverageAreas,
    this.licenseNumber,
    this.yearsOfExperience,
  });

  factory ProviderResponse.fromJson(Map<String, dynamic> json) =>
      _$ProviderResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ProviderResponseToJson(this);
}
