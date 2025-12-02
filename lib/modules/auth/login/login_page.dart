import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/auth/login/login_binding.dart';
import 'package:walleria/modules/auth/login/login_screen.dart';

class LoginPage {
  static final routes = [
    GetPage(
      name: AppRoute.login,
      page: () => LoginScreen(),
      binding: LoginBinding(),
    ),
  ];
}
