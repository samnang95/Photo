import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walleria/modules/splash/splash_controller.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: ClipOval(
              child: Image.asset(
                "assets/images/logo.jpg",
                width: 150,
                height: 150,
                fit: BoxFit.cover, // ensures the image covers the circle
              ),
            ),
          ),
          const SizedBox(height: 20), // optional spacing
          Text(
            "walleria",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey[800],
            ),
          ),
        ],
      ),
    );
  }
}
