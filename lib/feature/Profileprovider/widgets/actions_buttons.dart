import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onBookNow;
  final VoidCallback onChat;
  final bool isProviderAvailable;

  const ActionButtons({
    super.key,
    required this.onBookNow,
    required this.onChat,
    required this.isProviderAvailable,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .08),
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // Book Now Button
            Expanded(
              child: ElevatedButton(
                onPressed: isProviderAvailable ? onBookNow : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isProviderAvailable
                      ? Color(0xFFFB8500)
                      : Colors.grey[400],
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  disabledBackgroundColor: Colors.grey[400],
                  disabledForegroundColor: Colors.white,
                ),
                child: Text(
                  'Book Now',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Chat Button
            Expanded(
              child: OutlinedButton(
                onPressed: onChat,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: Color(0xff797979),
                    width: 1.5,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Chat',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff797979)
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}