class DefectDetails {
  final String label;
  final String labelAr;
  final String severityLabel;
  final double severityScore;
  final String repairAction;
  final int pixelCount;
  final double areaPercentage;

  DefectDetails({
    required this.label,
    required this.labelAr,
    required this.severityLabel,
    required this.severityScore,
    required this.repairAction,
    required this.pixelCount,
    required this.areaPercentage,
  });

  factory DefectDetails.fromJson(Map<String, dynamic> json) {
    return DefectDetails(
      label: json['label'] ?? 'Unknown',
      labelAr: json['label_ar'] ?? 'غير معروف',
      severityLabel: json['severity_label'] ?? 'Low',
      severityScore: (json['severity_score'] ?? 0).toDouble(),
      repairAction: json['treatment']?['action'] ?? 'No action required',
      pixelCount: json['area_px'] ?? 0,
      areaPercentage: (json['area_pct'] ?? 0).toDouble(),
    );
  }

  
  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'label_ar': labelAr,
      'severity_label': severityLabel,
      'severity_score': severityScore,
      'treatment': {
        'action': repairAction,
      },
      'area_px': pixelCount,
      'area_pct': areaPercentage,
    };
  }
}