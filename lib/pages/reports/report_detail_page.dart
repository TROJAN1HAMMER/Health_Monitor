import 'package:flutter/material.dart';

class ECGDetailPage extends StatelessWidget {
  final Map<String, String> report;

  const ECGDetailPage({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${report['type']} Report'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () {
              // TODO: Implement download functionality
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: Implement share functionality
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Metadata
            Text('Type: ${report['type']}', style: const TextStyle(fontSize: 18)),
            Text('Date: ${report['date']}', style: const TextStyle(fontSize: 18)),
            Text('Time: ${report['time']}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 16),

            // Placeholder for heart rate or extra info
            const Text('Heart Rate: 76 bpm', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
            const SizedBox(height: 24),

            const Text('ECG Graph', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),

            // Placeholder ECG graph box
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: const Center(
                  child: Text(
                    'Graph goes here',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Delete button
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Delete report
                },
                icon: const Icon(Icons.delete),
                label: const Text('Delete Report'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
