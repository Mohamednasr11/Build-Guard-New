import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/provider/SubscriptionStatus/presentation/screen/SubscriptionPlansScreen.dart';
import 'package:flutter/material.dart';

class SubscriptionStatus extends StatelessWidget {
  const SubscriptionStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primaryNavy,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.bolt, color: Colors.white),
                  SizedBox(width: 8),
                  Text(
                    "Subscription Status",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Active",
                  style: TextStyle(color: Colors.greenAccent, fontSize: 12),
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Text(
            "Current Plan",
            style: TextStyle(color: Colors.white54, fontSize: 14),
          ),
          Text(
            "Professional",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SubscriptionPlansScreen()),
            ),
            icon: Icon(Icons.arrow_upward, size: 18),
            label: Text("Upgrade Now"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primaryNavy,
              minimumSize: Size(double.infinity, 45),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
