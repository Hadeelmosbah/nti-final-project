import 'dart:io';
import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../core/theme/app_theme.dart';
import 'build_image_content.dart';

class AddedImageSection extends StatefulWidget {
  const AddedImageSection({super.key});

  @override
  State<AddedImageSection> createState() => _AddedImageSectionState();
}

class _AddedImageSectionState extends State<AddedImageSection> {
  final ImagePicker _imagePicker = ImagePicker();

  File? _selectedImage;
  bool _isPickingImage = false;

  Future<void> _pickImage() async {
    if (_isPickingImage) return;

    setState(() => _isPickingImage = true);

    try {
      final pickedImage = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (pickedImage == null || !mounted) return;

      setState(() {
        _selectedImage = File(pickedImage.path);
      });
    } catch (error, stackTrace) {
      debugPrint('Image picker error: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      if (mounted) {
        setState(() => _isPickingImage = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppThemeColors.of(context);

    final isSmallScreen = MediaQuery.sizeOf(context).width < 360;
    final radius = isSmallScreen ? 16.0 : 20.0;

    return AspectRatio(
      aspectRatio: isSmallScreen ? 2.2 : 1.8,
      child: Material(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(radius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: _isPickingImage ? null : _pickImage,
          child: Container(
            decoration: BoxDecoration(
              border: DashedBorder(
                color: colors.line,
                width: 1.5,
                dashLength: 7,
                dashGap: 4,
              ),
              borderRadius: BorderRadius.circular(radius),
            ),
            child: buildImageContent(
              selectedImage: _selectedImage,
              onPressed: _pickImage,
            ),
          ),
        ),
      ),
    );
  }
}
