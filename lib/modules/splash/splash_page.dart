import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/splash/splash_binding.dart';
import 'package:walleria/modules/splash/splash_screen.dart';

class SplashPage {
  static final routes = [
    // Define your splash page routes here
    GetPage(
      name: AppRoute.splash,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),
  ];
}
