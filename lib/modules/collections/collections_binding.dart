import 'package:get/get.dart';
import 'package:walleria/modules/collections/collections_controller.dart';

class CollectionsBinding extends Bindings {
  @override
  void dependencies() {
    // Add your collections module dependencies here
    Get.put<CollectionsController>(CollectionsController());
  }
}
