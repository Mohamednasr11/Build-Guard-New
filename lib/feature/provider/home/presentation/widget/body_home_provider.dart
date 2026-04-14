import 'package:build_guard/feature/citizen_home/presentation/widget/welcome_Bar.dart';
import 'package:build_guard/feature/provider/SubscriptionStatus/presentation/screen/Subscription%20Status.dart';

import 'package:flutter/material.dart';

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

          WelcomeBar(color: Colors.black),

          WelcomeBar(color: Colors.black),

          SizedBox(height: MediaQuery.of(context).padding.bottom + 30),
        ],
      ),
    );
  }
}
