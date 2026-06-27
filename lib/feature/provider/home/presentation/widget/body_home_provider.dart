import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/citizen_home/presentation/widget/welcome_Bar.dart';
import 'package:build_guard/feature/provider/SubscriptionStatus/presentation/screen/Subscription%20Status.dart';
import 'package:build_guard/feature/provider/project/presentation/widget/task_card.dart';
import 'package:build_guard/feature/provider/request/presentation/widget/RequestCard.dart';

import 'package:flutter/material.dart';

class BodyHomeProvider extends StatelessWidget {
  const BodyHomeProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: WelcomeBar(color: Colors.black, eng: "Eng")),
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoute.chatListScreen);
                },
                icon: const Icon(Icons.chat_bubble_outline, size: 28, color: Color(0xFF013958)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // استخدم اللون الأسود هنا
          SubscriptionStatus(),
          SizedBox(height: 20),

          AreaRequestCard(),
          SizedBox(height: 20),

          ResponsiveTaskCard(),
        ],
      ),
    );
  }
}
