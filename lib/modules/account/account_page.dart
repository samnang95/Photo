import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/account/account_binding.dart';
import 'package:walleria/modules/account/account_screen.dart';

class AccountPage {
  static final routes = [
    GetPage(
      name: AppRoute.account,
      page: () => AccountScreen(),
      binding: AccountBinding(),
    ),
  ];
}
