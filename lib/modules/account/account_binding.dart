import 'package:get/get.dart';
import 'package:walleria/modules/account/account_controller.dart';

class AccountBinding extends Bindings {
  @override
  void dependencies() {
    // Add your account module dependencies here
    Get.lazyPut<AccountController>(() => AccountController());
  }
}
