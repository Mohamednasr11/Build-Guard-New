enum ServiceType {
  repairAssessment('Repair Assessment', 0),
  urgentVisit('Urgent Visit', 100);

  final String label;
  final int extraFee;

  const ServiceType(this.label, this.extraFee);
}
