import 'package:build_guard/feature/provider/request/presentation/widget/Request2Card.dart';
import 'package:flutter/material.dart';

class MyRequestsScreen extends StatelessWidget {
  const MyRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),
      body: Column(
        children: [
          // Custom Header / AppBar
          Container(
            padding: const EdgeInsets.only(
              top: 60,
              bottom: 20,
              left: 20,
              right: 20,
            ),
            decoration: const BoxDecoration(
              color: Color(0xFF0D3B66), // اللون الكحلي اللي في الصورة
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "My Requests",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.orange,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    "3",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // List of Requests
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                RequestCard2(
                  name: "Ahmed Ali",
                  serviceType: "Repair Assessment",
                  time: "10:00 AM",
                  date: "29/01/2026",
                  address: "25 El-Galaa st, Mansoura.",
                  onAccept: () {},
                  onDecline: () {},
                ),
                RequestCard2(
                  name: "Saleh Ahmed",
                  serviceType: "Repair Assessment",
                  time: "09:00 AM",
                  date: "30/01/2026",
                  address: "25 El-Galaa st, Mansoura.",
                  onAccept: () {},
                  onDecline: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
