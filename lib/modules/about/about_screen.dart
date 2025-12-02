import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F3F8),
      appBar: AppBar(
        backgroundColor: const Color(0xffF5F3F8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          "About",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 22,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            Text(
              "Walleria",
              style: TextStyle(
                fontFamily: "Pacifico",
                fontSize: 52,
                color: Colors.indigo.shade700,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "powered by Unsplash",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),

            const SizedBox(height: 4),

            const Text(
              "Version 1.0",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Andrii Andrushchenko\nCopyright © 2025",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),

            const SizedBox(height: 35),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                socialButton(
                  icon: Ionicons.logo_github,
                  url: "https://github.com/samnang95",
                ),
                const SizedBox(width: 22),
                socialButton(
                  icon: Ionicons.mail_outline,
                  url: "samnangsamnang048@gmail.com",
                ),
                const SizedBox(width: 22),
                socialButton(
                  icon: Ionicons.logo_instagram,
                  url: "https://www.instagram.com/samnang_rinn/?hl=en",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget socialButton({required IconData icon, required String url}) {
  return GestureDetector(
    onTap: () async {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    },
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.indigo.shade600,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 24, color: Colors.white),
    ),
  );
}
