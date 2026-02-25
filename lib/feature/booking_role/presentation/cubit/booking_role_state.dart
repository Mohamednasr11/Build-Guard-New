import 'package:equatable/equatable.dart';

import '../../domain/entities/booking_entity.dart';

class BookingRoleState extends Equatable {
  final List<BookingEntity> bookings;
  final bool isLoaded;

  const BookingRoleState({
    this.bookings = const [],
    this.isLoaded = false,
  });

  bool hasActiveBookingWith(String providerId) {
    return bookings.any((b) => b.providerId == providerId && b.isActive);
  }

  BookingEntity? getBookingForProvider(String providerId) {
    try {
      return bookings.firstWhere((b) => b.providerId == providerId);
    } catch (_) {
      return null;
    }
  }

  BookingRoleState copyWith({
    List<BookingEntity>? bookings,
    bool? isLoaded,
  }) {
    return BookingRoleState(
      bookings: bookings ?? this.bookings,
      isLoaded: isLoaded ?? this.isLoaded,
    );
  }

  @override
  List<Object?> get props => [bookings, isLoaded];
}
