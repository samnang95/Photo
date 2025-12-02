import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/about/about_binding.dart';
import 'package:walleria/modules/about/about_screen.dart';

class AboutPage {
  static final routes = [
    GetPage(
      name: AppRoute.about,
      page: () => AboutScreen(),
      binding: AboutBinding(),
    ),
  ];
}
