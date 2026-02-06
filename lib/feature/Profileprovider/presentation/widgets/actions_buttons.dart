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
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24, top: 56),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Book Now Button
            SizedBox(
              height: 52,
              width: 156,
              child: ElevatedButton(
                onPressed: isProviderAvailable ? onBookNow : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isProviderAvailable
                      ? Color(0xFFFB8500)
                      : Colors.grey[400],
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  disabledBackgroundColor: Colors.grey[400],
                  disabledForegroundColor: Colors.white,
                ),
                child: Center(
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
            ),

            SizedBox(width: 30,),
            // Chat Button
            SizedBox(
              height: 52,
              width: 156,
              child: OutlinedButton(
                onPressed: onChat,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Color(0xff797979), width: 1.5),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Chat',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff797979),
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
