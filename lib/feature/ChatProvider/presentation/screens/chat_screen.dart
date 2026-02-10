import 'package:build_guard/feature/ChatProvider/models/attachment_model.dart';
import 'package:build_guard/feature/ChatProvider/models/message_enums.dart';
import 'package:build_guard/feature/ChatProvider/models/message_model.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/chat_buuble.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/custom_chat_app_bar.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/date_chat.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/message_input.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/privacy_notice.dart';
import 'package:build_guard/feature/ChatProvider/viewmodel/message_view_model.dart';
import 'package:build_guard/feature/providerHome/models/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatScreen extends StatefulWidget {
  final Provider provider;

  const ChatScreen({super.key, required this.provider});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Message> _messages = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadMockMessages();
  }

  void _loadMockMessages() {
    setState(() {
      _messages.addAll([
        Message.file(
          id: '1',
          messageText: 'Auto-shared with booking',
          date: DateTime.now().subtract(const Duration(hours: 1)),
          isSenderByMe: false,
          fileName: 'Living Home Wall',
          fileUrl: 'https://example.com/file.pdf',
          fileStatus: FileStatus.sent,
        ),
        Message.text(
          id: '2',
          messageText:
              "Hello! I received the report. I'm preparing the materials. Please share your exact location.",
          date: DateTime.now().subtract(const Duration(minutes: 42)),
          isSenderByMe: false,
        ),
        Message.text(
          id: '3',
          messageText: 'Please follow the location in the booking details.',
          date: DateTime.now().subtract(const Duration(minutes: 39)),
          isSenderByMe: true,
        ),
      ]);
    });
  }

  void _sendMessage(String messageText) {
    if (messageText.trim().isEmpty) {
      return;
    }
    final newMessage = Message.text(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      messageText: messageText,
      date: DateTime.now(),
      isSenderByMe: true,
    );
    setState(() {
      _messages.add(newMessage);
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _showAttachmentOptions() {
    AttachmentModal.show(
      context,
      onTakePhoto: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Opening camera...')));
      },
      onDocument: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Select document...')));
      },
      onLocation: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Share location...')));
      },
      onPhoto: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Select photo...')));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0),
      body: Column(
        children: [
          CustomChatAppBar(provider: widget.provider),
          SizedBox(height: 23.h),
          DateChat(date: 'Today'),
          PrivacyNoticeWidget(),
          Expanded(
            child: _messages.isEmpty
                ? Container(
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
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    itemBuilder: (context, index) {
                      final message = _messages[index];
                      final viewModel = MessageViewModel(message);
                      return ChatBubble(viewModel: viewModel);
                    },
                    itemCount: _messages.length,
                  ),
          ),
          MessageInputWidget(
            onSendMessage: _sendMessage,
            onAttachmentPressed: _showAttachmentOptions,
          ),
        ],
      ),
    );
  }
}
