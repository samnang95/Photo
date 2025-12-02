import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/topics/topics_binding.dart';
import 'package:walleria/modules/topics/topics_screen.dart';

class TopicsPage {
  static final routes = [
    GetPage(
      name: AppRoute.topics,
      page: () => TopicsScreen(),
      binding: TopicsBinding(),
    ),
  ];
}
