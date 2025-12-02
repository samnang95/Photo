import 'package:get/get.dart';
import 'package:walleria/modules/splash/splash_controller.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    // Create the controller immediately so `onInit` runs without needing a lookup.
    Get.put<SplashController>(SplashController());
  }
}
