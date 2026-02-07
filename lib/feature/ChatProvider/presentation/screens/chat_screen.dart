import 'package:build_guard/feature/ChatProvider/presentation/widgets/custom_chat_app_bar.dart';
import 'package:build_guard/feature/providerHome/models/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatScreen extends StatelessWidget {
  final Provider provider;

  const ChatScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0),
      body: Column(
        children: [
          CustomChatAppBar(provider: provider),

          Expanded(
            child: Container(
              color: const Color(0xFFE0E0E0),
              child: Center(
                child: Text(
                  'No messages yet',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14.sp,
                    color: Colors.grey[600],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
