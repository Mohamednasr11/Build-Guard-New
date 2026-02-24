class TimeSlot {
  final String label;
  final bool isAvailable;

  const TimeSlot({required this.label, this.isAvailable = true});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TimeSlot &&
          runtimeType == other.runtimeType &&
          label == other.label &&
          isAvailable == other.isAvailable;

  @override
  int get hashCode => label.hashCode ^ isAvailable.hashCode;
}
