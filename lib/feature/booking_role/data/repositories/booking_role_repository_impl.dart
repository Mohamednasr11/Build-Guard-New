import '../../domain/entities/booking_entity.dart';
import '../../domain/repositories/booking_role_repository.dart';
import '../datasources/booking_local_data_source.dart';
import '../models/booking_model.dart';

class BookingRoleRepositoryImpl implements BookingRoleRepository {
  final BookingLocalDataSource _localDataSource;

  BookingRoleRepositoryImpl(this._localDataSource);

  @override
  Future<void> saveBooking(BookingEntity booking) async {
    final model = BookingModel.fromEntity(booking);
    await _localDataSource.saveBooking(model);
  }

  @override
  Future<List<BookingEntity>> getAllBookings() async {
    return _localDataSource.getAllBookings();
  }

  @override
  Future<BookingEntity?> getBookingForProvider(String providerId) async {
    return _localDataSource.getBookingForProvider(providerId);
  }

  @override
  Future<bool> hasActiveBooking(String providerId) async {
    final booking = await _localDataSource.getBookingForProvider(providerId);
    return booking != null && booking.isActive;
  }

  @override
  Future<void> clearBooking(String providerId) async {
    await _localDataSource.clearBooking(providerId);
  }
}
