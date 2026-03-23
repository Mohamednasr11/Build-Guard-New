import 'package:build_guard/feature/book_appointement/domain/entities/service_type.dart';
import 'package:build_guard/feature/book_appointement/domain/entities/time_slot.dart';
import 'package:equatable/equatable.dart';

class BookAppointmentState extends Equatable {
  final ServiceType serviceType;
  final DateTime focusedMonth;
  final DateTime? selectedDate;
  final String? selectedTimeSlot;
  final double? latitude;
  final double? longitude;
  final String? mapImageUrl;
  final String? locationAddress;
  final String? reportPath;
  final String? fileSize;
  final String? reportName;
  final bool isSubmitting;
  final List<TimeSlot> availableTimeSlots;

  const BookAppointmentState({
    this.serviceType = ServiceType.repairAssessment,
    required this.focusedMonth,
    this.selectedDate,
    this.selectedTimeSlot,
    this.mapImageUrl,
    this.reportPath,
    this.reportName,
    this.fileSize,
    this.latitude,
    this.longitude,
    this.locationAddress,
    this.isSubmitting = false,
    this.availableTimeSlots = const [
      TimeSlot(label: '09:00 AM'),
      TimeSlot(label: '10:00 AM'),
      TimeSlot(label: '11:00 AM'),
      TimeSlot(label: '12:00 PM'),
      TimeSlot(label: '01:00 PM', isAvailable: false),
      TimeSlot(label: '02:00 PM'),
      TimeSlot(label: '03:00 PM'),
      TimeSlot(label: '04:00 PM', isAvailable: false),
      TimeSlot(label: '05:00 PM', isAvailable: false),
    ],
  });

  int get totalFee => 100 + serviceType.extraFee;

  BookAppointmentState copyWith({
    ServiceType? serviceType,
    DateTime? focusedMonth,
    DateTime? selectedDate,
    String? selectedTimeSlot,
    String? reportPath,
    String? mapImageUrl,
    String? reportName,
    String? fileSize,
    double? latitude,
    double? longitude,
    String? locationAddress,
    bool? isSubmitting,
    List<TimeSlot>? availableTimeSlots,
    bool clearSelectedDate = false,
    bool clearSelectedTimeSlot = false,
    bool clearReportPath = false,
  }) {
    return BookAppointmentState(
      serviceType: serviceType ?? this.serviceType,
      focusedMonth: focusedMonth ?? this.focusedMonth,
      selectedDate: clearSelectedDate
          ? null
          : (selectedDate ?? this.selectedDate),
      selectedTimeSlot: clearSelectedTimeSlot
          ? null
          : (selectedTimeSlot ?? this.selectedTimeSlot),
      reportPath: clearReportPath ? null : (reportPath ?? this.reportPath),
      reportName: clearReportPath ? null : (reportName ?? this.reportName),
      mapImageUrl: mapImageUrl??mapImageUrl,
      fileSize: fileSize ?? this.fileSize,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      locationAddress: locationAddress ?? this.locationAddress,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      availableTimeSlots: availableTimeSlots ?? this.availableTimeSlots,
    );
  }

  @override
  List<Object?> get props => [
    serviceType,
    focusedMonth,
    selectedDate,
    selectedTimeSlot,
    reportPath,
    mapImageUrl,
    reportName,
    latitude,
    longitude,
    locationAddress,
    fileSize,
    isSubmitting,
    availableTimeSlots,
  ];
}
