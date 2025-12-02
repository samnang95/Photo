import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walleria/modules/account/account_screen.dart';
import 'package:walleria/modules/bottom_nav/bottom_nav_controller.dart';
import 'package:walleria/modules/collections/collections_screen.dart';
import 'package:walleria/modules/photos/photos_screen.dart';
import 'package:walleria/modules/topics/topics_screen.dart';

import '../upload/upload_screen.dart';

class BottomNavScreen extends GetView<BottomNavController> {
  BottomNavScreen({super.key});

  final List<Widget> _pages = [
    PhotosScreen(),
    CollectionsScreen(),
    UploadScreen(),
    TopicsScreen(),
    AccountScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => WillPopScope(
        onWillPop: _onWillPop,
        child: Scaffold(
          body: _pages[controller.selectedIndex.value],
          bottomNavigationBar: _buildBottomNavigationBar(),
        ),
      ),
    );
  }

  Future<bool> _onWillPop() async {
    if (controller.selectedIndex.value != 0) {
      controller.onTabSelected(0);
      return false;
    }
    return true;
  }

  BottomNavigationBar _buildBottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: controller.selectedIndex.value,
      onTap: controller.onTabSelected,
      type: BottomNavigationBarType.fixed,
      // selectedItemColor: Theme.of(Get.context!).colorScheme.primary,
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.photo), label: 'Photos'),
        BottomNavigationBarItem(
          icon: Icon(Icons.collections),
          label: 'Collections',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.upload), label: 'Upload'),
        BottomNavigationBarItem(icon: Icon(Icons.topic), label: 'Topics'),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_circle_outlined),
          label: 'Account',
        ),
      ],
    );
  }
}
