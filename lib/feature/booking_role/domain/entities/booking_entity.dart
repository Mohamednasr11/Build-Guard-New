import 'package:equatable/equatable.dart';

enum BookingStatus { pending, confirmed, completed, cancelled }

class BookingEntity extends Equatable {
  final String id;
  final String providerId;
  final String providerName;
  final String serviceType;
  final DateTime date;
  final String timeSlot;
  final int totalFee;
  final DateTime bookedAt;
  final BookingStatus status;

  const BookingEntity({
    required this.id,
    required this.providerId,
    required this.providerName,
    required this.serviceType,
    required this.date,
    required this.timeSlot,
    required this.totalFee,
    required this.bookedAt,
    this.status = BookingStatus.confirmed,
  });

  bool get isActive =>
      status == BookingStatus.confirmed || status == BookingStatus.pending;

  @override
  List<Object?> get props => [
    id,
    providerId,
    providerName,
    serviceType,
    date,
    timeSlot,
    totalFee,
    bookedAt,
    status,
  ];
}
