import 'package:agripatch/pages/HeatmapPage.dart';
import 'package:agripatch/pages/RecommendationPage.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("AGRIPATCH",
      style: TextStyle(fontSize: 40,
      fontFamily: "Poppins",
      fontWeight: FontWeight.bold,
      color: Colors.green
      ),),
      centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _menuButton(
              context,
              icon: Icons.map,
              title: "Heatmap",
              page: const HeatmapPage(),
            ),
            const SizedBox(height: 30),
            _menuButton(
              context,
              icon: Icons.lightbulb,
              title: "Recommendations",
              page: const RecommendationPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuButton(BuildContext context,
      {required IconData icon,
      required String title,
      required Widget page}) {
    return SizedBox(
      width: double.infinity,
      height: 80,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => page),
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28),
            const SizedBox(width: 15),
            Text(title, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
