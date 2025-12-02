import 'package:get/get.dart';
import 'package:walleria/modules/upload/upload_binding.dart';
import 'package:walleria/modules/upload/upload_screen.dart';

import '../../app/routes/app_route.dart';

class UploadPage {
  static final routes = [
    GetPage(
      name: AppRoute.upload,
      page: () => const UploadScreen(),
      binding: UploadBinding(),
    ),
  ];
}
