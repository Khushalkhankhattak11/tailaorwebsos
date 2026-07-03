import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/config/app_content.dart';
import '../../../core/theme/app_colors.dart';

class MeasurementContentView extends StatelessWidget {
  const MeasurementContentView({
    super.key,
    required this.customers,
    required this.selectedCustomer,
    required this.measurements,
    required this.onCustomerSelected,
    required this.onMeasurementChanged,
    required this.onMeasurementsSaved,
    required this.onMeasurementsDeleted,
  });

  final List<CustomerRecord> customers;
  final CustomerRecord? selectedCustomer;
  final List<MeasurementInput> measurements;
  final ValueChanged<String> onCustomerSelected;
  final void Function(String label, String value) onMeasurementChanged;
  final Future<void> Function() onMeasurementsSaved;
  final Future<void> Function() onMeasurementsDeleted;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Measurements',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Select a customer to view, update, or delete saved measurements.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 980;
            final customerList = _CustomerDirectory(
              customers: customers,
              selectedCustomerId: selectedCustomer?.customerId,
              onCustomerSelected: onCustomerSelected,
            );
            final editor = _MeasurementEditor(
              customer: selectedCustomer,
              measurements: measurements,
              onMeasurementChanged: onMeasurementChanged,
              onSaved: onMeasurementsSaved,
              onDeleted: onMeasurementsDeleted,
            );

            if (!isWide) {
              return Column(
                children: [customerList, const SizedBox(height: 18), editor],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 360, child: customerList),
                const SizedBox(width: 24),
                Expanded(child: editor),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _CustomerDirectory extends StatefulWidget {
  const _CustomerDirectory({
    required this.customers,
    required this.selectedCustomerId,
    required this.onCustomerSelected,
  });

  final List<CustomerRecord> customers;
  final String? selectedCustomerId;
  final ValueChanged<String> onCustomerSelected;

  @override
  State<_CustomerDirectory> createState() => _CustomerDirectoryState();
}

class _CustomerDirectoryState extends State<_CustomerDirectory> {
  final _searchController = TextEditingController();
  bool _searchOpen = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim().toLowerCase();
    final filteredCustomers = query.isEmpty
        ? const <CustomerRecord>[]
        : widget.customers.where((customer) {
            return customer.name.toLowerCase().contains(query) ||
                customer.phone.toLowerCase().contains(query) ||
                customer.customerId.toLowerCase().contains(query);
          }).toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Search Customer',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(scale: animation, child: child);
                },
                child: _searchOpen
                    ? IconButton(
                        key: const ValueKey('close-search'),
                        tooltip: 'Close search',
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                            _searchOpen = false;
                          });
                        },
                        icon: const Icon(Icons.close),
                      )
                    : IconButton(
                        key: const ValueKey('open-search'),
                        tooltip: 'Search customer',
                        onPressed: () {
                          setState(() => _searchOpen = true);
                        },
                        icon: const Icon(Icons.manage_search),
                      ),
              ),
            ],
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            child: _searchOpen
                ? Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: TextField(
                      controller: _searchController,
                      autofocus: true,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        hintText: 'Search by name, phone or serial number...',
                        prefixIcon: Icon(Icons.search),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(height: 14),
          if (!_searchOpen)
            const Text(
              'Click search to find a customer by name, phone or serial number.',
              style: TextStyle(color: AppColors.onSurfaceVariant),
            )
          else if (query.isEmpty)
            const Text(
              'Enter customer name, phone or serial number.',
              style: TextStyle(color: AppColors.onSurfaceVariant),
            )
          else if (filteredCustomers.isEmpty)
            const Text(
              'No customer matched your search.',
              style: TextStyle(color: AppColors.onSurfaceVariant),
            )
          else
            ...filteredCustomers.map(
              (customer) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _CustomerTile(
                  customer: customer,
                  selected: customer.customerId == widget.selectedCustomerId,
                  onTap: () => widget.onCustomerSelected(customer.customerId),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CustomerTile extends StatelessWidget {
  const _CustomerTile({
    required this.customer,
    required this.selected,
    required this.onTap,
  });

  final CustomerRecord customer;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFFE1DFFF) : AppColors.surface,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.outlineVariant,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: selected
                    ? AppColors.primary
                    : AppColors.surfaceContainerHigh,
                child: Text(
                  _initials(customer.name),
                  style: TextStyle(
                    color: selected ? Colors.white : AppColors.onSurfaceVariant,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 12),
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
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${customer.customerId} | ${customer.phone}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected ? Icons.check_circle : Icons.chevron_right,
                color: selected
                    ? AppColors.primary
                    : AppColors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MeasurementEditor extends StatelessWidget {
  const _MeasurementEditor({
    required this.customer,
    required this.measurements,
    required this.onMeasurementChanged,
    required this.onSaved,
    required this.onDeleted,
  });

  final CustomerRecord? customer;
  final List<MeasurementInput> measurements;
  final void Function(String label, String value) onMeasurementChanged;
  final Future<void> Function() onSaved;
  final Future<void> Function() onDeleted;

  @override
  Widget build(BuildContext context) {
    final selectedCustomer = customer;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _panelDecoration(),
      child: selectedCustomer == null
          ? const Text(
              'Click a customer to open their measurements.',
              style: TextStyle(color: AppColors.onSurfaceVariant),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.straighten, color: AppColors.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '${selectedCustomer.name} Measurements',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.onSurface,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${selectedCustomer.customerId} | ${selectedCustomer.phone}',
                  style: const TextStyle(color: AppColors.onSurfaceVariant),
                ),
                const SizedBox(height: 20),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 760
                        ? 3
                        : constraints.maxWidth >= 520
                        ? 2
                        : 1;

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: measurements.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        mainAxisExtent: 76,
                      ),
                      itemBuilder: (context, index) {
                        final measurement = measurements[index];
                        return _MeasurementField(
                          measurement: measurement,
                          onChanged: onMeasurementChanged,
                        );
                      },
                    );
                  },
                ),
                const SizedBox(height: 22),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.end,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () async {
                        final confirmed = await showDialog<bool>(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: const Text('Delete measurements?'),
                              content: Text(
                                'Delete measurement data for ${selectedCustomer.name}?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.of(context).pop(false),
                                  child: const Text('No'),
                                ),
                                FilledButton(
                                  onPressed: () =>
                                      Navigator.of(context).pop(true),
                                  style: FilledButton.styleFrom(
                                    backgroundColor: AppColors.error,
                                  ),
                                  child: const Text('Yes'),
                                ),
                              ],
                            );
                          },
                        );
                        if (confirmed == true) {
                          await onDeleted();
                        }
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Delete Measurements'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.error,
                        minimumSize: const Size(190, 52),
                      ),
                    ),
                    FilledButton.icon(
                      onPressed: onSaved,
                      icon: const Icon(Icons.save_outlined),
                      label: const Text('Save Measurements'),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(190, 52),
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}

class _MeasurementField extends StatelessWidget {
  const _MeasurementField({required this.measurement, required this.onChanged});

  final MeasurementInput measurement;
  final void Function(String label, String value) onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: ValueKey('${measurement.label}-${measurement.value}'),
      initialValue: measurement.value,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
      onChanged: (value) => onChanged(measurement.label, value),
      decoration: InputDecoration(
        labelText: measurement.label,
        suffixText: measurement.unit,
        prefixIcon: const Icon(Icons.straighten),
      ),
    );
  }
}

BoxDecoration _panelDecoration() {
  return BoxDecoration(
    color: Colors.white.withValues(alpha: 0.78),
    borderRadius: BorderRadius.circular(8),
    border: Border.all(color: AppColors.outlineVariant),
  );
}

String _initials(String value) {
  final parts = value.trim().split(RegExp(r'\s+'));
  if (parts.isEmpty || parts.first.isEmpty) return 'TF';
  final first = parts.first.characters.first;
  final second = parts.length > 1 ? parts.last.characters.first : '';
  return '$first$second'.toUpperCase();
}
