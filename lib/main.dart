import 'package:agripatch/pages/SplashPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AgriPatchApp());
}

class AgriPatchApp extends StatelessWidget {
  const AgriPatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AgriPatch',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const SplashPage(),
    );
  }
}
