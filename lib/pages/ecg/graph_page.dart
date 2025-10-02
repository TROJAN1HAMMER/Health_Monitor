import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../data/ecg_data.dart';

class GraphPage extends StatefulWidget {
  const GraphPage({super.key});

  @override
  State<GraphPage> createState() => _GraphPageState();
}

class _GraphPageState extends State<GraphPage> {
  bool _showCompositeView = false;
  final List<Color> _leadColors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.teal,
  ];

  @override
  void initState() {
    super.initState();
    ECGDataSimulator.start();
  }

  @override
  void dispose() {
    ECGDataSimulator.stop();
    super.dispose();
  }

  Widget _buildLeadCard(String leadName, List<FlSpot> data, Color color) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  leadName,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 100, // Reduced height to prevent overflow
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 18,
                        interval: 1,
                        getTitlesWidget: (value, meta) => Text('${value.toInt()}s', style: const TextStyle(fontSize: 10)),
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        reservedSize: 28,
                        getTitlesWidget: (value, meta) => Text('${value.toInt()}mV', style: const TextStyle(fontSize: 10)),
                      ),
                    ),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: true),
                  minX: 0,
                  maxX: data.last.x,
                  minY: -2,
                  maxY: 2,
                  lineBarsData: [
                    LineChartBarData(
                      isCurved: true,
                      curveSmoothness: 0.1,
                      spots: data,
                      color: color,
                      barWidth: 2,
                      belowBarData: BarAreaData(show: false),
                      dotData: FlDotData(show: false),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompositeView(Map<String, List<FlSpot>> data) {
    final leads = ['I', 'II', 'III', 'aVR', 'aVL', 'aVF'];
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Composite View',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 300,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: true),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 22,
                        getTitlesWidget: (value, meta) {
                          return Text('${value.toInt()}s', style: const TextStyle(fontSize: 10));
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        getTitlesWidget: (value, meta) {
                          return Text('${value.toInt()}mV', style: const TextStyle(fontSize: 10));
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: true),
                  minX: 0,
                  maxX: data['I']!.last.x,
                  minY: -2,
                  maxY: 2,
                  lineBarsData: leads.asMap().entries.map((entry) {
                    final index = entry.key;
                    final lead = entry.value;
                    return LineChartBarData(
                      isCurved: true,
                      curveSmoothness: 0.1,
                      spots: data[lead]!,
                      color: _leadColors[index],
                      barWidth: 1.5,
                      belowBarData: BarAreaData(show: false),
                      dotData: FlDotData(show: false),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: leads.asMap().entries.map((entry) {
                final index = entry.key;
                final lead = entry.value;
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: _leadColors[index],
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(lead, style: const TextStyle(fontSize: 12)),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ECG Monitoring System'),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_showCompositeView ? Icons.grid_view : Icons.merge),
            onPressed: () => setState(() => _showCompositeView = !_showCompositeView),
            tooltip: _showCompositeView ? 'Show Individual Leads' : 'Show Composite View',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: StreamBuilder<Map<String, List<FlSpot>>>(
          stream: ECGDataSimulator.stream,
          builder: (context, snapshot) {
            final data = snapshot.data ?? ECGDataSimulator.initialData;
            final leads = ['I', 'II', 'III', 'aVR', 'aVL', 'aVF'];

            return _showCompositeView
                ? SingleChildScrollView(
              child: Column(
                children: [
                  _buildCompositeView(data),
                  const SizedBox(height: 20),
                  ...leads.map((lead) => Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: _buildLeadCard(lead, data[lead]!, _leadColors[leads.indexOf(lead)]),
                  )),
                ],
              ),
            )
                : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: leads.map((lead) => SizedBox(
                    width: (MediaQuery.of(context).size.width - 48) / 2, // accounting for spacing
                    child: _buildLeadCard(
                      lead,
                      data[lead]!,
                      _leadColors[leads.indexOf(lead)],
                    ),
                  )).toList(),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}