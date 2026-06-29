import 'package:build_guard/feature/ChatProvider/models/message_model.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/chat_buuble.dart';
import 'package:build_guard/feature/ChatProvider/viewmodel/message_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatMessagesList extends StatelessWidget {
  final List<Message> messages;
  final String currentUserId;

  const ChatMessagesList({
    super.key,
    required this.messages,
    required this.currentUserId,
  });

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) {
      return const ChatEmptyState();
    }

    return SliverPadding(
      padding: EdgeInsets.only(
        top: 8.h,
        bottom: 8.h,
      ),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
              (context, index) {
            final message = messages[index];
            final viewModel = MessageViewModel(message, currentUserId);
            return ChatBubble(viewModel: viewModel);
          },
          childCount: messages.length,
        ),
      ),
    );
  }
}

class ChatEmptyState extends StatelessWidget {
  const ChatEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      child: Center(
        child: Text(
          'No messages yet\nStart a conversation!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14.sp,
            color: Colors.grey[600],
            height: 1.5,
          ),
        ),
      ),
    );
  }
}