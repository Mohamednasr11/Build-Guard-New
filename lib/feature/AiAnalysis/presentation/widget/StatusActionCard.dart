import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class StatusActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String svgPath;
  final Color primaryColor;
  final Color backgroundColor;
  final bool isHighlighted;

  const StatusActionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.svgPath,
    required this.primaryColor,
    required this.backgroundColor,
    required this.isHighlighted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: primaryColor.withOpacity(0.4),
          width: isHighlighted ? 1.8 : 1.0,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            svgPath,
            width: 28,
            height: 28,
            colorFilter: ColorFilter.mode(primaryColor, BlendMode.srcIn),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              color: primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 12.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 10,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
