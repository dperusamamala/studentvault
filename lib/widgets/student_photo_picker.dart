import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:studentvault/core/app_colors.dart';

class StudentPhotoPicker extends StatelessWidget {
  const StudentPhotoPicker({
    required this.imagePath,
    required this.onChanged,
    super.key,
  });

  final String? imagePath;
  final ValueChanged<String?> onChanged;

  Future<void> _pickImage(BuildContext context) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1200,
    );

    if (image != null && context.mounted) {
      onChanged(image.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null && imagePath!.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: AppColors.surfaceSoft,
            backgroundImage: hasImage ? FileImage(File(imagePath!)) : null,
            child: hasImage
                ? null
                : const Icon(
                    Icons.person_add_alt_1,
                    color: AppColors.primary,
                    size: 30,
                  ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Student Photo',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  hasImage ? 'Photo selected' : 'Add profile image',
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          IconButton.filledTonal(
            onPressed: () => _pickImage(context),
            tooltip: 'Choose image',
            icon: const Icon(Icons.photo_library_outlined),
          ),
          if (hasImage)
            IconButton(
              onPressed: () => onChanged(null),
              tooltip: 'Remove image',
              icon: const Icon(Icons.close),
            ),
        ],
      ),
    );
  }
}
