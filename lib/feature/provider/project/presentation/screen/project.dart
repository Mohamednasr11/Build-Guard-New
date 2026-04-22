import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/provider/project/data/model/project_modle.dart';
import 'package:build_guard/feature/provider/project/presentation/widget/project_card.dart';
import 'package:flutter/material.dart';
// تأكد من تعديل المسار حسب مشروعك

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  // ميثود ذكية لبناء القوائم بناءً على الحالة
  Widget _buildProjectList(ProjectStatus status) {
    // فلترة البيانات من الـ Dummy Data بناءً على الـ Tab المفتوحة
    final filteredProjects = dummyProjects
        .where((p) => p.status == status)
        .toList();

    if (filteredProjects.isEmpty) {
      return const Center(
        child: Text("No projects found", style: TextStyle(color: Colors.grey)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      itemCount: filteredProjects.length,
      itemBuilder: (context, index) {
        final project = filteredProjects[index];
        return ProjectCard(project: project); // نمرر الموديل كاملاً للكارت
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
          child: Column(
            children: [
              Text(
                "My Projects",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TabBar(
                  dividerColor: Colors.transparent,
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: const Color(0xFF0D3B66),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.grey,
                  indicatorSize: TabBarIndicatorSize.tab,
                  tabs: const [
                    Tab(text: "Ongoing"),
                    Tab(text: "Completed"),
                    Tab(text: "Cancelled"),
                  ],
                ),
              ),
              SizedBox(height: 32),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildProjectList(ProjectStatus.ongoing),
                    _buildProjectList(ProjectStatus.completed),
                    _buildProjectList(ProjectStatus.cancelled),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
