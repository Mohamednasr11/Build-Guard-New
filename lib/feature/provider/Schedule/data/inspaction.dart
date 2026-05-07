class Inspection {
  final String title;
  final String time;
  final String location;
  final String status;
  final DateTime date;

  Inspection({
    required this.title,
    required this.time,
    required this.location,
    required this.status,
    DateTime? date, // استقبلها كـ Nullable في الـ constructor
  }) : this.date = date ?? DateTime.now(); // لو جت نل حط تاريخ النهاردة
}
