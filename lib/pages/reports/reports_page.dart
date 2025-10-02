import 'package:flutter/material.dart';
import './report_detail_page.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  String selectedType = 'All';
  String selectedRange = 'Last 7 Days';

  final List<String> ecgTypes = ['All', 'Lead I', 'Lead II', 'Lead III'];
  final List<String> dateRanges = ['Last 7 Days', 'Last 30 Days', 'All'];

  final List<Map<String, String>> mockReports = [
    {
      'type': 'Lead I',
      'date': '2025-07-14',
      'time': '10:30 AM',
    },
    {
      'type': 'Lead II',
      'date': '2025-07-10',
      'time': '8:15 AM',
    },
    {
      'type': 'Lead III',
      'date': '2025-06-25',
      'time': '2:45 PM',
    },
  ];

  List<Map<String, String>> get filteredReports {
    return mockReports.where((report) {
      final matchesType = selectedType == 'All' || report['type'] == selectedType;
      // Date range filtering would go here (placeholder logic)
      return matchesType;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ECG Reports')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Filters
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DropdownButton<String>(
                  value: selectedType,
                  onChanged: (val) => setState(() => selectedType = val!),
                  items: ecgTypes.map((type) => DropdownMenuItem(value: type, child: Text(type))).toList(),
                ),
                DropdownButton<String>(
                  value: selectedRange,
                  onChanged: (val) => setState(() => selectedRange = val!),
                  items: dateRanges.map((range) => DropdownMenuItem(value: range, child: Text(range))).toList(),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // List of Reports
            Expanded(
              child: ListView.builder(
                itemCount: filteredReports.length,
                itemBuilder: (context, index) {
                  final report = filteredReports[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: const Icon(Icons.favorite, color: Colors.red),
                      title: Text("${report['type']} - ${report['date']}"),
                      subtitle: Text("Recorded at ${report['time']}"),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ECGDetailPage(report: report),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
