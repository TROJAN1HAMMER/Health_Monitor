import 'package:flutter/material.dart';
import '../../routing/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_HomeFeature> features = [
      _HomeFeature("Profile", Icons.person, AppRoutes.profile),
      _HomeFeature("ECG Graphs", Icons.monitor_heart, AppRoutes.ecgGraph),
      _HomeFeature("Live Monitoring", Icons.play_circle_fill, AppRoutes.live),
      _HomeFeature("Reports", Icons.receipt_long, AppRoutes.reports),
      _HomeFeature("Settings", Icons.settings, AppRoutes.settings),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("HealthMonitor"),
        centerTitle: true,
        automaticallyImplyLeading: false, // Remove back button
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              Navigator.of(context).pushReplacementNamed(AppRoutes.login);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            const SizedBox(height: 16),
            const Center(
              child: Icon(Icons.health_and_safety, size: 60, color: Colors.teal),
            ),
            const SizedBox(height: 8),
            const Text(
              "Welcome to HealthMonitor",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              children: features.map((feature) {
                return GestureDetector(
                  onTap: () => Navigator.pushNamed(context, feature.route),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(feature.icon, size: 40, color: Colors.teal),
                        const SizedBox(height: 10),
                        Text(
                          feature.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeFeature {
  final String title;
  final IconData icon;
  final String route;

  _HomeFeature(this.title, this.icon, this.route);
}
