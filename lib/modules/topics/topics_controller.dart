import 'package:get/get.dart';
import 'package:flutter/material.dart';

class TopicsController extends GetxController with GetTickerProviderStateMixin {
  late TabController tabController;
  var tabBarVisible = true.obs; // toggle visibility

  void toggleTabBar() {
    tabBarVisible.value = !tabBarVisible.value;
  }
  // late TabController tabController;

  // // 0 = latest, 1 = oldest, 2 = popular
  var selectedTab = 0.obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: 3, vsync: this);

    // Sync tab change when user taps the tab
    tabController.addListener(() {
      selectedTab.value = tabController.index;
    });
  }

  // Change tab from code (menu button)
  void selectTab(int index) {
    selectedTab.value = index;
    tabController.animateTo(index);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
