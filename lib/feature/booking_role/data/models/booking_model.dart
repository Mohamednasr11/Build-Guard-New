import '../../domain/entities/booking_entity.dart';

class BookingModel extends BookingEntity {
  const BookingModel({
    required super.id,
    required super.providerId,
    required super.providerName,
    required super.serviceType,
    required super.date,
    required super.timeSlot,
    required super.totalFee,
    required super.bookedAt,
    super.status, required bool isActive,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      isActive: json['isActive'] as bool,
      id: json['id'] as String,
      providerId: json['providerId'] as String,
      providerName: json['providerName'] as String,
      serviceType: json['serviceType'] as String,
      date: DateTime.parse(json['date'] as String),
      timeSlot: json['timeSlot'] as String,
      totalFee: json['totalFee'] as int,
      bookedAt: DateTime.parse(json['bookedAt'] as String),
      status: BookingStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => BookingStatus.confirmed,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'isActive': isActive,
      'providerId': providerId,
      'providerName': providerName,
      'serviceType': serviceType,
      'date': date.toIso8601String(),
      'timeSlot': timeSlot,
      'totalFee': totalFee,
      'bookedAt': bookedAt.toIso8601String(),
      'status': status.name,
    };
  }

  factory BookingModel.fromEntity(BookingEntity entity) {
    return BookingModel(
      id: entity.id,
      providerId: entity.providerId,
      providerName: entity.providerName,
      serviceType: entity.serviceType,
      date: entity.date,
      timeSlot: entity.timeSlot,
      totalFee: entity.totalFee,
      bookedAt: entity.bookedAt,
      status: entity.status,
      isActive: entity.isActive,

    );
  }
}
