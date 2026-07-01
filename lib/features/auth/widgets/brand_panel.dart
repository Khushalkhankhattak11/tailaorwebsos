import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../view_models/auth_view_model.dart';
import 'brand_logo.dart';
import 'feature_pill.dart';

class BrandPanel extends StatelessWidget {
  const BrandPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final content = context.watch<AuthViewModel>().content;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 580),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BrandLogo(brand: content.brand, size: 52),
          const SizedBox(height: 36),
          Text(
            content.brand.headline,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              color: AppColors.onSurface,
              height: 1.08,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            content.brand.description,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.onSurfaceVariant,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 36),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: content.featureItems
                .map((item) => FeaturePill(item: item))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class CompactBrandHeader extends StatelessWidget {
  const CompactBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final content = context.watch<AuthViewModel>().content;

    return Column(
      children: [
        BrandLogo(brand: content.brand, size: 46),
        const SizedBox(height: 16),
        Text(
          content.brand.caption,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppColors.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
