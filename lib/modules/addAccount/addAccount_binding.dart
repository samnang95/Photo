import 'package:get/get.dart';
import 'package:walleria/modules/addAccount/addAccount_controller.dart';

class AddAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddAccountController>(() => AddAccountController());
  }
}
