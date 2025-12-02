import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/collections/collections_binding.dart';
import 'package:walleria/modules/collections/collections_screen.dart';

class CollectionsPage {
  static final routes = [
    GetPage(
      name: AppRoute.collections,
      page: () => CollectionsScreen(),
      binding: CollectionsBinding(),
    ),
  ];
}
