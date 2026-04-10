import 'package:flutter/material.dart';

import '../../../data/model/request_model.dart';

class RequestDetailScreen extends StatelessWidget {
  final RequestModel request;

  const RequestDetailScreen({super.key, required this.request});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Request Report')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              request.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(request.jobTitle, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            Text(
              'Status: ${request.status}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text('Date: ${request.date}'),
            Text('Time: ${request.time}'),
            const SizedBox(height: 12),
            Text('Location: ${request.location}'),
            const SizedBox(height: 24),
            const Text(
              'Report preview',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.blueGrey.shade50,
                ),
                child: const Center(
                  child: Text('Report content will appear here'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
