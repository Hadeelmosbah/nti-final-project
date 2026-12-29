import 'dart:io';
import 'package:flutter/material.dart';
import 'empty_image_container.dart';

Widget buildImageContent({
  File? selectedImage,
  required VoidCallback onPressed,
}) {
  if (selectedImage == null) {
    return const EmptyImageContainer();
  }

  return Stack(
    fit: StackFit.expand,
    children: [
      Image.file(selectedImage, fit: BoxFit.cover),
      Positioned(
        top: 8,
        right: 8,
        child: IconButton.filled(
          onPressed: onPressed,
          icon: const Icon(Icons.edit_outlined),
          tooltip: 'Change image',
        ),
      ),
    ],
  );
}
