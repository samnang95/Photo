import 'package:get/get.dart';
import 'package:walleria/app/widgets/title_text_widget.dart';
import 'package:walleria/modules/settings/settings_controller.dart';
import 'package:walleria/app/controllers/theme_controller.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          TitleTextWidget(text: "Appearence"),
          Obx(() {
            final themeController = Get.find<ThemeController>();
            final currentTheme = themeController.isDarkMode.value
                ? "Dark"
                : "Light";
            return _menuItem(
              title: "Theme",
              subtitle: currentTheme,
              onPressed: () {
                _showOptionDialog(
                  context,
                  "Theme Settings",
                  ["Light", "Dark", "System Default"],
                  (selectedOption) {
                    controller.setTheme(selectedOption); // call controller
                  },
                );
              },
            );
          }),
          SizedBox(height: 20),
          TitleTextWidget(text: "Laod Settings"),
          Obx(() {
            final themeController = Get.find<ThemeController>();
            final currentTheme = themeController.isDarkMode.value
                ? "Row"
                : "Hight";
            return _menuItem(
              title: "Photo Laod quality",
              subtitle: currentTheme,
              onPressed: () {
                _showOptionDialog(
                  context,
                  "Photo laod quality",
                  ["Row", "Hight", "Medium", "Low", "Thumbnail"],
                  (selectedOption) {
                    controller.setTheme(selectedOption); // call controller
                  },
                );
              },
            );
          }),
          SizedBox(height: 5),
          Obx(() {
            final themeController = Get.find<ThemeController>();
            final currentTheme = themeController.isDarkMode.value
                ? "Row"
                : "Hight";
            return _menuItem(
              title: "Photo download quality",
              subtitle: currentTheme,
              onPressed: () {
                _showOptionDialog(
                  context,
                  "Photo laod quality",
                  ["Row", "Hight", "Medium", "Low", "Thumbnail"],
                  (selectedOption) {
                    controller.setTheme(selectedOption); // call controller
                  },
                );
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _menuItem({
    required String title,
    String? subtitle,
    VoidCallback? onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: subtitle != null ? 90 : 75,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: subtitle != null
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }

  // Popup dialog with selectable options
  void _showOptionDialog(
    BuildContext context,
    String title,
    List<String> options,
    Function(String) onSelected,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: options.map((option) {
              return ListTile(
                title: Text(option),
                onTap: () {
                  onSelected(option); // call controller function
                  Navigator.of(context).pop(); // close dialog
                },
              );
            }).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel"),
            ),
          ],
        );
      },
    );
  }
}
