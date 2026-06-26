import 'package:flutter/material.dart';

class ActionButtons extends StatefulWidget {
  final VoidCallback onBookNow;
  final VoidCallback onChat;
  final bool isProviderAvailable;
  final bool hasActiveBooking;
  final String? userRole;

  const ActionButtons({
    super.key,
    required this.onBookNow,
    required this.onChat,
    required this.isProviderAvailable,
    this.hasActiveBooking = false,
    this.userRole,
  });

  @override
  State<ActionButtons> createState() => _ActionButtonsState();
}

class _ActionButtonsState extends State<ActionButtons> {
  final double _sheetPosition = 0.18;
  final double minChildSize = 0.15;
  final double maxChildSize = 0.4;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: _sheetPosition,
      minChildSize: minChildSize,
      maxChildSize: maxChildSize,
      expand: false,
      snap: true,
      snapSizes: [minChildSize, maxChildSize],
      builder: (BuildContext context, ScrollController scrollController) {
        return Container(
          padding: const EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: 24,
            top: 16,
          ),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .08),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Drag Indicator
                  Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4A4A4A),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),

                  /// Buttons Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget.userRole != 'ENGINEER') ...[
                        /// Book Now Button
                        SizedBox(
                          height: 44,
                          width: 140,
                          child: ElevatedButton(
                            onPressed: widget.isProviderAvailable
                                ? widget.onBookNow
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: widget.isProviderAvailable
                                  ? const Color(0xFFFB8500)
                                  : Colors.grey[400],
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Book Now',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 30),
                      ],

                      /// Chat Button
                      SizedBox(
                        height: 44,
                        width: widget.userRole == 'ENGINEER' ? 200 : 140,
                        child: OutlinedButton(
                          onPressed: widget.onChat,
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(
                              color: (widget.hasActiveBooking ||
                                      widget.userRole == 'ENGINEER')
                                  ? const Color(0xff797979)
                                  : const Color(0xFFBDBDBD),
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (!widget.hasActiveBooking &&
                                  widget.userRole != 'ENGINEER') ...[
                                Icon(
                                  Icons.lock_outline,
                                  size: 16,
                                  color: const Color(0xFFBDBDBD),
                                ),
                                const SizedBox(width: 6),
                              ],
                              Text(
                                'Chat',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: (widget.hasActiveBooking ||
                                          widget.userRole == 'ENGINEER')
                                      ? const Color(0xff797979)
                                      : const Color(0xFFBDBDBD),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
