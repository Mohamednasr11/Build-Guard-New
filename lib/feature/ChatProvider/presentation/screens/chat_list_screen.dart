import 'package:build_guard/core/constant/images_const.dart';
import 'package:build_guard/core/storage/secure_storage_service.dart';
import 'package:build_guard/feature/ChatProvider/data/firebase_chat_service.dart';
import 'package:build_guard/feature/ChatProvider/presentation/screens/chat_screen.dart';
import 'package:build_guard/feature/service_provider_Home/models/service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final FirebaseChatService _chatService = FirebaseChatService();
  String? _currentUserId;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    _currentUserId = await SecureStorageService.getUserId();
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (_currentUserId == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF013958),
        elevation: 0,
        title: const Text(
          'Messages',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('chats')
            .where('participants', arrayContains: _currentUserId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.chat_bubble_outline, size: 80, color: Colors.grey[400]),
                  SizedBox(height: 16.h),
                  Text(
                    'No messages yet',
                    style: TextStyle(fontSize: 16.sp, color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: EdgeInsets.symmetric(vertical: 16.h),
            itemCount: snapshot.data!.docs.length,
            separatorBuilder: (context, index) => Divider(height: 1.h, indent: 80.w),
            itemBuilder: (context, index) {
              final chatDoc = snapshot.data!.docs[index];
              final data = chatDoc.data() as Map<String, dynamic>;
              
              // Find the other participant's ID
              final participants = List<String>.from(data['participants'] ?? []);
              final otherUserId = participants.firstWhere((id) => id != _currentUserId, orElse: () => '');
              
              // Get metadata for display (stored during sendMessage)
              final otherUserName = data['name_$otherUserId'] ?? 'User';
              final otherUserImage = data['image_$otherUserId'] ?? '';
              final lastMsg = data['lastMessage'] ?? '';
              final lastDateStr = data['lastMessageDate'] ?? '';
              
              DateTime? lastDate;
              if (lastDateStr.isNotEmpty) {
                lastDate = DateTime.parse(lastDateStr);
              }

              return ListTile(
                leading: CircleAvatar(
                  radius: 30.r,
                  backgroundColor: const Color(0xFFEAF2FF),
                  backgroundImage: otherUserImage.isNotEmpty 
                      ? (otherUserImage.startsWith('http') 
                          ? NetworkImage(otherUserImage) 
                          : (otherUserImage.startsWith('assets') 
                              ? AssetImage(otherUserImage) as ImageProvider
                              : const AssetImage(AppImages.providerImage)))
                      : const AssetImage(AppImages.providerImage),
                ),
                title: Text(
                  otherUserName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    color: const Color(0xFF1B2228),
                  ),
                ),
                subtitle: Text(
                  lastMsg,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                ),
                trailing: Text(
                  lastDate != null ? DateFormat('hh:mm a').format(lastDate) : '',
                  style: TextStyle(fontSize: 12.sp, color: Colors.grey[400]),
                ),
                onTap: () {
                  // Open chat with this person
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatScreen(
                        provider: Provider.fromProfileModel(
                          id: otherUserId,
                          name: otherUserName,
                          profession: 'Chat Partner',
                          rating: 0,
                          location: '',
                          countReview: 0,
                          imageUrl: otherUserImage,
                          isAvailable: true,
                          isVerified: false,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
