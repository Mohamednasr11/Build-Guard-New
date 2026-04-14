import 'package:build_guard/feature/citizen_home/presentation/widget/custom_uP_page.dart';
import 'package:build_guard/feature/citizen_home/presentation/widget/welcome_Bar.dart';
import 'package:build_guard/feature/provider/SubscriptionStatus/presentation/screen/Subscription%20Status.dart';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class BodyHomeProvider extends StatelessWidget {
  const BodyHomeProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
      child: Column(
        children: [
          WelcomeBar(color: Colors.black, eng: "Eng"),
          SizedBox(height: 20),
          // استخدم اللون الأسود هنا
          SubscriptionStatus(),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 30),
        ],
      ),
    );
  }
}
