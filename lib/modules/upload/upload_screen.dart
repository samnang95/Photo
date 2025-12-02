import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walleria/modules/upload/upload_controller.dart';

class UploadScreen extends GetView<UploadController> {
  const UploadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload Photo"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 18),

            // UploadScreen(),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
