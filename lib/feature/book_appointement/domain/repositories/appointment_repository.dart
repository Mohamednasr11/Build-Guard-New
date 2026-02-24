import 'dart:io';

abstract class AppointmentRepository {
  Future<void> bookAppointment({
    required String serviceType,
    required DateTime date,
    required String timeSlot,
    required double latitude,
    required double longitude,
    File? report,
  });
  Future<List<String>>getAvailableTimeSlots(DateTime date);
}
