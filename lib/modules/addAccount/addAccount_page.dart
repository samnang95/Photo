import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/addAccount/addAccount_binding.dart';
import 'package:walleria/modules/addAccount/addAccount_screen.dart';

class AddAccountPage {
  static final routes = [
    GetPage(
      name: AppRoute.addAccount,
      page: () => AddAccountScreen(),
      binding: AddAccountBinding(),
    ),
  ];
}
