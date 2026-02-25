import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/booking_model.dart';

class BookingLocalDataSource {
  static const String _bookingsKey = 'user_bookings';

  Future<void> saveBooking(BookingModel booking) async {
    final prefs = await SharedPreferences.getInstance();
    final bookings = await getAllBookings();

    // Remove existing booking for same provider (replace)
    bookings.removeWhere((b) => b.providerId == booking.providerId);
    bookings.add(booking);

    final jsonList = bookings.map((b) => b.toJson()).toList();
    await prefs.setString(_bookingsKey, jsonEncode(jsonList));
  }

  Future<List<BookingModel>> getAllBookings() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_bookingsKey);

    if (jsonString == null) return [];

    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList
        .map((json) => BookingModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  Future<BookingModel?> getBookingForProvider(String providerId) async {
    final bookings = await getAllBookings();
    try {
      return bookings.firstWhere((b) => b.providerId == providerId);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearBooking(String providerId) async {
    final prefs = await SharedPreferences.getInstance();
    final bookings = await getAllBookings();

    bookings.removeWhere((b) => b.providerId == providerId);

    final jsonList = bookings.map((b) => b.toJson()).toList();
    await prefs.setString(_bookingsKey, jsonEncode(jsonList));
  }
}
