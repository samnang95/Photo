import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/auth/login/login_controller.dart';

class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // After successful login
                Get.offAllNamed(AppRoute.bottomNav);
              },
              child: const Text("Login"),
            ),

            SizedBox(height: 30.0),

            ElevatedButton(
              onPressed: () {
                // Get.toNamed(AppRoute.register);
              },
              child: const Text('register'),
            ),
          ],
        ),
      ),
    );
  }
}
