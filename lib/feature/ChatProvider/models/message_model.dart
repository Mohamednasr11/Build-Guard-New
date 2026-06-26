import 'package:build_guard/feature/ChatProvider/models/message_enums.dart';
import 'package:equatable/equatable.dart';

class Message extends Equatable {
  final String id;
  final String senderId;
  final String messageText;
  final DateTime date;
  final bool isSenderByMe;
  final MessageType type;
  final String? fileName;
  final String? fileUrl;
  final String? imageUrl;
  final FileStatus? fileStatus;
  final double? latitude;
  final double? longitude;
  final String? mapUrl;
  final String? city;
  final String? cityAr;
  final String? area;
  final String? areaAr;
  final String? country;
  final String? region;
  final String? placeUrl;
  final String? nameAr;

  const Message({
    required this.id,
    required this.senderId,
    required this.messageText,
    required this.date,
    required this.isSenderByMe,
    this.type = MessageType.text,
    this.fileName,
    this.fileUrl,
    this.fileStatus,
    this.imageUrl,
    this.latitude,
    this.longitude,
    this.mapUrl,
    this.city,
    this.cityAr,
    this.area,
    this.areaAr,
    this.country,
    this.region,
    this.placeUrl,
    this.nameAr,
  });

  factory Message.text({
    required String id,
    required String senderId,
    required String messageText,
    required DateTime date,
    required bool isSenderByMe,
  }) {
    return Message(
      id: id,
      senderId: senderId,
      messageText: messageText,
      date: date,
      isSenderByMe: isSenderByMe,
      type: MessageType.text,
    );
  }

  factory Message.file({
    required String id,
    required String senderId,
    required String messageText,
    required DateTime date,
    required bool isSenderByMe,
    required String fileName,
    required String fileUrl,
    FileStatus? fileStatus,
  }) {
    return Message(
      id: id,
      senderId: senderId,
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
    required String senderId,
    required DateTime date,
    required bool isSenderByMe,
    required String imageUrl,
    String messageText = '',
  }) {
    return Message(
      id: id,
      senderId: senderId,
      messageText: messageText,
      date: date,
      isSenderByMe: isSenderByMe,
      type: MessageType.image,
      imageUrl: imageUrl,
    );
  }

  factory Message.location({
    required String id,
    required String senderId,
    required String messageText,
    required DateTime date,
    required bool isSenderByMe,
    required double latitude,
    required double longitude,
    required String mapUrl,
    required String city,
    required String cityAr,
    required String area,
    required String areaAr,
    required String country,
    required String region,
    required String placeUrl,
    required String nameAr,
  }) {
    return Message(
      id: id,
      senderId: senderId,
      messageText: messageText,
      date: date,
      isSenderByMe: isSenderByMe,
      type: MessageType.location,
      latitude: latitude,
      longitude: longitude,
      mapUrl: mapUrl,
      city: city,
      cityAr: cityAr,
      area: area,
      areaAr: areaAr,
      country: country,
      region: region,
      placeUrl: placeUrl,
      nameAr: nameAr,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'senderId': senderId,
      'messageText': messageText,
      'date': date.toIso8601String(),
      'type': type.name,
      'fileName': fileName,
      'fileUrl': fileUrl,
      'imageUrl': imageUrl,
      'fileStatus': fileStatus?.name,
      'latitude': latitude,
      'longitude': longitude,
      'mapUrl': mapUrl,
      'city': city,
      'cityAr': cityAr,
      'area': area,
      'areaAr': areaAr,
      'country': country,
      'region': region,
      'placeUrl': placeUrl,
      'nameAr': nameAr,
    };
  }

  factory Message.fromFirestore(Map<String, dynamic> data, String currentUserId) {
    return Message(
      id: data['id'] ?? '',
      senderId: data['senderId'] ?? '',
      messageText: data['messageText'] ?? '',
      date: DateTime.parse(data['date']),
      isSenderByMe: data['senderId'] == currentUserId,
      type: MessageType.values.firstWhere(
        (e) => e.name == data['type'],
        orElse: () => MessageType.text,
      ),
      fileName: data['fileName'],
      fileUrl: data['fileUrl'],
      imageUrl: data['imageUrl'],
      fileStatus: data['fileStatus'] != null
          ? FileStatus.values.firstWhere(
              (e) => e.name == data['fileStatus'],
              orElse: () => FileStatus.sent,
            )
          : null,
      latitude: data['latitude'],
      longitude: data['longitude'],
      mapUrl: data['mapUrl'],
      city: data['city'],
      cityAr: data['cityAr'],
      area: data['area'],
      areaAr: data['areaAr'],
      country: data['country'],
      region: data['region'],
      placeUrl: data['placeUrl'],
      nameAr: data['nameAr'],
    );
  }

  @override
  List<Object?> get props => [
    id,
    senderId,
    messageText,
    date,
    isSenderByMe,
    type,
    fileName,
    fileUrl,
    fileStatus,
    imageUrl,
    latitude,
    longitude,
    mapUrl,
    city,
    cityAr,
    area,
    areaAr,
    country,
    region,
    placeUrl,
    nameAr,
  ];
}
