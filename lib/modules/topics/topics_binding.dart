import 'package:get/get.dart';
import 'package:walleria/modules/collections/collections_controller.dart';

class TopicsBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<CollectionsController>(CollectionsController());
  }
}
