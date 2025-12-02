import 'package:get/get.dart';
import 'package:walleria/modules/photos/photos_controller.dart';

class PhotosBinding extends Bindings {
  @override
  void dependencies() {
    // Add your photo module dependencies here
    Get.lazyPut<PhotosController>(() => PhotosController());
  }
}
