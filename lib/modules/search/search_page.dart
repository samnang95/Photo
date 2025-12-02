import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/search/search_binding.dart';
import 'package:walleria/modules/search/search_screen.dart';

class SearchPage {
  static final routes = [
    GetPage(
      name: AppRoute.search,
      page: () => SearchScreen(),
      binding: SearchBinding(),
    ),
  ];
}
