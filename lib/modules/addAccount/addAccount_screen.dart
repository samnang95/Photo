import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
// import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/addAccount/addAccount_controller.dart';

class AddAccountScreen extends GetView<AddAccountController> {
  const AddAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Account'), centerTitle: true),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Nang",
                        style: TextStyle(
                          fontSize: 60, // change size
                          // color: Colors.red, // change color
                          fontWeight: FontWeight.w600, // optional bold
                        ),
                      ),
                      SizedBox(height: 20),
                      _menuItem(
                        title: 'Login',
                        onPressed: () {
                          Get.toNamed(AppRoute.login);
                        },
                      ),
                      const SizedBox(height: 10),
                      _menuItem(
                        title: 'Register',
                        onPressed: () {
                          Get.toNamed(AppRoute.register);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// 🔥 Reusable Menu Item with Icon + Title
  Widget _menuItem({required String title, VoidCallback? onPressed}) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onPressed,
      child: Container(
        height: 75,
        alignment: Alignment.center, // <-- CENTER CONTENT
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
