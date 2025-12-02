import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:walleria/app/routes/app_route.dart';
import 'package:walleria/modules/topics/topics_controller.dart';

class TopicsScreen extends GetView<TopicsController> {
  const TopicsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Topics Screen'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => controller.toggleTabBar(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Get.toNamed(AppRoute.search),
          ),
        ],

        /// Show / Hide TabBar using GetX
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Obx(() {
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: controller.tabBarVisible.value
                  ? TabBar(
                      key: const ValueKey("visible"),
                      controller: controller.tabController,
                      labelColor: Colors.white,
                      tabs: const [
                        Tab(text: "Latest"),
                        Tab(text: "Oldest"),
                        Tab(text: "Popular"),
                      ],
                    )
                  : const SizedBox(key: ValueKey("hidden"), height: 0),
            );
          }),
        ),
      ),

      /// Body must be TabBarView
      body: TabBarView(
        controller: controller.tabController,
        children: [
          /// 1️⃣ Latest Tab
          ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: 20,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: _buildCollectionItem(index),
              );
            },
          ),

          /// 2️⃣ Oldest Tab
          ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: 15,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: _buildCollectionItem(index),
              );
            },
          ),

          /// 3️⃣ Popular Tab
          ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: 10,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: _buildCollectionItem(index),
              );
            },
          ),
        ],
      ),
    );
  }

  /// Collection item widget
  Widget _buildCollectionItem(int index) {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade400,
        image: const DecorationImage(
          image: NetworkImage(
            'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
          ),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
