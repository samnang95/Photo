import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:walleria/app/controllers/ratio_controller.dart';
import 'package:walleria/app/controllers/theme_controller.dart';
import 'package:walleria/app/routes/app_page.dart';
import 'package:walleria/app/routes/app_route.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();

  Get.put(ThemeController(), permanent: true);
  Get.put(RatioController());

  runApp(Walleria());
}

class Walleria extends StatelessWidget {
  const Walleria({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Inventory App',
          theme: Get.find<ThemeController>().theme,
          initialRoute: AppRoute.splash,
          getPages: AppPage.pages,
        );
      },
    );
  }
}
