import '../entities/booking_entity.dart';

abstract class BookingRoleRepository {
  Future<void> saveBooking(BookingEntity booking);
  Future<List<BookingEntity>> getAllBookings();
  Future<BookingEntity?> getBookingForProvider(String providerId);
  Future<bool> hasActiveBooking(String providerId);
  Future<void> clearBooking(String providerId);
}
