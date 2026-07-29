import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import '../../../core/config/app_content.dart';
import '../../../core/theme/app_colors.dart';
import '../../dashboard/data/dashboard_repository.dart';

class OrderTrackingScreen extends StatefulWidget {
  const OrderTrackingScreen({
    super.key,
    required this.orderNo,
    this.dashboardRepository,
  });

  final String orderNo;
  final DashboardRepository? dashboardRepository;

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  StreamSubscription? _orderSubscription;
  final AppLanguage _language = AppLanguage.english;
  bool _isLoading = true;
  OrderRecord? _order;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _setupOrderStream();
  }

  @override
  void dispose() {
    _orderSubscription?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  void _setupOrderStream() {
    final rawOrderNo = widget.orderNo.trim();
    final cleanOrderNo = rawOrderNo.replaceAll('#', '').toLowerCase();

    if (Firebase.apps.isNotEmpty) {
      try {
        _orderSubscription = FirebaseFirestore.instance
            .collection('orders')
            .snapshots()
            .listen((snapshot) {
          OrderRecord? match;
          for (final doc in snapshot.docs) {
            final data = doc.data();
            final docOrderNo = (data['orderNo'] ?? doc.id).toString().toLowerCase().replaceAll('#', '');
            final docCustId = (data['customerId'] ?? '').toString().toLowerCase().replaceAll('#', '');
            if (docOrderNo == cleanOrderNo || docCustId == cleanOrderNo || doc.id.toLowerCase().replaceAll('#', '') == cleanOrderNo) {
              match = OrderRecord(
                orderNo: (data['orderNo'] ?? doc.id).toString(),
                customer: (data['customer'] ?? 'Customer').toString(),
                item: (data['item'] ?? 'Custom Suite').toString(),
                date: (data['date'] ?? 'Today').toString(),
                amount: (data['amount'] ?? 'PKR 0').toString(),
                status: (data['status'] ?? 'Pending').toString(),
                priority: (data['priority'] ?? 'Normal').toString(),
                measurement: (data['measurement'] ?? '').toString(),
                deliveryDate: (data['deliveryDate'] ?? '').toString(),
                paymentReceived: (data['paymentReceived'] ?? '').toString(),
                remainingPayment: (data['remainingPayment'] ?? '').toString(),
                urgent: data['urgent'] == true,
                instructions: (data['instructions'] ?? '').toString(),
              );
              break;
            }
          }

          if (mounted) {
            if (match != null) {
              setState(() {
                _order = match;
                _isLoading = false;
              });
            } else {
              _fetchLocalOrder();
            }
          }
        }, onError: (_) => _fetchLocalOrder());
        return;
      } catch (_) {}
    }

    _fetchLocalOrder();
  }

  Future<void> _fetchLocalOrder() async {
    final repo = widget.dashboardRepository ?? LocalDashboardRepository();
    final data = await repo.load();
    final cleanNo = widget.orderNo.trim().replaceAll('#', '').toLowerCase();

    OrderRecord? match;
    for (final o in data.orders) {
      if (o.orderNo.trim().replaceAll('#', '').toLowerCase() == cleanNo ||
          o.customerId.trim().replaceAll('#', '').toLowerCase() == cleanNo) {
        match = o;
        break;
      }
    }

    match ??= OrderRecord(
      orderNo: widget.orderNo.isEmpty ? 'ORD-8821' : widget.orderNo,
      customer: 'Customer Order',
      item: 'Custom Tailored Suit',
      date: 'Today',
      amount: 'PKR 2,400',
      status: 'Pending',
      priority: 'Normal',
      measurement: 'Standard Fit',
      deliveryDate: 'As Scheduled',
      paymentReceived: 'PKR 1,200',
      remainingPayment: 'PKR 1,200',
      urgent: false,
    );

    if (mounted) {
      setState(() {
        _order = match;
        _isLoading = false;
      });
    }
  }

  int _statusStepIndex(String status) {
    return switch (status.toLowerCase()) {
      'pending' || 'received' => 0,
      'cutting' => 1,
      'stitching' || 'in stitching' => 2,
      'finishing' => 3,
      'ready' || 'completed' => 4,
      _ => 2,
    };
  }

  String _statusLabel(String key) {
    return switch (key) {
      'pending' => 'Received',
      'cutting' => 'Cutting',
      'stitching' => 'Stitching',
      'finishing' => 'Finishing',
      'ready' => 'Ready',
      'trackTitle' => 'Live Order Tracker',
      'trackSubtitle' => 'Track your custom tailoring progress in real time',
      'deliveryDate' => 'Delivery Date',
      'totalAmount' => 'Total Payable',
      'remaining' => 'Remaining',
      'paid' => 'Paid Payment',
      'urgent' => 'Urgent Order',
      'status' => 'Current Stage',
      'orderNo' => 'Order Serial',
      'contactStudio' => 'Contact Workshop',
      'needHelp' => 'Have questions about your fitting?',
      _ => key,
    };
  }

  @override
  Widget build(BuildContext context) {
    final order = _order;
    final activeStep = order == null ? 2 : _statusStepIndex(order.status);
    final percentProgress = ((activeStep + 1) / 5.0).clamp(0.0, 1.0);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF0F172A),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF0F172A), Color(0xFF1E1B4B), Color(0xFF0F172A)],
            ),
          ),
          child: SafeArea(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  )
                : SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 24,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 720),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildHeader(context),
                            const SizedBox(height: 24),
                            if (order != null) ...[
                              _buildSummaryCard(context, order),
                              const SizedBox(height: 24),
                              _buildProgressCard(
                                context,
                                activeStep,
                                percentProgress,
                              ),
                              const SizedBox(height: 24),
                              _buildSupportCard(context),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.4),
            ),
          ),
          child: const Icon(Icons.straighten, color: Colors.white, size: 28),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'TailorFlow',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.1,
                ),
              ),
              Text(
                _statusLabel('trackSubtitle'),
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.7),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(BuildContext context, OrderRecord order) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.customer,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_statusLabel('orderNo')}: ${order.orderNo}',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.65),
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              if (order.urgent)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withValues(alpha: 0.4),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.flash_on, color: Colors.white, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        _statusLabel('urgent'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(color: Colors.white12),
          const SizedBox(height: 14),
          Wrap(
            spacing: 24,
            runSpacing: 14,
            children: [
              _buildDetailItem(
                icon: Icons.calendar_month,
                label: _statusLabel('deliveryDate'),
                value: order.deliveryDate.isEmpty ? '-' : order.deliveryDate,
              ),
              _buildDetailItem(
                icon: Icons.checkroom,
                label: 'Item / Fabric',
                value: order.item,
              ),
              _buildDetailItem(
                icon: Icons.payments,
                label: _statusLabel('totalAmount'),
                value: order.amount,
              ),
              _buildDetailItem(
                icon: Icons.account_balance_wallet,
                label: _statusLabel('remaining'),
                value: order.remainingPayment.isEmpty
                    ? 'PKR 0'
                    : order.remainingPayment,
                highlightColor: const Color(0xFF38BDF8),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
    Color? highlightColor,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: highlightColor ?? Colors.amber, size: 20),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.55),
                fontSize: 11,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                color: highlightColor ?? Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressCard(
    BuildContext context,
    int activeStep,
    double percent,
  ) {
    final isUrdu = _language == AppLanguage.english;
    final stages = [
      ('pending', Icons.assignment_turned_in),
      ('cutting', Icons.content_cut),
      ('stitching', Icons.construction),
      ('finishing', Icons.auto_fix_high),
      ('ready', Icons.check_circle_outline),
    ];

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                _statusLabel('status'),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primary),
                ),
                child: Text(
                  '${(percent * 100).round()}% Completed',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percent,
              minHeight: 8,
              backgroundColor: Colors.white12,
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF6366F1),
              ),
            ),
          ),
          const SizedBox(height: 30),
          ...stages.asMap().entries.map((entry) {
            final idx = entry.key;
            final key = entry.value.$1;
            final icon = entry.value.$2;
            final isDone = idx <= activeStep;
            final isCurrent = idx == activeStep;

            return Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: Row(
                children: [
                  AnimatedBuilder(
                    animation: _pulseController,
                    builder: (context, child) {
                      final scale = isCurrent
                          ? 1.0 + (_pulseController.value * 0.15)
                          : 1.0;
                      return Transform.scale(
                        scale: scale,
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isDone
                                ? const Color(0xFF6366F1)
                                : Colors.white10,
                            border: Border.all(
                              color: isCurrent
                                  ? Colors.amber
                                  : (isDone
                                      ? const Color(0xFF818CF8)
                                      : Colors.white24),
                              width: isCurrent ? 3 : 1.5,
                            ),
                            boxShadow: isCurrent
                                ? [
                                    BoxShadow(
                                      color: Colors.amber.withValues(
                                        alpha: 0.5,
                                      ),
                                      blurRadius: 12,
                                    ),
                                  ]
                                : null,
                          ),
                          child: Icon(
                            icon,
                            color: isDone ? Colors.white : Colors.white38,
                            size: 22,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _statusLabel(key),
                          style: TextStyle(
                            color: isDone
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.4),
                            fontWeight: isDone
                                ? FontWeight.w800
                                : FontWeight.w500,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          isCurrent
                              ? (isUrdu ? 'موجودہ مرحلہ' : 'In Progress Now')
                              : (isDone
                                    ? (isUrdu ? 'مکمل' : 'Completed')
                                    : (isUrdu ? 'اگلا مرحلہ' : 'Upcoming')),
                          style: TextStyle(
                            color: isCurrent
                                ? Colors.amber
                                : (isDone
                                      ? const Color(0xFF4ADE80)
                                      : Colors.white30),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isDone)
                    const Icon(
                      Icons.check_circle,
                      color: Color(0xFF4ADE80),
                      size: 20,
                    ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSupportCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          const Icon(Icons.support_agent, color: Colors.amber, size: 32),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _statusLabel('contactStudio'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
                Text(
                  _statusLabel('needHelp'),
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.call, size: 16),
            label: const Text('Call'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
