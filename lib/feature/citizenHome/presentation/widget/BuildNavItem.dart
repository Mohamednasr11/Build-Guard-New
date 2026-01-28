import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

class BuildNavItem extends StatelessWidget {
  const BuildNavItem({
    super.key,
    required this.svgPath,
    required this.label,
    required this.color,
    required this.isActive,
    this.onTap,
  });
  final String svgPath;
  final String label;
  final Color color;
  final bool isActive;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            svgPath,
            width: 28,
            height: 28,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w700,
              fontFamily: 'Poppins',
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}
