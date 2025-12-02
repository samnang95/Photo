import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walleria/modules/auth/register/register_controller.dart';

class RegisterScreen extends GetView<RegisterController> {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register Screen')),
      body: Stack(
        children: [
          // Image.asset(
          //   "assets/images/s1.jpg",
          //   height: double.infinity,
          //   fit: BoxFit.cover,
          // ),
          SizedBox(height: 300, child: Center(child: Text("Nang"))),
          ListTile(
            tileColor: Colors.blue,
            title: Text("nang2"),
            trailing: Text("Nang3"),
            leading: Icon(Icons.power_off_outlined),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
