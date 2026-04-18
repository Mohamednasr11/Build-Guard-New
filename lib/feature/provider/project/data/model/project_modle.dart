class ProjectModel {
  final String title;
  final String location;
  final String dateInfo;
  final ProjectStatus status;
  final double progress;
  final String? cancelReason;

  ProjectModel({
    required this.title,
    required this.location,
    required this.dateInfo,
    required this.status,
    this.progress = 0.0,
    this.cancelReason,
  });
}

final List<ProjectModel> dummyProjects = [
  ProjectModel(
    title: "Structural Inspection - Villa 45",
    location: "Mansoura, Dakahlia",
    dateInfo: "Due Today",
    status: ProjectStatus.ongoing,
    progress: 0.5,
  ),
  ProjectModel(
    title: "Safety Check - Delta School",
    location: "Tanta, Gharbia",
    dateInfo: "Finished 28 Jan",
    status: ProjectStatus.completed,
  ),
  ProjectModel(
    title: "Building Inspection - Nasr Mall",
    location: "Cairo",
    dateInfo: "Cancelled Yesterday",
    status: ProjectStatus.cancelled,
    cancelReason: "Client cancelled due to budget issues.",
  ),
];

enum ProjectStatus { ongoing, completed, cancelled }
