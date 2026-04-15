import 'package:build_guard/core/constant/color_const.dart';

import 'package:flutter/material.dart';

class MyRequestsScreen extends StatelessWidget {
  const MyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(child: Column(children: const [SizedBox(height: 20)])),
    );
  }
}
