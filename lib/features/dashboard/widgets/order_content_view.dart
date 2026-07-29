import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tailorweb/features/dashboard/view_models/dashboard_view_model.dart';

import '../../../core/config/app_content.dart';
import '../../../core/platform/receipt_printer.dart';
import '../../../core/theme/app_colors.dart';
import '../../tracking/views/order_tracking_screen.dart';

class OrderContentView extends StatelessWidget {
  const OrderContentView({
    super.key,
    required this.content,
    required this.language,
    required this.selectedFilter,
    required this.onFilterSelected,
    required this.onOrderStatusChanged,
  });

  final OrderContent content;
  final AppLanguage language;
  final String selectedFilter;
  final ValueChanged<String> onFilterSelected;
  final Future<void> Function(String orderNo, String status)
  onOrderStatusChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _OrderHeader(
          content: content,
          selectedFilter: selectedFilter,
          onFilterSelected: onFilterSelected,
        ),
        const SizedBox(height: 24),
        if (content.orders.isEmpty)
          _EmptyOrders(language: language)
        else
          _OrderKanbanBoard(
            orders: content.orders,
            language: language,
            onOrderStatusChanged: onOrderStatusChanged,
          ),
      ],
    );
  }
}

class _OrderHeader extends StatelessWidget {
  const _OrderHeader({
    required this.content,
    required this.selectedFilter,
    required this.onFilterSelected,
  });

  final OrderContent content;
  final String selectedFilter;
  final ValueChanged<String> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    final readyCount = content.orders
        .where((order) => order.status.toLowerCase() == 'ready')
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: 16,
          runSpacing: 16,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    content.title,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w900,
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
            Wrap(
              spacing: 12,
              runSpacing: 12,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _ReadyOrdersButton(count: readyCount),
                _FilterTabs(
                  filters: content.filters,
                  selectedFilter: selectedFilter,
                  onFilterSelected: onFilterSelected,
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ViewModeButton(icon: Icons.view_kanban, selected: true),
                      _ViewModeButton(icon: Icons.view_list, selected: false),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class _ReadyOrdersButton extends StatelessWidget {
  const _ReadyOrdersButton({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.check_circle, color: AppColors.success),
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Today Ready'),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.success,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              count.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.success,
        backgroundColor: AppColors.success.withValues(alpha: 0.08),
        side: BorderSide(color: AppColors.success.withValues(alpha: 0.2)),
        minimumSize: const Size(0, 44),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

class _ViewModeButton extends StatelessWidget {
  const _ViewModeButton({required this.icon, required this.selected});

  final IconData icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 36,
      decoration: BoxDecoration(
        color: selected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.07),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Icon(
        icon,
        color: selected ? AppColors.primary : AppColors.onSurfaceVariant,
        size: 20,
      ),
    );
  }
}

class _OrderKanbanBoard extends StatelessWidget {
  const _OrderKanbanBoard({
    required this.orders,
    required this.language,
    required this.onOrderStatusChanged,
  });

  final List<OrderRecord> orders;
  final AppLanguage language;
  final Future<void> Function(String orderNo, String status)
  onOrderStatusChanged;

  @override
  Widget build(BuildContext context) {
    final columns = [
      _OrderColumnData(
        title: 'Pending',
        displayTitle: _statusLabel('Pending', language),
        color: AppColors.onSurfaceVariant,
        orders: _ordersForStatus(orders, 'pending'),
      ),
      _OrderColumnData(
        title: 'Cutting',
        displayTitle: _statusLabel('Cutting', language),
        color: const Color(0xFF8236BE),
        orders: _ordersForStatus(orders, 'cutting'),
      ),
      _OrderColumnData(
        title: 'Stitching',
        displayTitle: _statusLabel('Stitching', language),
        color: AppColors.primary,
        orders: _ordersForStatus(orders, 'stitching'),
      ),
      _OrderColumnData(
        title: 'Finishing',
        displayTitle: _statusLabel('Finishing', language),
        color: const Color(0xFFF59E0B),
        orders: _ordersForStatus(orders, 'finishing'),
      ),
      _OrderColumnData(
        title: 'Ready',
        displayTitle: _statusLabel('Ready', language),
        color: AppColors.success,
        orders: _ordersForStatus(orders, 'ready'),
      ),
    ];

    return SizedBox(
      height: 620,
      child: Scrollbar(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final column in columns) ...[
                _OrderKanbanColumn(
                  column: column,
                  language: language,
                  onOrderStatusChanged: onOrderStatusChanged,
                ),
                if (column != columns.last) const SizedBox(width: 18),
              ],
            ],
          ),
        ),
      ),
    );
  }

  List<OrderRecord> _ordersForStatus(List<OrderRecord> orders, String status) {
    return orders.where((order) {
      final normalized = order.status.toLowerCase();
      if (status == 'pending') {
        return normalized == 'pending' ||
            !{
              'cutting',
              'stitching',
              'in stitching',
              'finishing',
              'ready',
              'completed',
              'paid',
            }.contains(normalized);
      }
      if (status == 'stitching') {
        return normalized == 'stitching' || normalized == 'in stitching';
      }
      if (status == 'ready') {
        return normalized == 'ready' ||
            normalized == 'completed' ||
            normalized == 'paid';
      }
      return normalized == status;
    }).toList();
  }
}

class _OrderKanbanColumn extends StatelessWidget {
  const _OrderKanbanColumn({
    required this.column,
    required this.language,
    required this.onOrderStatusChanged,
  });

  final _OrderColumnData column;
  final AppLanguage language;
  final Future<void> Function(String orderNo, String status)
  onOrderStatusChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      height: 604,
      decoration: BoxDecoration(
        color: AppColors.surfaceLow.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: column.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    column.displayTitle,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: column.color.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    column.orders.length.toString().padLeft(2, '0'),
                    style: TextStyle(
                      color: column.color,
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'More',
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                  color: AppColors.onSurfaceVariant,
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.outlineVariant),
          Expanded(
            child: column.orders.isEmpty
                ? _EmptyKanbanDropZone(title: column.title)
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: column.orders.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 14),
                    itemBuilder: (context, index) => _OrderCard(
                      order: column.orders[index],
                      language: language,
                      statusColor: column.color,
                      onStatusChanged: onOrderStatusChanged,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _OrderColumnData {
  const _OrderColumnData({
    required this.title,
    required this.displayTitle,
    required this.color,
    required this.orders,
  });

  final String title;
  final String displayTitle;
  final Color color;
  final List<OrderRecord> orders;
}

class _FilterTabs extends StatelessWidget {
  const _FilterTabs({
    required this.filters,
    required this.selectedFilter,
    required this.onFilterSelected,
  });

  final List<String> filters;
  final String selectedFilter;
  final ValueChanged<String> onFilterSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Wrap(
        spacing: 4,
        children: [
          for (final filter in filters)
            _FilterChip(
              label: filter,
              selected: filter == selectedFilter,
              onSelected: () => onFilterSelected(filter),
            ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onSelected,
      style: TextButton.styleFrom(
        backgroundColor: selected ? Colors.white : Colors.transparent,
        foregroundColor: selected
            ? AppColors.primary
            : AppColors.onSurfaceVariant,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
    );
  }
}

class _EmptyOrders extends StatelessWidget {
  const _EmptyOrders({required this.language});

  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Text(
        _orderText(language, 'noOrdersMatch'),
        style: const TextStyle(color: AppColors.onSurfaceVariant),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({
    required this.order,
    required this.language,
    required this.statusColor,
    required this.onStatusChanged,
  });

  final OrderRecord order;
  final AppLanguage language;
  final Color statusColor;
  final Future<void> Function(String orderNo, String status) onStatusChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(8),
        border: Border(
          left: BorderSide(
            color: order.priority.toLowerCase() == 'urgent'
                ? AppColors.error
                : statusColor,
            width: 4,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1D2554).withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: _OrderNumber(number: order.orderNo)),
              _DueBadge(order: order, language: language),
              const SizedBox(width: 4),
              IconButton(
                tooltip: 'Track Live Progress',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          OrderTrackingScreen(orderNo: order.orderNo),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.qr_code_scanner,
                  size: 20,
                  color: AppColors.primary,
                ),
              ),
              IconButton(
                tooltip: 'Print Receipt',
                onPressed: () {
                  printReceiptHtml(
                    generateReceiptHtml(
                      customerName: order.customer,
                      serial: order.orderNo,
                      date: order.deliveryDate.isEmpty
                          ? order.date
                          : order.deliveryDate,
                      totalAmount: order.amount,
                      paidAmount: order.paymentReceived.isEmpty
                          ? 'PKR 0'
                          : order.paymentReceived,
                      remainingAmount: order.remainingPayment.isEmpty
                          ? 'PKR 0'
                          : order.remainingPayment,
                      instructions: order.instructions,
                      measurements: context.read<DashboardViewModel>().measurementsForOrder(order),
                      stylingPreferences: order.stylingPreferences,
                      shopName: context.read<DashboardViewModel>().shopName,
                    ),
                  );
                },
                icon: const Icon(Icons.print_outlined, size: 20),
              ),
              _StatusMenu(
                order: order,
                language: language,
                onStatusChanged: onStatusChanged,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            order.customer,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _FabricThumb(color: statusColor),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.item,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.onSurfaceVariant,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      order.measurement.isEmpty
                          ? 'Measurements pending'
                          : order.measurement,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              if (order.priority.toLowerCase() == 'urgent')
                const _UrgentLabel()
              else
                _CustomerInitials(name: order.customer, color: statusColor),
              const Spacer(),
              Text(
                order.amount,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusMenu extends StatelessWidget {
  const _StatusMenu({
    required this.order,
    required this.language,
    required this.onStatusChanged,
  });

  static const statuses = [
    'Pending',
    'Cutting',
    'Stitching',
    'Finishing',
    'Ready',
  ];

  final OrderRecord order;
  final AppLanguage language;
  final Future<void> Function(String orderNo, String status) onStatusChanged;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: 'Update status',
      icon: const Icon(Icons.more_horiz, size: 20),
      onSelected: (status) => onStatusChanged(order.orderNo, status),
      itemBuilder: (context) => [
        for (final status in statuses)
          PopupMenuItem(
            value: status,
            enabled: status.toLowerCase() != order.status.toLowerCase(),
            child: Row(
              children: [
                Icon(
                  _statusIcon(status),
                  color: _statusColor(status),
                  size: 18,
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(_statusLabel(status, language))),
                if (status.toLowerCase() == order.status.toLowerCase())
                  const Icon(Icons.check, color: AppColors.primary, size: 18),
              ],
            ),
          ),
      ],
    );
  }

  IconData _statusIcon(String status) {
    return switch (status) {
      'Cutting' => Icons.content_cut,
      'Stitching' => Icons.construction,
      'Finishing' => Icons.auto_fix_high,
      'Ready' => Icons.check_circle,
      _ => Icons.pending_actions,
    };
  }

  Color _statusColor(String status) {
    return switch (status) {
      'Cutting' => const Color(0xFF8236BE),
      'Stitching' => AppColors.primary,
      'Finishing' => const Color(0xFFF59E0B),
      'Ready' => AppColors.success,
      _ => AppColors.onSurfaceVariant,
    };
  }
}

class _EmptyKanbanDropZone extends StatelessWidget {
  const _EmptyKanbanDropZone({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        height: 120,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.outlineVariant.withValues(alpha: 0.55),
            style: BorderStyle.solid,
          ),
        ),
        child: Text(
          'No $title orders',
          style: const TextStyle(
            color: AppColors.onSurfaceVariant,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    );
  }
}

class _OrderNumber extends StatelessWidget {
  const _OrderNumber({required this.number});

  final String number;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFE1DFFF),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        number,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _DueBadge extends StatelessWidget {
  const _DueBadge({required this.order, required this.language});

  final OrderRecord order;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    final urgent = order.priority.toLowerCase() == 'urgent';
    final ready = order.status.toLowerCase() == 'ready';
    final text = ready
        ? _statusLabel('Ready', language)
        : urgent
        ? _statusLabel('Urgent', language)
        : order.deliveryDate.trim().isEmpty
        ? order.date
        : order.deliveryDate;
    final color = ready
        ? AppColors.success
        : urgent
        ? AppColors.error
        : AppColors.onSurfaceVariant;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: ready || urgent ? 0.10 : 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _FabricThumb extends StatelessWidget {
  const _FabricThumb({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Icon(Icons.checkroom_outlined, color: color),
    );
  }
}

class _CustomerInitials extends StatelessWidget {
  const _CustomerInitials({required this.name, required this.color});

  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Text(
        _initials(name),
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _UrgentLabel extends StatelessWidget {
  const _UrgentLabel();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.warning_amber, size: 16, color: AppColors.error),
        SizedBox(width: 4),
        Text(
          'Urgent Priority',
          style: TextStyle(
            color: AppColors.error,
            fontSize: 12,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}

String _initials(String value) {
  final parts = value.trim().split(RegExp(r'\s+'));
  if (parts.isEmpty || parts.first.isEmpty) return 'TF';
  final first = parts.first.characters.first;
  final second = parts.length > 1 ? parts.last.characters.first : '';
  return '$first$second'.toUpperCase();
}

String _statusLabel(String status, AppLanguage language) {
  return switch ((language, status.toLowerCase())) {
    _ => status,
  };
}

String _orderText(AppLanguage language, String key) {
  return switch ((language, key)) {
    (_, 'noOrdersMatch') => 'No orders match this view yet.',
    _ => key,
  };
}
