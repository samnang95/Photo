import 'dart:io';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class UploadController extends GetxController {
  var pickedImage = Rx<File?>(null);

  Future<void> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: source);

    if (file != null) {
      pickedImage.value = File(file.path);
    }
  }

  void saveImage() {
    if (pickedImage.value == null) {
      Get.snackbar("No Image", "Please select a photo first");
      return;
    }

    // Return image path back to previous screen
    Get.back(result: pickedImage.value!.path);
  }
}
