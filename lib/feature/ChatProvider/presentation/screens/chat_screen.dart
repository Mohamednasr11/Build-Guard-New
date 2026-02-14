import 'package:build_guard/feature/ChatProvider/models/attachment_model.dart';
import 'package:build_guard/feature/ChatProvider/models/message_enums.dart';
import 'package:build_guard/feature/ChatProvider/models/message_model.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/chat_header.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/chat_messages_list.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/chat_sliver_app_bar.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/message_input.dart';
import 'package:build_guard/feature/providerHome/models/provider.dart';
import 'package:flutter/material.dart';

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

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
    if (messageText.trim().isEmpty) return;

    final newMessage = Message.text(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      messageText: messageText,
      date: DateTime.now(),
      isSenderByMe: true,
    );

    setState(() {
      _messages.add(newMessage);
    });

    _scrollToBottom();
  }

  void _sendImageMessage(String imagePath, String? caption) {
    final messageText = caption?.isNotEmpty == true ? caption! : 'Photo';

    final newMessage = Message.image(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      messageText: messageText,
      date: DateTime.now(),
      isSenderByMe: true,
      imageUrl: imagePath,
    );

    setState(() {
      _messages.add(newMessage);
    });

    _scrollToBottom();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Image sent')),
    );
  }

  void _sendDocumentMessage(String documentPath, String documentName) {
    final newMessage = Message.file(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      messageText: 'Document',
      date: DateTime.now(),
      isSenderByMe: true,
      fileName: documentName,
      fileUrl: documentPath,
      fileStatus: FileStatus.sent,
    );

    setState(() {
      _messages.add(newMessage);
    });

    _scrollToBottom();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Document "$documentName" sent')),
    );
  }

  void _scrollToBottom() {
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
      onImageSelected: (imagePath, caption) {
        _sendImageMessage(imagePath, caption);
      },

      onDocumentSelected: (documentPath, documentName) {
        _sendDocumentMessage(documentPath, documentName);
      },

      onLocationSelected: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Location sharing coming soon...')),
        );
        // TODO: Implement location sharing
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              slivers: [
                // App Bar
                ChatSliverAppBar(provider: widget.provider),

                // Date & Privacy Notice
                const ChatHeader(),

                // Messages List
                ChatMessagesList(messages: _messages),
              ],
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