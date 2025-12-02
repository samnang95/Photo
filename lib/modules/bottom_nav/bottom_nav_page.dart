import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/bottom_nav/bottom_nav_binding.dart';
import 'package:walleria/modules/bottom_nav/bottom_nav_screen.dart';

class BottomNavPage {
  static final routes = [
    GetPage(
      name: AppRoute.bottomNav,
      page: () => BottomNavScreen(),
      binding: BottomNavBinding(),
    ),
  ];
}
