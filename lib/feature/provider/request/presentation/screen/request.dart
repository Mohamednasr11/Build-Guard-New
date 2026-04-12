import 'package:build_guard/core/constant/color_const.dart';
import 'package:flutter/material.dart';

class Request extends StatelessWidget {
  const Request({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(children: const [SizedBox(), Text("Request")]),
      ),
    );
  }
}
