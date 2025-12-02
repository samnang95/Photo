import 'package:get/get.dart';
import 'package:walleria/modules/upload/upload_controller.dart';

class UploadBinding extends Bindings {
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut<UploadController>(() => UploadController());
  }
}
