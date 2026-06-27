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

    if (messageDate == today) {
      return _formatTime(message.date);
    }

    final yesterday = today.subtract(const Duration(days: 1));
    if (messageDate == yesterday) {
      return 'Yesterday';
    }

    return '${message.date.day}/${message.date.month}/${message.date.year}';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = date.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  String? get displayImageUrl {
    if (message.type == MessageType.image) {
      return message.imageUrl;
    }
    return null;
  }

  String? get displayFileUrl {
    if (message.type == MessageType.file) {
      return message.fileUrl;
    }
    return null;
  }

  /// Type checks
  bool get isText => message.type == MessageType.text;

  bool get isFile => message.type == MessageType.file;

  bool get isImage => message.type == MessageType.image;

  bool get isLocation => message.type == MessageType.location;

  /// File name to display
  String? get displayFileName => message.fileName;

  /// File status
  String? get displayFileStatus {
    if (message.fileStatus == null) return null;
    return switch (message.fileStatus!) {
      FileStatus.upLoading => 'Uploading...',
      FileStatus.sent => 'Sent',
      FileStatus.failed => 'Failed',
    };
  }

  Color get fileStatusColor {
    if (message.fileStatus == null) return Colors.grey;
    return switch (message.fileStatus!) {
      FileStatus.upLoading => Colors.orange,
      FileStatus.sent => Colors.green,
      FileStatus.failed => Colors.red,
    };
  }

  IconData? get fileStatusIcon {
    if (message.fileStatus == null) return null;
    return switch (message.fileStatus!) {
      FileStatus.upLoading => Icons.access_time,
      FileStatus.sent => Icons.check,
      FileStatus.failed => Icons.error_outline,
    };
  }

  String? get displayLatitude {
    if (message.type == MessageType.location) {
      return message.latitude?.toStringAsFixed(6);
    }
    return null;
  }

  String? get displayLongitude {
    if (message.type == MessageType.location) {
      return message.longitude?.toStringAsFixed(6);
    }
    return null;
  }

  String? get mapUrl {
    if (message.type == MessageType.location) {
      return message.mapUrl;
    }
    return null;
  }


  String? get displayCity => message.city;
  String? get displayCityAr => message.cityAr;
  String? get displayArea => message.area;
  String? get displayAreaAr => message.areaAr;
  String? get displayCountry => message.country;
  String? get displayRegion => message.region;
  String? get displayPlaceUrl => message.placeUrl;
  String? get displayNameAr => message.nameAr;

  Color get bubbleColor {
    return message.isSenderByMe ? const Color(0xff013958) : Colors.white;
  }

  Color get textColor {
    return message.isSenderByMe ? Colors.white : const Color(0xff4D4D4D);
  }

  Color get timeColor {
    return message.isSenderByMe ? Colors.white.withValues(alpha: 0.7) : const Color(0xff797979);
  }

  Alignment get messageAlignment {
    return message.isSenderByMe ? Alignment.centerRight : Alignment.centerLeft;
  }
}
