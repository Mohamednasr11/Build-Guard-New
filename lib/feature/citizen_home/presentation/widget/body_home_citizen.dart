import 'package:build_guard/feature/citizen_home/presentation/widget/maintenance_tip.dart';

import 'package:build_guard/feature/citizen_home/presentation/widget/custom_uP_page.dart';
import 'package:build_guard/feature/citizen_home/presentation/widget/quick_actions_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class BodyHomeCitizen extends StatelessWidget {
  const BodyHomeCitizen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomUPBage(),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: QuickActionsSection(),
        ),

        SizedBox(height: 14),
        MaintenanceTip(),

        SizedBox(height: MediaQuery.of(context).padding.bottom + 30),
      ],
    );
  }
}
