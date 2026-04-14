import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';

class PlanCard extends StatelessWidget {
  final String title;
  final String price;
  final List<String> features;
  final bool isPopular;
  final Color bgColor;
  final Color textColor;
  final VoidCallback onAction;
  final String buttonText;

  const PlanCard({
    required this.title,
    required this.price,
    required this.features,
    this.isPopular = false,
    this.bgColor = Colors.white,
    this.textColor = Colors.black,
    required this.buttonText,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: isPopular ? Border.all(color: Colors.blue, width: 2) : null,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isPopular)
            Center(
              child: Chip(
                label: Text("MOST POPULAR", style: TextStyle(fontSize: 10)),
              ),
            ),
          Text(
            title,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          SizedBox(height: 10),
          Text(
            price,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: textColor,
            ),
          ),
          Divider(color: textColor.withOpacity(0.2)),
          ...features.map(
            (f) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    size: 18,
                    color: isPopular ? Colors.white : AppColors.primaryColor,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(f, style: TextStyle(color: textColor)),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isPopular
                    ? Colors.white
                    : AppColors.accentGold,
                foregroundColor: isPopular
                    ? AppColors.primaryColor
                    : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onAction,
              child: Text(buttonText),
            ),
          ),
        ],
      ),
    );
  }
}
