import 'package:flutter/material.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../../../core/theme/style.dart';

class CustomHeaderSection extends StatelessWidget {
  const CustomHeaderSection({
    super.key,

    required this.title,
    required this.subtitle,
  });
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppThemeColors.of(context);
    final topPadding = MediaQuery.paddingOf(context).top;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, topPadding + 12, 16, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: IconButton.filled(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back, size: 22),
              style: IconButton.styleFrom(
                backgroundColor: theme.colorScheme.surface,
                foregroundColor: theme.colorScheme.onSurface,
                shape: const CircleBorder(),
                padding: EdgeInsets.zero,
              ),
            ),
          ),

          const SizedBox(height: 20),

          Text(
            title,
            style: AppTextStyles.style32SemiBold.copyWith(
              color: colors.onBanner,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            subtitle,
            style: AppTextStyles.style14Regular.copyWith(
              color: colors.onImageSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
