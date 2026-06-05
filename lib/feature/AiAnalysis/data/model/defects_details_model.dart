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
      label: (json['label'] ?? 'Unknown').toString(),
      labelAr: (json['label_ar'] ?? json['label'] ?? 'غير معروف').toString(),
      severityLabel: (json['severity_label'] ?? 'Normal').toString(),
      severityScore: (json['severity_score'] ?? 0.0).toDouble(),
      repairAction: (json['treatment']?['action'] ?? json['repair_action'] ?? 'No action required').toString(),
      pixelCount: (json['area_px'] ?? 0).toInt(),
      areaPercentage: (json['area_pct'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'label_ar': labelAr,
      'severity_label': severityLabel,
      'severity_score': severityScore,
      'repair_action': repairAction,
      'area_px': pixelCount,
      'area_pct': areaPercentage,
      'treatment': {
        'action': repairAction,
      },
    };
  }
}