import 'package:agripatch/pages/HomePage.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
     Navigator.pushReplacement(
       context,
       MaterialPageRoute(builder: (_) => const HomePage()),
     );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            "assets/images/splash_page_background.png",
            fit: BoxFit.cover,
          ),
        //  Container(color: Colors.black.withOpacity(0.4)),
         // const Center(
         //   child: 
            Padding(
              padding: const EdgeInsets.all(100.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                 //Icon(Icons.agriculture, size: 80, color: Colors.white),
                 // SizedBox(height: 20),
                  Text(
                    "AGRIPATCH",
                    style: TextStyle(
                      fontSize: 38,
                      fontFamily: "Pacifico",
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "Soil Intelligence System",
                    style: TextStyle(color: Colors.black),
                  ),
                ],
              ),
            ),
        ],
          ),
      );
   // );
  }
}
