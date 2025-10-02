import 'package:flutter/material.dart';

class SubscriptionPage extends StatelessWidget {
  const SubscriptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> plans = [
      {
        "title": "Free Plan",
        "price": "₹0 / mo",
        "features": [
          "Limited ECG reports",
          "Basic analytics",
          "Access to heart risk calculator"
        ],
        "highlight": false,
      },
      {
        "title": "Premium Plan",
        "price": "₹199 / mo",
        "features": [
          "Unlimited ECG storage",
          "Advanced heart & HRV analysis",
          "Priority hospital locator",
          "Personalized reports"
        ],
        "highlight": true,
      },
      {
        "title": "Annual Plan",
        "price": "₹1499 / year",
        "features": [
          "All Premium features",
          "2 months free",
          "Priority support"
        ],
        "highlight": true,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Subscription Plans"),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: plans.length,
        itemBuilder: (context, index) {
          final plan = plans[index];
          return Card(
            elevation: plan['highlight'] ? 6 : 2,
            color: plan['highlight'] ? Colors.red.shade50 : null,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.symmetric(vertical: 12),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(plan['title'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(plan['price'], style: TextStyle(fontSize: 18, color: Colors.red.shade400)),
                  const Divider(height: 24),
                  ...List.generate(plan['features'].length, (f) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          const Icon(Icons.check, color: Colors.green, size: 20),
                          const SizedBox(width: 8),
                          Expanded(child: Text(plan['features'][f]))
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 44),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      // TODO: Implement payment logic or plan activation
                    },
                    child: const Text("Choose Plan"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
