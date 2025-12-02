import 'package:get/get.dart';
import 'package:walleria/modules/account/account_controller.dart';
import 'package:walleria/modules/bottom_nav/bottom_nav_controller.dart';
import 'package:walleria/modules/collections/collections_controller.dart';
import 'package:walleria/modules/photos/photos_controller.dart';
import 'package:walleria/modules/topics/topics_controller.dart';
import 'package:walleria/modules/upload/upload_screen.dart';

class BottomNavBinding extends Bindings {
  @override
  void dependencies() {
    // Add your bottom navigation dependencies here
    Get.lazyPut<BottomNavController>(() => BottomNavController());
    Get.lazyPut<AccountController>(() => AccountController());
    Get.lazyPut<CollectionsController>(() => CollectionsController());
    Get.lazyPut<TopicsController>(() => TopicsController());
    Get.lazyPut<PhotosController>(() => PhotosController());
    Get.lazyPut<UploadScreen>(() => UploadScreen());
  }
}
