import 'package:build_guard/feature/ChatProvider/models/message_enums.dart';
import 'package:build_guard/feature/ChatProvider/models/message_model.dart';
import 'package:flutter/material.dart';

class MessageViewModel {
  final Message message;

  MessageViewModel(this.message);

  /// Text to display
  String get displayMessageText => message.messageText;

  /// Sender flag
  bool get displaySentByMe => message.isSenderByMe;

  /// Date or time to display
  String get displayDate {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDate = DateTime(
      message.date.year,
      message.date.month,
      message.date.day,
    );

    // Today → show time
    if (messageDate == today) {
      return _formatTime(message.date);
    }

    // Yesterday
    final yesterday = today.subtract(const Duration(days: 1));
    if (messageDate == yesterday) {
      return 'Yesterday';
    }

    // Any other day
    return '${message.date.day}/${message.date.month}/${message.date.year}';
  }

  /// Time formatter (12h format)
  String _formatTime(DateTime date) {
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = date.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  /// Type checks
  bool get isText => message.type == MessageType.text;

  bool get isFile => message.type == MessageType.file;

  bool get isImage => message.type == MessageType.image;

  bool get isLocation => message.type == MessageType.location;

  bool get hasFile => message.fileUrl != null;

  /// File name to display
  String? get displayFileName => message.fileName;

  /// File URL
  String? get displayFileUrl => message.fileUrl;

  /// File status text
  String? get displayFileStatus {
    if (message.fileStatus == null) return null;
    return switch (message.fileStatus!) {
      FileStatus.upLoading => 'Uploading...',
      FileStatus.sent => 'Sent',
      FileStatus.failed => 'Failed',
    };
  }

  // File Status Color
  Color get fileStatusColor {
    if (message.fileStatus == null) return Colors.grey;
    return switch (message.fileStatus!) {
      FileStatus.upLoading => Colors.orange,
      FileStatus.sent => Colors.green,
      FileStatus.failed => Colors.red,
    };
  }

  // Check the file is still uploading
  bool get isFileUploading => message.fileStatus == FileStatus.upLoading;

  // File Status Icon
  IconData? get fileStatusIcon {
    if (message.fileStatus == null) return null;
    return switch (message.fileStatus!) {
      FileStatus.upLoading => Icons.access_time,
      FileStatus.sent => Icons.check,
      FileStatus.failed => Icons.error_outline,
    };
  }

  // Message Bubble Color
  Color get bubbleColor {
    return displaySentByMe ? const Color(0xff013958) : Colors.white;
  }

  // Message Text Color
  Color get textColor {
    return displaySentByMe ? Colors.white : const Color(0xff4D4D4D);
  }

  // Time Text Color
  Color get timeColor {
    return displaySentByMe ? Colors.white : const Color(0xff4D4D4D);
  }

  // Message Alignment
  Alignment get messageAlignment {
    return displaySentByMe ? Alignment.centerRight : Alignment.centerLeft;
  }
}
