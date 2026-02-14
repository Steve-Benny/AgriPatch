import 'package:flutter/material.dart';

class RecommendationPage extends StatelessWidget {
  const RecommendationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final recommendations = [
      "Zone A: Low Nitrogen → Apply 40 kg/ha Urea",
      "Zone B: Low Moisture → Increase Irrigation",
      "Zone C: High pH → Add Organic Compost",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Recommendations")),
      body: ListView.builder(
        itemCount: recommendations.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.check_circle),
            title: Text(recommendations[index]),
          );
        },
      ),
    );
  }
}
