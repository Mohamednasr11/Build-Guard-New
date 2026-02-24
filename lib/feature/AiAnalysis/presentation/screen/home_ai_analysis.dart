import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/AiAnalysis/presentation/widget/body_ai_analysis.dart';
import 'package:flutter/material.dart';

class AiAnalysis extends StatelessWidget {
  const AiAnalysis({super.key, required this.imagePath});
  final String? imagePath;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: SingleChildScrollView(
          child: BodyAiAnalysis(imagePath1: imagePath ?? ""),
        ),
      ),
    );
  }
}
