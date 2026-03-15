import 'package:build_guard/core/constant/color_const.dart';
import 'package:build_guard/core/routes/route.dart';
import 'package:build_guard/feature/ChatProvider/presentation/screens/document_preview.dart';
import 'package:build_guard/feature/booking_role/presentation/widgets/payment_confirmation_dialog.dart';
import 'package:build_guard/feature/providerHome/models/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/book_appointement_state.dart';
import '../cubit/book_appointment_cubit.dart';
import '../widgets/service_type_selector.dart';
import '../widgets/appointment_calendar.dart';
import '../widgets/time_slot_selector.dart';
import '../widgets/attach_report_section.dart';
import '../widgets/location_section.dart';
import '../widgets/note_section.dart';
import '../widgets/bottom_booking_bar.dart';

class BookProviderScreen extends StatelessWidget {
  final Provider? provider;
  final Function(String documentPath, String documentName)? onDocumentSelected;

  const BookProviderScreen({super.key, this.provider, this.onDocumentSelected});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BookAppointmentCubit(),
      child: _BookAppointmentView(
        onDocumentSelected: onDocumentSelected,
        provider: provider,
      ),
    );
  }
}

class _BookAppointmentView extends StatelessWidget {
  final Provider? provider;
  final Function(String documentPath, String documentName)? onDocumentSelected;

  const _BookAppointmentView({this.onDocumentSelected, this.provider});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffe0e0e0),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(140),
        child: Container(
          height: 140,
          decoration: const BoxDecoration(
            color: Color(0xff013958),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const SizedBox(width: 82),
                  const Text(
                    'Book Appointment',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: BlocBuilder<BookAppointmentCubit, BookAppointmentState>(
        builder: (context, state) {
          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ServiceTypeSelector(
                        selected: state.serviceType,
                        onSelected: context
                            .read<BookAppointmentCubit>()
                            .selectedServiceType,
                      ),
                      const SizedBox(height: 20),

                      const _SectionTitle(title: 'Select date'),
                      const SizedBox(height: 10),

                      AppointmentCalendar(
                        focusedMonth: state.focusedMonth,
                        selectedDate: state.selectedDate,
                        onPreviousMonth: context
                            .read<BookAppointmentCubit>()
                            .previousMonth,
                        onNextMonth: context
                            .read<BookAppointmentCubit>()
                            .nextMonth,
                        onDateSelected: context
                            .read<BookAppointmentCubit>()
                            .selectedDate,
                      ),

                      const SizedBox(height: 24),

                      const _SectionTitle(title: 'Available Time'),
                      const SizedBox(height: 10),

                      TimeSlotSelector(
                        timeSlots: state.availableTimeSlots,
                        selectedTimeSlot: state.selectedTimeSlot,
                        onSelected: context
                            .read<BookAppointmentCubit>()
                            .selectedTimeSlot,
                      ),

                      const SizedBox(height: 24),

                      AttachReportSection(
                        fileSize: state.fileSize,
                        reportPath: state.reportPath,
                        reportName: state.reportName,
                        onRemove: () {
                          context.read<BookAppointmentCubit>().removeReport();
                        },
                        onPreview: () {
                          if (state.reportPath != null) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DocumentPreviewScreen(
                                  documentPath: state.reportPath!,
                                  documentName: state.reportName ?? '',
                                ),
                              ),
                            );
                          }
                        },
                        onAttach: () {
                          _pickFile(context);
                        },
                      ),

                      const SizedBox(height: 24),

                      const _SectionTitle(title: 'Set Location'),
                      const SizedBox(height: 10),

                      LocationSection(
                        address: state.locationAddress,
                        onChooseLocation: () async {
                          final result =
                              await Navigator.pushNamed(
                                    context,
                                    AppRoute.locationPickerScreen,
                                  )
                                  as Map<String, dynamic>?;
                          if (result != null && context.mounted) {
                            final latitude = result['latitude'] as double;
                            final longitude = result['longitude'] as double;
                            final address =
                                result['address'] as String? ??
                                result['city'] as String? ??
                                'Selected Location';
                            final staticMapUrl =
                                result['placeUrl'] as String? ?? '';
                            context.read<BookAppointmentCubit>().setLocation(
                              latitude: latitude,
                              longitude: longitude,
                              address: address,
                            );
                            context
                                .read<BookAppointmentCubit>()
                                .updateReportPath(
                                  staticMapUrl,
                                  'Share Location',
                                );
                          }
                        },
                      ),

                      const SizedBox(height: 24),

                      const NoteSection(),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              BottomBookingBar(
                totalFee: state.totalFee,
                selectedDate: state.selectedDate,
                selectedTimeSlot: state.selectedTimeSlot,
                isSubmitting: state.isSubmitting,
                onConfirm: () async {
                  if (state.selectedDate == null ||
                      state.selectedTimeSlot == null) {
                    return;
                  }

                  if (provider != null) {
                    final result = await PaymentConfirmationDialog.show(
                      context,
                      providerId: provider!.id,
                      providerName: provider!.name,
                      serviceType: state.serviceType.label,
                      date: state.selectedDate!,
                      timeSlot: state.selectedTimeSlot!,
                      totalFee: state.totalFee,
                    );

                    if (result == true && context.mounted) {
                      Navigator.pop(context);
                    }
                  } else {
                    context.read<BookAppointmentCubit>().confirmBooking();
                  }
                },
              ),
            ],
          );
        },
      ),
    );
  }

  void _pickFile(BuildContext context) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt', 'xls', 'xlsx'],
        allowMultiple: false,
      );

      if (result != null && result.files.isNotEmpty) {
        final file = result.files.first;

        final previewResult = await Navigator.push<Map<String, dynamic>>(
          context,
          MaterialPageRoute(
            builder: (_) => DocumentPreviewScreen(
              documentPath: file.path!,
              documentName: file.name,
            ),
          ),
        );

        if (previewResult != null && context.mounted) {
          final path = previewResult['path'] as String;
          final name = previewResult['name'] as String;
          context.read<BookAppointmentCubit>().updateReportPath(path, name);
          if (onDocumentSelected != null) {
            onDocumentSelected!(path, name);
          }
        }
      }
    } catch (e) {
      debugPrint('Error in picking document: $e');
    }
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryColor,
      ),
    );
  }
}
