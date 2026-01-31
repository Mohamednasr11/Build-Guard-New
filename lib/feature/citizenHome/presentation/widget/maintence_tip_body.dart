import 'package:build_guard/feature/citizenHome/data/MaintenanceTipModel.dart';
import 'package:build_guard/feature/citizenHome/presentation/widget/maintenance_tips_Page.dart';
import 'package:flutter/material.dart';

class MaintenanceTipsBody extends StatelessWidget {
  const MaintenanceTipsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(children: [SizedBox(height: 20), MaintenanceTipsPage()]),
    );
  }
}

