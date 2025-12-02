import 'package:get/get.dart';
import 'package:walleria/modules/photoDetails/photoDetails_controller.dart';

class PhotodetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PhotodetailsController>(() => PhotodetailsController());
  }
}
