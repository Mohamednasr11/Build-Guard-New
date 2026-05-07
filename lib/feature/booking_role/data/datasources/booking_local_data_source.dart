import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../provider/provider_profile/database/provider_database.dart';
import '../models/booking_model.dart';

class BookingLocalDataSource {
  static const String _bookingsKey = 'user_bookings';
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  Future<void> saveBooking(BookingModel booking) async {
    // 1. حفظ في قاعدة بيانات SQL الجديدة (للأداء الاحترافي)
    await _dbHelper.insertBooking({
      'id': booking.id,
      'providerId': booking.providerId,
      'userName': booking.providerName, // أو اسم المستخدم الحالي
      'serviceType': booking.serviceType,
      'status': booking.isActive ? 'Active' : 'Completed',
      'date': booking.date.toIso8601String(),
    });

    // 2. إرسال إشعار تلقائي
    await _dbHelper.insertNotification(
      'New Booking',
      'Successfully booked ${booking.serviceType} with ${booking.providerName}',
      'booking',
    );

    // 3. الحفاظ على النسخة الاحتياطية في SharedPreferences (اختياري)
    final prefs = await SharedPreferences.getInstance();
    final bookings = await getAllBookings();
    bookings.removeWhere((b) => b.providerId == booking.providerId);
    bookings.add(booking);
    final jsonList = bookings.map((b) => b.toJson()).toList();
    await prefs.setString(_bookingsKey, jsonEncode(jsonList));
  }

  Future<List<BookingModel>> getAllBookings() async {
    // نحاول القراءة من SQL أولاً
    try {
      final dbBookings = await _dbHelper.database.then((db) => db.query('bookings'));
      if (dbBookings.isNotEmpty) {
        return dbBookings.map((json) {
          return BookingModel(
            id: json['id'] as String,
            providerId: json['providerId'] as String,
            providerName: json['userName'] as String,
            serviceType: json['serviceType'] as String,
            date: DateTime.parse(json['date'] as String),
            timeSlot: '', // يمكن إضافته للهيكل لاحقاً
            totalFee: 0,
            bookedAt: DateTime.now(),
            isActive: json['status'] == 'Active',
          );
        }).toList();
      }
    } catch (e) {
      print('Error reading from SQL: $e');
    }

    // fallback to SharedPreferences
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
