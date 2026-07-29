import 'package:flutter/material.dart';

import '../../../core/config/app_content.dart';
import '../../../core/theme/app_colors.dart';
import 'stat_card.dart';

class CustomerContentView extends StatelessWidget {
  const CustomerContentView({
    super.key,
    required this.content,
    required this.language,
    required this.onCustomerDeleted,
  });

  final CustomerContent content;
  final AppLanguage language;
  final Future<void> Function(CustomerRecord customer) onCustomerDeleted;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _CustomerHeader(content: content),
        const SizedBox(height: 24),
        _CustomerStats(stats: content.stats),
        const SizedBox(height: 24),
        _CustomerList(
          customers: content.customers,
          language: language,
          onCustomerDeleted: onCustomerDeleted,
        ),
      ],
    );
  }
}

class _CustomerHeader extends StatelessWidget {
  const _CustomerHeader({required this.content});

  final CustomerContent content;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.group_outlined,
                    size: 16,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    content.eyebrow.toUpperCase(),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                content.title,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                content.subtitle,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.person_add_alt_outlined),
          label: Text(content.primaryAction),
          style: FilledButton.styleFrom(minimumSize: const Size(156, 48)),
        ),
      ],
    );
  }
}

class _CustomerStats extends StatelessWidget {
  const _CustomerStats({required this.stats});

  final List<DashboardStat> stats;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900
            ? 3
            : constraints.maxWidth >= 620
            ? 2
            : 1;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stats.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            mainAxisExtent: 158,
          ),
          itemBuilder: (context, index) => StatCard(stat: stats[index]),
        );
      },
    );
  }
}

class _CustomerList extends StatelessWidget {
  const _CustomerList({
    required this.customers,
    required this.language,
    required this.onCustomerDeleted,
  });

  final List<CustomerRecord> customers;
  final AppLanguage language;
  final Future<void> Function(CustomerRecord customer) onCustomerDeleted;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Text(
                  _customerText(language, 'customerDirectory'),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Filter',
                  onPressed: () {},
                  icon: const Icon(Icons.filter_list),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.outlineVariant),
          if (customers.isEmpty)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                _customerText(language, 'noCustomers'),
                style: const TextStyle(color: AppColors.onSurfaceVariant),
              ),
            )
          else
            ...customers.map(
              (customer) => _CustomerRow(
                customer: customer,
                language: language,
                onDeleted: onCustomerDeleted,
              ),
            ),
        ],
      ),
    );
  }
}

class _CustomerRow extends StatelessWidget {
  const _CustomerRow({
    required this.customer,
    required this.language,
    required this.onDeleted,
  });

  final CustomerRecord customer;
  final AppLanguage language;
  final Future<void> Function(CustomerRecord customer) onDeleted;

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(_customerText(language, 'deleteTitle')),
          content: Text(
            language == AppLanguage.english
                ? 'یہ ${customer.name} اور اس کے تمام آرڈرز، رسیدیں اور پیمائشیں حذف کر دے گا۔'
                : 'This will delete ${customer.name} and all related orders, invoices, and measurements.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(_customerText(language, 'no')),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: FilledButton.styleFrom(backgroundColor: AppColors.error),
              child: Text(_customerText(language, 'yes')),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !context.mounted) return;
    await onDeleted(customer);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primary,
            child: Text(
              customer.name.trim().isEmpty
                  ? '?'
                  : customer.name.characters.first,
              style: const TextStyle(
                color: Colors.white,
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
                  customer.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '${customer.customerId} • ${customer.phone}',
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
          Expanded(
            child: Text(
              _localizedCustomerValue(language, customer.lastOrder),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: 12),
          _SmallChip(
            label: _localizedCustomerValue(language, customer.totalOrders),
          ),
          const SizedBox(width: 8),
          _SmallChip(
            label: _localizedCustomerValue(language, customer.status),
            highlighted: true,
          ),
          const SizedBox(width: 8),
          IconButton(
            tooltip: 'Delete customer',
            onPressed: () => _confirmDelete(context),
            icon: const Icon(Icons.delete_outline),
            color: AppColors.error,
          ),
        ],
      ),
    );
  }
}

class _SmallChip extends StatelessWidget {
  const _SmallChip({required this.label, this.highlighted = false});

  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: highlighted
            ? AppColors.surfaceContainerHigh
            : AppColors.surfaceLow,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: highlighted ? AppColors.primary : AppColors.onSurfaceVariant,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

String _customerText(AppLanguage language, String key) {
  if (language != AppLanguage.english) {
    return switch (key) {
      'customerDirectory' => 'Customer Directory',
      'noCustomers' => 'No customers have been added yet.',
      'deleteTitle' => 'Are you sure to delete?',
      'no' => 'No',
      'yes' => 'Yes',
      _ => key,
    };
  }
  return switch (key) {
    'customerDirectory' => 'گاہکوں کی فہرست',
    'noCustomers' => 'ابھی کوئی گاہک شامل نہیں کیا گیا۔',
    'deleteTitle' => 'کیا آپ واقعی حذف کرنا چاہتے ہیں؟',
    'no' => 'نہیں',
    'yes' => 'ہاں',
    _ => key,
  };
}

String _localizedCustomerValue(AppLanguage language, String value) {
  if (language != AppLanguage.english) return value;
  final normalized = value.toLowerCase();
  if (normalized == 'no orders yet') return 'ابھی کوئی آرڈر نہیں';
  final orderCount = RegExp(r'^(\d+)\s+orders?$').firstMatch(normalized);
  if (orderCount != null) return '${orderCount.group(1)} آرڈرز';
  return switch (normalized) {
    'active' => 'فعال',
    'inactive' => 'غیر فعال',
    'pending' => 'زیر التوا',
    'ready' => 'تیار',
    _ => value,
  };
}
