import 'package:build_guard/feature/book_appointement/domain/entities/service_type.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'book_appointement_state.dart';

class BookAppointmentCubit extends Cubit<BookAppointmentState> {
  BookAppointmentCubit()
    : super(BookAppointmentState(focusedMonth: DateTime(2026, 1)));

  void selectedServiceType(ServiceType type) {
    emit(state.copyWith(serviceType: type));
  }

  void selectedDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }

  void selectedTimeSlot(String timeSlot) {
    final slot = state.availableTimeSlots.where((s) => s.label == timeSlot).firstOrNull;
    if (slot == null || !slot.isAvailable) return;
    emit(state.copyWith(selectedTimeSlot: timeSlot));
  }

  void nextMonth() {
    final next = DateTime(
      state.focusedMonth.year,
      state.focusedMonth.month + 1,
    );
    emit(state.copyWith(focusedMonth: next));
  }

  void previousMonth() {
    final previous = DateTime(
      state.focusedMonth.year,
      state.focusedMonth.month - 1,
    );
    emit(state.copyWith(focusedMonth: previous));
  }

  void setReportPath(String path) {
    emit(state.copyWith(reportPath: path));
  }
  Future<void>updateReportPath({required String path,required String name,String?size})async {
    emit(state.copyWith(
      reportPath: path,
      reportName: name,
      fileSize: size,
    ));
  }
  void removeReport(){
    emit(state.copyWith(clearReportPath: true));
  }



  void setLocation({
    required double latitude,
    required double longitude,
    required String address,
    required String mapImageUrl,
  }) {
    print('🔄 Cubit: Setting New Location');
    print('📍 Address: $address');
    print('🖼️ Image URL: $mapImageUrl');
    emit(
      state.copyWith(
        latitude: latitude,
        longitude: longitude,
        locationAddress: address,
        mapImageUrl:mapImageUrl,
      ),
    );
  }

  Future<void> confirmBooking() async {
    if (state.selectedDate == null || state.selectedTimeSlot == null) return;
    emit(state.copyWith(isSubmitting: true));
    await Future.delayed(const Duration(seconds: 2));
    emit(state.copyWith(isSubmitting: false));
  }

}
