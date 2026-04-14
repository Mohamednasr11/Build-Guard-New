class AnalysisResultModel {
  final String label;
  final double confidence;
  final String description;

  const AnalysisResultModel({
    required this.label,
    required this.confidence,
    required this.description,
  });

  factory AnalysisResultModel.fromJson(Map<String, dynamic> json) {
    return AnalysisResultModel(
      label: json['label'] as String,
      confidence: (json['confidence'] as num).toDouble(),
      description: json['description'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'confidence': confidence,
      'description': description,
    };
  }
}
