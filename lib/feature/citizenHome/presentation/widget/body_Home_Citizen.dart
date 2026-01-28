// import 'package:build_guard/feature/citizenHome/presentation/widget/MaintenanceTip.dart';
// import 'package:build_guard/feature/citizenHome/presentation/widget/QuickActionsSection.dart';
// import 'package:build_guard/feature/citizenHome/presentation/widget/custom_uP_page.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';

// class BodyHomeCitizen extends StatelessWidget {
//   const BodyHomeCitizen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: const [
//         CustomUPBage(),

//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 16),
//           child: QuickActionsSection(),
//         ),
//         SizedBox(height: 14),
//         MaintenanceTip(),
//         SizedBox(height: 10),
//       ],
//     );
//   }
// }

import 'package:build_guard/feature/citizenHome/presentation/widget/MaintenanceTip.dart';
import 'package:build_guard/feature/citizenHome/presentation/widget/QuickActionsSection.dart';
import 'package:build_guard/feature/citizenHome/presentation/widget/custom_uP_page.dart';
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

        // التعديل هنا: الـ 10 بكسل الصافية اللي إنت عايزها + طول الـ Nav Bar
        SizedBox(
          // بنحسب مسافة الـ SafeArea السفلية + طول النفيجيشن + الـ 10 بكسل بتوعك
          height: MediaQuery.of(context).padding.bottom + 30,
        ),
      ],
    );
  }
}
