import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/auth/register/register_binding.dart';
import 'package:walleria/modules/auth/register/register_screen.dart';

class RegisterPage {
  static final routes = [
    GetPage(
      name: AppRoute.register,
      page: () => RegisterScreen(),
      binding: RegisterBinding(),
    ),
  ];
}
