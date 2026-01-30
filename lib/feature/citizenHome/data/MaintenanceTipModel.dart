class MaintenanceTipModel {
  final String title;
  final String description;
  final String iconPath; // استخدم IconData لو هتستخدم أيقونات جاهزة

  MaintenanceTipModel({
    required this.title,
    required this.description,
    required this.iconPath,
  });
}
