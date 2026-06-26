import 'dart:io';
import 'package:build_guard/feature/ChatProvider/models/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path/path.dart' as path;

class FirebaseChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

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
    await _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc(message.id)
        .set(message.toFirestore());

    // Update last message in the chat document for list view (optional but good practice)
    await _firestore.collection('chats').doc(chatId).set({
      'lastMessage': message.messageText,
      'lastMessageDate': message.date.toIso8601String(),
      'participants': chatId.split('_'),
    }, SetOptions(merge: true));
  }

  // Upload file to Firebase Storage
  Future<String> uploadFile(File file, String folder) async {
    String fileName = '${DateTime.now().millisecondsSinceEpoch}_${path.basename(file.path)}';
    Reference ref = _storage.ref().child(folder).child(fileName);
    UploadTask uploadTask = ref.putFile(file);
    TaskSnapshot snapshot = await uploadTask;
    return await snapshot.ref.getDownloadURL();
  }
}
