import 'package:build_guard/feature/ChatProvider/presentation/widgets/custom_chat_app_bar.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatSliverAppBar extends StatelessWidget {
  final Provider provider;

  const ChatSliverAppBar({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 100.h,
      collapsedHeight: 100.h,
      floating: true,
      snap: true,
      pinned: true,// remain the appbar visible when scrolling
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        background: CustomChatAppBar(provider: provider),
      ),
    );
  }
}
