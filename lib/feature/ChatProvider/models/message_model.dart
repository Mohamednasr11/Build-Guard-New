import 'package:build_guard/feature/ChatProvider/models/message_enums.dart';
import 'package:equatable/equatable.dart';
class Message extends Equatable {
  final String id;
  final String messageText;
  final DateTime date;
  final bool isSenderByMe;
  final MessageType type;
  final String? fileName;
  final String? fileUrl;
  final String? imageUrl;
  final FileStatus? fileStatus;

  const Message({
    required this.id,
    required this.messageText,
    required this.date,
    required this.isSenderByMe,
    this.type = MessageType.text,
    this.fileName,
    this.fileUrl,
    this.fileStatus,
    this.imageUrl,
  });

  factory Message.text({
    required String id,
    required String messageText,
    required DateTime date,
    required bool isSenderByMe,
  }) {
    return Message(
      id: id,
      messageText: messageText,
      date: date,
      isSenderByMe: isSenderByMe,
      type: MessageType.text,
    );
  }

  factory Message.file({
    required String id,
    required String messageText,
    required DateTime date,
    required bool isSenderByMe,
    required String fileName,
    required String fileUrl,
    FileStatus? fileStatus,
  }) {
    return Message(
      id: id,
      messageText: messageText,
      date: date,
      isSenderByMe: isSenderByMe,
      type: MessageType.file,
      fileName: fileName,
      fileUrl: fileUrl,
      fileStatus: fileStatus,
    );
  }

  factory Message.image({
    required String id,
    required DateTime date,
    required bool isSenderByMe,
    required String imageUrl,
    String messageText = '',
  }) {
    return Message(
      id: id,
      messageText: messageText,
      date: date,
      isSenderByMe: isSenderByMe,
      type: MessageType.image,
      imageUrl: imageUrl,
    );
  }

  factory Message.location({
    required String id,
    required String messageText,
    required DateTime date,
    required bool isSenderByMe,
    required String fileUrl,
  }) {
    return Message(
      id: id,
      messageText: messageText,
      date: date,
      isSenderByMe: isSenderByMe,
      type: MessageType.location,
      fileUrl: fileUrl,
    );
  }

  @override
  List<Object?> get props => [
    id,
    messageText,
    date,
    isSenderByMe,
    type,
    fileName,
    fileUrl,
    fileStatus,
  ];
}
