import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/account/account_controller.dart';

class AccountScreen extends GetView<AccountController> {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account and Settings'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 1️⃣ Profile header
            _bigContainer(),

            const SizedBox(height: 20),

            /// 2️⃣ Sections with icons + titles
            _menuItem(
              icon: Icons.add_box,
              title: 'Add an account',
              onPressed: () {
                Get.toNamed(AppRoute.addAccount);
              },
            ),

            const SizedBox(height: 10),

            _menuItem(
              icon: Icons.settings_outlined,
              title: 'Settings',
              onPressed: () {
                Get.toNamed(AppRoute.settings);
              },
            ),

            const SizedBox(height: 10),

            _menuItem(
              icon: Icons.info_outline,
              title: 'About',
              onPressed: () {
                Get.toNamed(AppRoute.about);
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Big header
  Widget _bigContainer() {
    return Container(
      width: double.infinity,
      height: 150,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 42, 45, 54),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(12.0),
      child: const Center(
        child: Text(
          'Walleria',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  /// 🔥 Reusable Menu Item with Icon + Title
  Widget _menuItem({
    required IconData icon,
    required String title,
    VoidCallback? onPressed,
  }) {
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
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(width: 12),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }
}
