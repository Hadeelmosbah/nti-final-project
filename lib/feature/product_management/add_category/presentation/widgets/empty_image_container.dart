import 'package:flutter/material.dart';

import '../../../../../core/theme/style.dart';

class EmptyImageContainer extends StatelessWidget {
  const EmptyImageContainer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 21,
            backgroundColor: theme.colorScheme.secondaryContainer,
            child: Icon(
              Icons.add_photo_alternate_outlined,
              color: theme.colorScheme.onSurfaceVariant,
              size: 25,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Choose a cover picture',
            style: AppTextStyles.style14Medium.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}
