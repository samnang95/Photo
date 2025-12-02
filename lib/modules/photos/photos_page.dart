import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/photos/photos_binding.dart';
import 'package:walleria/modules/photos/photos_screen.dart';

class PhotosPage {
  static final routes = [
    GetPage(
      name: AppRoute.photos,
      page: () => PhotosScreen(),
      binding: PhotosBinding(),
    ),
  ];
}
