import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/feature/auth/SignUp/presentation/view/widget/custom_app_bar.dart';
import 'package:build_guard/feature/citizen_home/presentation/widget/maintence_tip_body.dart';
import 'package:flutter/material.dart';

class MaintenanceTips extends StatelessWidget {
  const MaintenanceTips({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 30,
                ),
                child: SignUpCustomAppBar(title: "Maintenance Tips"),
              ),
              SizedBox(height: 42),
              Center(child: MaintenanceTipsBody()),
              SizedBox(height: 91),
            ],
          ),
        ),
      ),
    );
  }
}
