import 'package:flutter/material.dart';

class DefectStatusTile extends StatelessWidget {
  final String title;
  final String statusText;
  final Color statusColor;
  final VoidCallback? onTap;

  const DefectStatusTile({
    super.key,
    required this.title,
    required this.statusText,
    required this.statusColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // استخدام MediaQuery لجعل التصميم responsive
    double screenWidth = MediaQuery.of(context).size.width;

    return Container(
      height: 76,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // الجزء الخاص بالعنوان (مثل: 1. Cavity)
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: screenWidth * 0.045, // Responsive font size
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          // الجزء الخاص بالحالة (Status Badge)
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: statusColor, width: 1),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
            ],
          ),
        ],
      ),
    );
  }
}
