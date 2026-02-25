import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/booking_local_data_source.dart';
import '../../data/repositories/booking_role_repository_impl.dart';
import '../../domain/entities/booking_entity.dart';
import '../../domain/repositories/booking_role_repository.dart';
import 'booking_role_state.dart';

class BookingRoleCubit extends Cubit<BookingRoleState> {
  final BookingRoleRepository _repository;

  BookingRoleCubit({BookingRoleRepository? repository})
      : _repository = repository ??
            BookingRoleRepositoryImpl(BookingLocalDataSource()),
        super(const BookingRoleState());

  Future<void> loadBookings() async {
    final bookings = await _repository.getAllBookings();
    emit(state.copyWith(bookings: bookings, isLoaded: true));
  }

  bool hasActiveBookingWith(String providerId) {
    return state.hasActiveBookingWith(providerId);
  }

  Future<void> addBooking(BookingEntity booking) async {
    await _repository.saveBooking(booking);
    await loadBookings();
  }

  Future<void> removeBooking(String providerId) async {
    await _repository.clearBooking(providerId);
    await loadBookings();
  }
}
