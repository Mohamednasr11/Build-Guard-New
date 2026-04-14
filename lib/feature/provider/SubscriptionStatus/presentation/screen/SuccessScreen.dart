import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:flutter/material.dart';

class SuccessScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // الـ Icon الأصفر المميز في الديزاين
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.accentGold,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check, color: Colors.white, size: 60),
              ),
              SizedBox(height: 30),

              Text(
                "Upgrade Successful!",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accentGold,
                ),
              ),
              SizedBox(height: 15),

              Text(
                "Welcome to the Enterprise Tier, Eng. Helal.\nYou now have unlimited access to all construction tools and reports.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 40),

              // قائمة المميزات اللي اتفعلت (Features Activated)
              _buildSuccessFeature("Unlimited Tasks Activated"),
              _buildSuccessFeature("24/7 Priority Support Enabled"),
              _buildSuccessFeature("Advanced Analytics Unlocked"),

              SizedBox(height: 50),

              // زرار العودة للـ Dashboard
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // دي بترجعك لأول شاشة في الـ Stack (الـ Home)
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.home_outlined),
                  label: Text("Back to Home Dashboard"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accentGold,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessFeature(String text) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: AppColors.accentGold, size: 20),
          SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: AppColors.primaryNavy,
            ),
          ),
        ],
      ),
    );
  }
}
