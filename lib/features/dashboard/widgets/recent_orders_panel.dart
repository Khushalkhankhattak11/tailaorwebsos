import 'package:flutter/material.dart';

import '../../../core/config/app_content.dart';
import '../../../core/theme/app_colors.dart';

class RecentOrdersPanel extends StatelessWidget {
  const RecentOrdersPanel({
    super.key,
    required this.orders,
    required this.language,
    this.onViewAll,
  });

  final List<RecentOrder> orders;
  final AppLanguage language;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Text(
                  _recentText(language, 'recentOrders'),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: onViewAll,
                  child: Text(_recentText(language, 'viewAll')),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.outlineVariant),
          if (orders.isEmpty)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                _recentText(language, 'noRecentOrders'),
                style: const TextStyle(color: AppColors.onSurfaceVariant),
              ),
            )
          else
            ...orders.map(
              (order) => _OrderRow(order: order, language: language),
            ),
        ],
      ),
    );
  }
}

class _OrderRow extends StatelessWidget {
  const _OrderRow({required this.order, required this.language});

  final RecentOrder order;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.surfaceContainerHigh,
            child: Text(
              order.customer.characters.first,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.customer,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  order.details,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          _StatusChip(status: order.status, language: language),
          const SizedBox(width: 12),
          SizedBox(
            width: 92,
            child: Text(
              order.amount,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: AppColors.onSurface,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status, required this.language});

  final String status;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        _recentStatus(status, language),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

String _recentText(AppLanguage language, String key) {
  if (language != AppLanguage.english) {
    return switch (key) {
      'recentOrders' => 'Recent Orders',
      'viewAll' => 'View all',
      'noRecentOrders' => 'No recent orders yet.',
      _ => key,
    };
  }
  return switch (key) {
    'recentOrders' => 'حالیہ آرڈرز',
    'viewAll' => 'سب دیکھیں',
    'noRecentOrders' => 'ابھی کوئی حالیہ آرڈر نہیں۔',
    _ => key,
  };
}

String _recentStatus(String status, AppLanguage language) {
  if (language != AppLanguage.english) return status;
  return switch (status.toLowerCase()) {
    'active' => 'فعال',
    'pending' => 'زیر التوا',
    'cutting' => 'کٹنگ',
    'stitching' || 'in stitching' => 'سلائی',
    'finishing' => 'فنشنگ',
    'ready' => 'تیار',
    'urgent' => 'ارجنٹ',
    'normal' => 'نارمل',
    'paid' => 'ادا شدہ',
    'partial' => 'جزوی',
    'unpaid' => 'غیر ادا شدہ',
    _ => status,
  };
}
