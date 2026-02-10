import 'package:build_guard/feature/ChatProvider/presentation/widgets/date_chat.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/privacy_notice.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatHeader extends StatelessWidget {
  final String date;

  const ChatHeader({super.key,this.date='Today'});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        children: [
          SizedBox(height: 23.h),
          DateChat(date: 'Today'),
          PrivacyNoticeWidget(),
        ],

      ),
    );
  }
}
