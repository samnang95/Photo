import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/photos/photos_controller.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class PhotosScreen extends GetView<PhotosController> {
  PhotosScreen({super.key});

  final List<String> latestPhotos = [
    "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d",
    "https://images.unsplash.com/photo-1488426862026-3ee34a7d66df",
    "https://images.unsplash.com/photo-1500648767791-00dcc994a43e",
    "https://images.unsplash.com/photo-1477332552946-cfb384aeaf1c",
    "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
    "https://images.unsplash.com/photo-1438761681033-6461ffad8d80",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Photos Screen'),
        centerTitle: true,

        // 🔥 Cycle between 3 tabs
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            int next = (controller.selectedTab.value + 1) % 3;
            controller.selectTab(next);
          },
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Get.toNamed(AppRoute.search);
            },
          ),
        ],

        // 🔥 Animated tab bar with highlight only (no removing tabs)
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Obx(
            () => AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: TabBar(
                key: ValueKey(controller.selectedTab.value),
                controller: controller.tabController,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,
                tabs: [
                  Tab(
                    child: Text(
                      "latest",
                      style: TextStyle(
                        fontWeight: controller.selectedTab.value == 0
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                  Tab(
                    child: Text(
                      "oldest",
                      style: TextStyle(
                        fontWeight: controller.selectedTab.value == 1
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                  Tab(
                    child: Text(
                      "popular",
                      style: TextStyle(
                        fontWeight: controller.selectedTab.value == 2
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

      // 🔥 Must always have EXACTLY 3 children
      body: TabBarView(
        controller: controller.tabController,
        children: [
          MasonryGridView.count(
            padding: const EdgeInsets.all(12),
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            itemCount: latestPhotos.length,
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(latestPhotos[index], fit: BoxFit.cover),
              );
            },
          ),

          /// 2️⃣ TAB 2
          const Center(child: Text("Favorites Coming Soon")),

          /// 3️⃣ TAB 3
          const Center(child: Text("Profile Coming Soon")),
        ],
      ),
    );
  }
}
