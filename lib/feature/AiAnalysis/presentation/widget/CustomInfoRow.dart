import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomInfoRow extends StatelessWidget {
  final String svgPath;
  final String title;
  final String value;

  final Color iconColor;
  final Color? titleColor;
  final Color? valueColor;

  const CustomInfoRow({
    super.key,
    required this.svgPath,
    required this.title,
    required this.value,
    required this.iconColor,
    this.titleColor,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SvgPicture.asset(
            svgPath,
            width: 22,
            height: 22,
            colorFilter: ColorFilter.mode(
              iconColor,
              BlendMode.srcIn,
            ),
          ),

          const SizedBox(width: 12),

          Text(
            title,
            style: TextStyle(
              color: titleColor ?? Colors.grey[600],
              fontSize: 15,
              fontWeight: titleColor != null
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),

          const Spacer(),

          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: valueColor ?? Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}