import 'dart:io';
import 'package:build_guard/core/storage/secure_storage_service.dart';
import 'package:build_guard/feature/ChatProvider/data/firebase_chat_service.dart';
import 'package:build_guard/feature/ChatProvider/models/attachment_model.dart';
import 'package:build_guard/feature/ChatProvider/models/message_enums.dart';
import 'package:build_guard/feature/ChatProvider/models/message_model.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/chat_header.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/chat_messages_list.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/chat_sliver_app_bar.dart';
import 'package:build_guard/feature/ChatProvider/presentation/widgets/message_input.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';
import 'package:flutter/material.dart';
import '../../../../core/routes/route.dart';

class ChatScreen extends StatefulWidget {
  final Provider provider;

  const ChatScreen({super.key, required this.provider});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ScrollController _scrollController = ScrollController();
  final FirebaseChatService _chatService = FirebaseChatService();
  
  String? _currentUserId;
  String? _chatId;

  final String apiKeyGoogle = 'AIzaSyByCpjcEQ7hxgWJZ7QFRO_2XPqkfEyVNk4';

  @override
  void initState() {
    super.initState();
    _initChat();
  }

  Future<void> _initChat() async {
    _currentUserId = await SecureStorageService.getUserId();
    if (_currentUserId != null) {
      _chatId = _chatService.getChatId(_currentUserId!, widget.provider.id);
      
      // Update metadata so names/images show up in the list for both users
      await _chatService.updateChatMetadata(
        _chatId!, 
        widget.provider.id, 
        widget.provider.name, 
        widget.provider.imageUrl
      );

      setState(() {});
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage(String messageText) async {
    if (messageText.trim().isEmpty || _currentUserId == null || _chatId == null) return;

    final newMessage = Message.text(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      senderId: _currentUserId!,
      messageText: messageText,
      date: DateTime.now(),
      isSenderByMe: true,
    );

    await _chatService.sendMessage(_chatId!, newMessage);
    _scrollToBottom();
  }

  void _sendImageMessage(String imagePath, String? caption) async {
    try {
      if (_currentUserId == null || _chatId == null) return;
      
      File? _file = File(imagePath);
      
      if (_file != null) {
        // "Save" the image and get the Base64 content (downloadURL equivalent)
        String? _downloadURL = await _chatService.saveChatAttachment(
          _file, 
          isImage: true
        );

        final messageText = caption?.isNotEmpty == true ? caption! : 'Photo';
        
        Message _messageToSend = Message.image(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          senderId: _currentUserId!,
          messageText: messageText,
          date: DateTime.now(),
          isSenderByMe: true,
          imageUrl: _downloadURL!,
        );
        
        _chatService.addMessageToChat(_chatId!, _messageToSend);
        _scrollToBottom();
      }
    } catch (e) {
      debugPrint('Error sending image message.');
      debugPrint(e.toString());
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to send image: $e')),
        );
      }
    }
  }

  void _sendDocumentMessage(String documentPath, String documentName) async {
    try {
      if (_currentUserId == null || _chatId == null) return;

      File? _file = File(documentPath);

      if (_file != null) {
        // "Save" the document and get the Base64 content
        String? _downloadURL = await _chatService.saveChatAttachment(_file);

        Message _messageToSend = Message.file(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          senderId: _currentUserId!,
          messageText: 'Document',
          date: DateTime.now(),
          isSenderByMe: true,
          fileName: documentName,
          fileUrl: _downloadURL!,
          fileStatus: FileStatus.sent,
        );
        
        _chatService.addMessageToChat(_chatId!, _messageToSend);
        _scrollToBottom();
      }
    } catch (e) {
      debugPrint('Error sending document message.');
      debugPrint(e.toString());
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to send document: $e')),
        );
      }
    }
  }

  void _sendLocationMessage(
      double latitude,
      double longitude,
      String staticImageUrl,
      String address,
      ) async {
    if (_currentUserId == null || _chatId == null) return;
    
    final String googleMapsUrl = "https://www.google.com/maps/search/?api=1&query=$latitude,$longitude";

    final newMessage = Message.location(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      senderId: _currentUserId!,
      messageText: address,
      date: DateTime.now(),
      isSenderByMe: true,
      latitude: latitude,
      longitude: longitude,
      mapUrl: staticImageUrl,
      placeUrl: googleMapsUrl,
      city: address,
      cityAr: "", area: "", areaAr: "", country: "", region: "", nameAr: "",
    );

    await _chatService.sendMessage(_chatId!, newMessage);
    _scrollToBottom();
  }

  void _showAttachmentOptions() {
    AttachmentModal.show(
      context,
      onImageSelected: (imagePath, caption) => _sendImageMessage(imagePath, caption),
      onDocumentSelected: (documentPath, documentName) => _sendDocumentMessage(documentPath, documentName),
      onLocationSelected: (lat, lng, url, city, cityAr, area, areaAr, country, region, pUrl, nAr) async {

        final result = await Navigator.pushNamed(
          context,
          AppRoute.locationPickerScreen,
          arguments: apiKeyGoogle,
        ) as Map<String, dynamic>?;

        if (result != null && mounted) {
          _sendLocationMessage(
            result['latitude'],
            result['longitude'],
            result['url'],
            result['address'],
          );
        }
      },
    );
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_chatId == null || _currentUserId == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<List<Message>>(
              stream: _chatService.getMessages(_chatId!, _currentUserId!),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                final messages = snapshot.data ?? [];
                
                return CustomScrollView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    ChatSliverAppBar(provider: widget.provider),
                    const ChatHeader(),
                    ChatMessagesList(
                      messages: messages,
                      currentUserId: _currentUserId!,
                    ),
                  ],
                );
              },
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