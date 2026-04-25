// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analysis_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AnalysisResultModel _$AnalysisResultModelFromJson(Map<String, dynamic> json) =>
    AnalysisResultModel(
      id: json['id'] as String,
      riskScore: (json['riskScore'] as num).toInt(),
      name: json['name'] as String?,
      imagePath: json['imagePath'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$AnalysisResultModelToJson(
  AnalysisResultModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'createdAt': instance.createdAt.toIso8601String(),
  'riskScore': instance.riskScore,
  'imagePath': instance.imagePath,
  'name': instance.name,
};
