import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/photoDetails/photoDetails_binding.dart';
import 'package:walleria/modules/photoDetails/photoDetails_screen.dart';

class PhotodetailsPage {
  static final routes = [
    GetPage(
      name: AppRoute.photoDetails,
      page: () => PhotodetailsScreen(),
      binding: PhotodetailsBinding(),
    ),
  ];
}
