import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/citizen_home/presentation/widget/safety_Card.dart';
import 'package:build_guard/feature/citizen_home/presentation/widget/welcome_Bar.dart';
import 'package:flutter/material.dart';

class CustomUPBage extends StatelessWidget {
  const CustomUPBage({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    final double backgroundHeight = 200;

    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          height: backgroundHeight,
          width: screenWidth,
          decoration: const BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(35),
              bottomRight: Radius.circular(35),
            ),
          ),
        ),

        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top + 10),

            const Padding(
              padding: EdgeInsets.only(bottom: 0, top: 10, left: 16, right: 16),
              child: WelcomeBar(color: Colors.white),
            ),

            Transform.translate(
              offset: const Offset(0, -25),
              child: const SafetyCard(),
            ),
          ],
        ),
      ],
    );
  }
}
