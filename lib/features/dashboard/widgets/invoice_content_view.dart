import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/config/app_content.dart';
import '../../../core/platform/receipt_printer.dart';
import '../../../core/theme/app_colors.dart';
import '../view_models/dashboard_view_model.dart';

class InvoiceContentView extends StatelessWidget {
  const InvoiceContentView({
    super.key,
    required this.content,
    required this.language,
  });

  final InvoiceContent content;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    final selectedInvoice = content.invoices.isEmpty
        ? null
        : content.invoices.first;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 900;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            const SizedBox(height: 24),
            if (selectedInvoice == null)
              _EmptyInvoices(language: language)
            else if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 360,
                    child: _InvoiceList(
                      invoices: content.invoices,
                      language: language,
                      selectedInvoiceNo: selectedInvoice.invoiceNo,
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: _InvoicePaper(
                      invoice: selectedInvoice,
                      language: language,
                    ),
                  ),
                ],
              )
            else
              Column(
                children: [
                  _InvoiceList(
                    invoices: content.invoices,
                    language: language,
                    selectedInvoiceNo: selectedInvoice.invoiceNo,
                  ),
                  const SizedBox(height: 18),
                  _InvoicePaper(invoice: selectedInvoice, language: language),
                ],
              ),
          ],
        );
      },
    );
  }
}

class _EmptyInvoices extends StatelessWidget {
  const _EmptyInvoices({required this.language});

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
        _invoiceText(language, 'noInvoices'),
        style: const TextStyle(color: AppColors.onSurfaceVariant),
      ),
    );
  }
}

class _InvoiceList extends StatelessWidget {
  const _InvoiceList({
    required this.invoices,
    required this.language,
    required this.selectedInvoiceNo,
  });

  final List<InvoiceRecord> invoices;
  final AppLanguage language;
  final String selectedInvoiceNo;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 6, 6, 12),
            child: Row(
              children: [
                Text(
                  _invoiceText(language, 'recentInvoices'),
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
          ...invoices.map(
            (invoice) => _InvoiceCard(
              invoice: invoice,
              language: language,
              selected: invoice.invoiceNo == selectedInvoiceNo,
            ),
          ),
        ],
      ),
    );
  }
}

class _InvoiceCard extends StatelessWidget {
  const _InvoiceCard({
    required this.invoice,
    required this.language,
    required this.selected,
  });

  final InvoiceRecord invoice;
  final AppLanguage language;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFE1DFFF) : AppColors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: selected
              ? AppColors.primary.withValues(alpha: 0.25)
              : AppColors.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  invoice.invoiceNo,
                  style: TextStyle(
                    color: selected ? AppColors.primary : AppColors.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              _InvoiceStatus(status: invoice.status, language: language),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            invoice.customer,
            style: const TextStyle(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            invoice.description,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                invoice.amount,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                invoice.date,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          if (invoice.paymentReceived.isNotEmpty ||
              invoice.remainingPayment.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              '${_invoiceText(language, 'paid')} ${_fallbackMoney(invoice.paymentReceived)} | ${_invoiceText(language, 'remaining')} ${_fallbackMoney(invoice.remainingPayment)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _InvoicePaper extends StatelessWidget {
  const _InvoicePaper({required this.invoice, required this.language});

  final InvoiceRecord invoice;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 14),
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
                      'TailorFlow',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Premium Tailoring SaaS',
                      style: TextStyle(color: AppColors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    invoice.invoiceNo,
                    style: const TextStyle(
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  _InvoiceStatus(status: invoice.status, language: language),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          _InvoiceLine(
            label: _invoiceText(language, 'billTo'),
            value: invoice.customer,
          ),
          _InvoiceLine(
            label: _invoiceText(language, 'invoiceDate'),
            value: invoice.date,
          ),
          _InvoiceLine(
            label: _invoiceText(language, 'paymentPaid'),
            value: _fallbackMoney(invoice.paymentReceived),
          ),
          _InvoiceLine(
            label: _invoiceText(language, 'remaining'),
            value: _fallbackMoney(invoice.remainingPayment),
          ),
          const Divider(height: 32, color: AppColors.outlineVariant),
          Row(
            children: [
              Expanded(
                child: Text(
                  invoice.description,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              Text(
                invoice.amount,
                style: const TextStyle(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const Divider(height: 32, color: AppColors.outlineVariant),
          Align(
            alignment: Alignment.centerRight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _invoiceText(language, 'total'),
                  style: const TextStyle(color: AppColors.onSurfaceVariant),
                ),
                Text(
                  invoice.amount,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_invoiceText(language, 'paid')} ${_fallbackMoney(invoice.paymentReceived)}',
                  style: const TextStyle(color: AppColors.success),
                ),
                Text(
                  '${_invoiceText(language, 'remaining')} ${_fallbackMoney(invoice.remainingPayment)}',
                  style: const TextStyle(color: AppColors.error),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () {
                    printReceiptHtml(
                      generateReceiptHtml(
                        customerName: invoice.customer,
                        serial: invoice.invoiceNo,
                        date: invoice.date,
                        totalAmount: invoice.amount,
                        paidAmount: _fallbackMoney(invoice.paymentReceived),
                        remainingAmount: _fallbackMoney(invoice.remainingPayment),
                        instructions: invoice.description,
                        shopName: context.read<DashboardViewModel>().shopName,
                      ),
                    );
                  },
                  icon: const Icon(Icons.print_outlined),
                  label: Text(language == AppLanguage.english ? 'رسید پرنٹ کریں' : 'Print Receipt'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _fallbackMoney(String value) => value.trim().isEmpty ? 'PKR 0' : value;

class _InvoiceLine extends StatelessWidget {
  const _InvoiceLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.onSurfaceVariant),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InvoiceStatus extends StatelessWidget {
  const _InvoiceStatus({required this.status, required this.language});

  final String status;
  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Paid' => AppColors.success,
      'Unpaid' => AppColors.error,
      _ => const Color(0xFFF59E0B),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        _invoiceStatusLabel(status, language).toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

String _invoiceText(AppLanguage language, String key) {
  return switch ((language, key)) {
    (_, 'recentInvoices') => 'Recent Invoices',
    (_, 'noInvoices') => 'No invoices have been created yet.',
    (_, 'paid') => 'Paid',
    (_, 'remaining') => 'Remaining',
    (_, 'billTo') => 'Bill To',
    (_, 'invoiceDate') => 'Invoice Date',
    (_, 'paymentPaid') => 'Payment Paid',
    (_, 'total') => 'Total',
    _ => key,
  };
}

String _invoiceStatusLabel(String status, AppLanguage language) {
  return switch ((language, status.toLowerCase())) {
    _ => status,
  };
}
