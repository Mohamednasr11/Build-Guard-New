import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/provider/project/data/model/project_modle.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';

class ProjectCard extends StatelessWidget {
  final ProjectModel project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 8),
          _buildLocationInfo(),
          const SizedBox(height: 16),
          // التحكم في ظهور الأقسام بناءً على حالة الموديل
          // لـ كده
          if (project.status == ProjectStatus.ongoing)
            _buildOngoingSection(width, context),
          if (project.status == ProjectStatus.completed)
            _buildCompletedSection(),
          if (project.status == ProjectStatus.cancelled)
            _buildCancelledSection(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    Color badgeColor;
    String statusText;
    Color textColor;

    switch (project.status) {
      case ProjectStatus.ongoing:
        badgeColor = Colors.orange.shade100;
        textColor = Colors.orange.shade900;
        statusText = "In Progress";
        break;
      case ProjectStatus.completed:
        badgeColor = const Color(0xFFE8F5E9);
        textColor = const Color(0xFF2E7D32);
        statusText = "Completed";
        break;
      case ProjectStatus.cancelled:
        badgeColor = Colors.red.shade100;
        textColor = Colors.red;
        statusText = "Cancelled";
        break;
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            project.title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Color(0xFF0D3B66),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            statusText,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLocationInfo() {
    return Row(
      children: [
        const Icon(Icons.location_on, size: 14, color: Colors.grey),
        const SizedBox(width: 4),
        Text(
          "${project.location} • ${project.dateInfo}",
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ],
    );
  }

  // لـ كده
  Widget _buildOngoingSection(double width, BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: project.progress,
            backgroundColor: Colors.grey.shade200,
            color: const Color(0xFF0D3B66),
            minHeight: 8,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildIconButton(Icons.chat_bubble_outline),
            const SizedBox(width: 8),
            _buildIconButton(Icons.location_searching),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoute.VillaInspectionScreen);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D3B66),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: const Text(
                  "Continue Report",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCompletedSection() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFF0D3B66)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        child: const Text(
          "View Final Report",
          style: TextStyle(
            color: Color(0xFF0D3B66),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildCancelledSection() {
    return Column(
      children: [
        if (project.cancelReason != null)
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Reason: ${project.cancelReason}",
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.grey),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              "View Details",
              style: TextStyle(color: Colors.black54),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIconButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, size: 20, color: Colors.grey.shade700),
    );
  }
}
