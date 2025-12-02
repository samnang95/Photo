import 'dart:io';

import 'package:flutter/material.dart';

class PhotoPreviewWidget extends StatelessWidget {
  final File? imageFile;

  const PhotoPreviewWidget({super.key, required this.imageFile});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey.shade100,
      ),
      child: imageFile == null
          ? const Center(
              child: Text(
                "No image selected",
                style: TextStyle(color: Colors.grey),
              ),
            )
          : ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(imageFile!, fit: BoxFit.cover),
            ),
    );
  }
}
