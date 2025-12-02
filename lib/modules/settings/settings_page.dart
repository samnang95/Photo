import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/settings/settings_binding.dart';
import 'package:walleria/modules/settings/settings_screen.dart';

class SettingsPage {
  static final routes = [
    GetPage(
      name: AppRoute.settings,
      page: () => SettingsScreen(),
      binding: SettingsBinding(),
    ),
  ];
}
