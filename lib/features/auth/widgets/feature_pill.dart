import 'package:flutter/material.dart';

import '../../../core/config/app_content.dart';
import '../../../core/theme/app_colors.dart';

class FeaturePill extends StatelessWidget {
  const FeaturePill({super.key, required this.item});

  final FeatureItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(item.icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 8),
          Text(
            item.label,
            style: const TextStyle(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
