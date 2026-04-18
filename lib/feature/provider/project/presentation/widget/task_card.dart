import 'package:build_guard/core/routes/route.dart';
import 'package:flutter/material.dart';

class ResponsiveTaskCard extends StatelessWidget {
  const ResponsiveTaskCard({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double cardWidth = screenWidth * (343 / 375);
    double aspectRatio = 343 / 132;

    return Center(
      child: Container(
        width: cardWidth,
        child: AspectRatio(
          aspectRatio: aspectRatio,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            // استخدام Material و InkWell لإضافة تأثير لمسة احترافي
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  // هنا نضع التنقل عند الضغط على الكارت بالكامل
                  print("Navigate to Task Details Page");
                  // Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsPage()));
                },
                child: Padding(
                  padding: EdgeInsets.all(screenWidth * 0.05),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Next Task',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: (cardWidth / 343) * 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          // جعل زر Active قابلاً للضغط بشكل منفصل إذا أردت
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoute.ProjectScreen,
                              );
                            },
                            child: _buildStatusBadge(cardWidth),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Villa 45 Inspection',
                            style: TextStyle(
                              color: const Color(0xFF0D3B66),
                              fontSize: (cardWidth / 343) * 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Today, 2:00 PM',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: (cardWidth / 343) * 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(double cardWidth) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: (cardWidth / 343) * 12,
        vertical: (cardWidth / 343) * 6,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'Active',
        style: TextStyle(
          color: const Color(0xFF2E7D32),
          fontSize: (cardWidth / 343) * 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
