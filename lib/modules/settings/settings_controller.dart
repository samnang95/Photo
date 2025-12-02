import 'package:get/get.dart';
import 'package:walleria/app/controllers/theme_controller.dart';

class SettingsController extends GetxController {
  final ThemeController _themeController = Get.find<ThemeController>();

  @override
  void onInit() {
    super.onInit();
    // Listen to theme changes and update our observable
    ever(_themeController.isDarkMode, (_) {
      update();
    });
  }

  // Getter for current theme name - reactive through update()
  String get theme => _themeController.isDarkMode.value ? "Dark" : "Light";

  // Function to update theme
  void setTheme(String newTheme) {
    if (newTheme == "Light") {
      _themeController.setTheme(false);
    } else if (newTheme == "Dark") {
      _themeController.setTheme(true);
    } else if (newTheme == "System Default") {
      // For now, System Default defaults to Light mode
      // You can implement system theme detection later if needed
      _themeController.setTheme(false);
    }
  }

  // Example for other settings
  RxString photoLoadQuality = "Medium".obs;
  void setPhotoLoadQuality(String quality) {
    photoLoadQuality.value = quality;
    print("Photo Load Quality changed to: $quality");
  }

  RxString photoDownloadQuality = "Medium".obs;
  void setPhotoDownloadQuality(String quality) {
    photoDownloadQuality.value = quality;
    print("Photo Download Quality changed to: $quality");
  }
}
