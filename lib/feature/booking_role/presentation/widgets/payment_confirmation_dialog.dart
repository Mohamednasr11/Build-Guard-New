import 'package:flutter/material.dart';

import '../../domain/entities/booking_entity.dart';
import '../cubit/booking_role_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentConfirmationDialog extends StatefulWidget {
  final String providerId;
  final String providerName;
  final String serviceType;
  final DateTime date;
  final String timeSlot;
  final int totalFee;

  const PaymentConfirmationDialog({
    super.key,
    required this.providerId,
    required this.providerName,
    required this.serviceType,
    required this.date,
    required this.timeSlot,
    required this.totalFee,
  });

  static Future<bool?> show(
    BuildContext context, {
    required String providerId,
    required String providerName,
    required String serviceType,
    required DateTime date,
    required String timeSlot,
    required int totalFee,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => BlocProvider.value(
        value: context.read<BookingRoleCubit>(),
        child: PaymentConfirmationDialog(
          providerId: providerId,
          providerName: providerName,
          serviceType: serviceType,
          date: date,
          timeSlot: timeSlot,
          totalFee: totalFee,
        ),
      ),
    );
  }

  @override
  State<PaymentConfirmationDialog> createState() =>
      _PaymentConfirmationDialogState();
}

class _PaymentConfirmationDialogState extends State<PaymentConfirmationDialog> {
  bool _isProcessing = false;
  bool _isSuccess = false;

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

  Future<void> _processPayment() async {
    setState(() => _isProcessing = true);

    // Mock payment delay
    await Future.delayed(const Duration(seconds: 2));

    final booking = BookingEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      providerId: widget.providerId,
      providerName: widget.providerName,
      serviceType: widget.serviceType,
      date: widget.date,
      timeSlot: widget.timeSlot,
      totalFee: widget.totalFee,
      bookedAt: DateTime.now(),
    );

    if (!mounted) return;

    await context.read<BookingRoleCubit>().addBooking(booking);

    setState(() {
      _isProcessing = false;
      _isSuccess = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      contentPadding: const EdgeInsets.all(24),
      content: _isSuccess ? _buildSuccessContent() : _buildPaymentContent(),
    );
  }

  Widget _buildSuccessContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5E9),
            borderRadius: BorderRadius.circular(32),
          ),
          child: const Icon(
            Icons.check_circle_outline,
            color: Color(0xFF2E7D32),
            size: 36,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Payment Successful!',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
            color: Color(0xff013958),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Your booking has been confirmed. You can now chat with the provider.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontFamily: 'Poppins',
            color: Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentContent() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Confirm Payment',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
            color: Color(0xff013958),
          ),
        ),
        const SizedBox(height: 20),
        _buildInfoRow('Provider', widget.providerName),
        _buildInfoRow('Service', widget.serviceType),
        _buildInfoRow('Date', _formatDate(widget.date)),
        _buildInfoRow('Time', widget.timeSlot),
        const Divider(height: 24),
        _buildInfoRow(
          'Total',
          '${widget.totalFee} EGP',
          isBold: true,
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: TextButton(
                onPressed: _isProcessing ? null : () => Navigator.pop(context, false),
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF797979),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: _isProcessing ? null : _processPayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFB8500),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                child: _isProcessing
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        'Pay Now',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              color: const Color(0xFF6B7280),
              fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              color: const Color(0xff013958),
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
