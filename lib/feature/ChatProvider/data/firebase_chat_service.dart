import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:build_guard/core/storage/secure_storage_service.dart';
import 'package:image/image.dart' as img;
import 'package:build_guard/feature/ChatProvider/models/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../models/message_enums.dart';

class FirebaseChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Generate a unique chat ID based on two user IDs
  String getChatId(String userId1, String userId2) {
    List<String> ids = [userId1, userId2];
    ids.sort(); // Consistent ID regardless of who starts the chat
    return ids.join('_');
  }

  // Stream of messages for a specific chat
  Stream<List<Message>> getMessages(String chatId, String currentUserId) {
    return _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('date', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Message.fromFirestore(doc.data(), currentUserId))
          .toList();
    });
  }

  // Send a message
  Future<void> sendMessage(String chatId, Message message) async {
    try {
      debugPrint('[FirebaseChatService] sendMessage starting for chatId: $chatId');
      
      // Get current user info to update metadata
      final currentUserName = await SecureStorageService.getFullName() ?? 'User';
      final currentUserImage = await SecureStorageService.getProfileImage() ?? '';
      final currentUserId = message.senderId;

      await _firestore
          .collection('chats')
          .doc(chatId)
          .collection('messages')
          .doc(message.id)
          .set(message.toFirestore());
      debugPrint('[FirebaseChatService] Message document set successfully');

      // Update last message and metadata in the chat document
      await _firestore.collection('chats').doc(chatId).set({
        'lastMessage': message.type == MessageType.text ? message.messageText : message.type.name,
        'lastMessageDate': message.date.toIso8601String(),
        'participants': chatId.split('_'),
        'name_$currentUserId': currentUserName,
        'image_$currentUserId': currentUserImage,
      }, SetOptions(merge: true));
      debugPrint('[FirebaseChatService] Chat summary updated successfully');
    } catch (e) {
      debugPrint('[FirebaseChatService] Error in sendMessage: $e');
      rethrow;
    }
  }

  // Update chat room metadata (names, images) without sending a message
  Future<void> updateChatMetadata(String chatId, String otherUserId, String otherUserName, String otherUserImage) async {
    try {
      final currentUserName = await SecureStorageService.getFullName() ?? 'User';
      final currentUserImage = await SecureStorageService.getProfileImage() ?? '';
      final currentUserId = await SecureStorageService.getUserId();

      if (currentUserId == null) return;

      await _firestore.collection('chats').doc(chatId).set({
        'participants': chatId.split('_'),
        'name_$currentUserId': currentUserName,
        'image_$currentUserId': currentUserImage,
        'name_$otherUserId': otherUserName,
        'image_$otherUserId': otherUserImage,
      }, SetOptions(merge: true));
      debugPrint('[FirebaseChatService] Chat metadata updated for both parties');
    } catch (e) {
      debugPrint('[FirebaseChatService] Error updating metadata: $e');
    }
  }

  // Alias for sendMessage to match user's preferred terminology
  Future<void> addMessageToChat(String chatId, Message message) async {
    return sendMessage(chatId, message);
  }

  // Conceptually "save" the image and get a URL (Base64 string)
  Future<String?> saveChatAttachment(File file, {bool isImage = false}) async {
    return fileToBase64(file, isImage: isImage);
  }

  // Convert file to Base64 string with optional Compression for images
  Future<String> fileToBase64(File file, {bool isImage = false}) async {
    try {
      debugPrint('[FirebaseChatService] fileToBase64 started, isImage: $isImage');
      Uint8List fileBytes;
      
      if (isImage) {
        final rawBytes = await file.readAsBytes();
        debugPrint('[FirebaseChatService] Raw bytes length: ${rawBytes.length}');
        img.Image? image = img.decodeImage(rawBytes);
        if (image != null) {
          // Resize if too large and compress quality
          if (image.width > 800) {
            debugPrint('[FirebaseChatService] Resizing image from ${image.width}');
            image = img.copyResize(image, width: 800);
          }
          fileBytes = Uint8List.fromList(img.encodeJpg(image, quality: 60)); // Lower quality to save space
          debugPrint('[FirebaseChatService] Compressed bytes length: ${fileBytes.length}');
        } else {
          debugPrint('[FirebaseChatService] Image decoding failed, using raw bytes');
          fileBytes = rawBytes;
        }
      } else {
        fileBytes = await file.readAsBytes();
      }
      
      final base64String = base64Encode(fileBytes);
      debugPrint('[FirebaseChatService] Base64 string length: ${base64String.length}');
      
      if (base64String.length > 1000000) {
        debugPrint('[FirebaseChatService] WARNING: Base64 string exceeds 1MB limit!');
      }
      
      return base64String;
    } catch (e) {
      debugPrint('[FirebaseChatService] Error in fileToBase64: $e');
      rethrow;
    }
  }
}
