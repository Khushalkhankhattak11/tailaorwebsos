import 'package:flutter/material.dart';

import '../../../core/config/app_content.dart';
import '../../../core/theme/app_colors.dart';

class NewOrderFlowView extends StatelessWidget {
  const NewOrderFlowView({
    super.key,
    required this.content,
    required this.activeStepIndex,
    required this.completedStepIndexes,
    required this.selectedFabricId,
    required this.selectedColorIds,
    required this.fabricPrice,
    required this.showNewCustomerProfile,
    required this.onStepSelected,
    required this.onStepCompleted,
    required this.onFabricSelected,
    required this.onColorToggled,
    required this.onFabricPriceChanged,
    required this.onNewCustomerProfileToggled,
    required this.onOrderCompleted,
  });

  final NewOrderContent content;
  final int activeStepIndex;
  final Set<int> completedStepIndexes;
  final String selectedFabricId;
  final Set<String> selectedColorIds;
  final String fabricPrice;
  final bool showNewCustomerProfile;
  final ValueChanged<int> onStepSelected;
  final ValueChanged<int> onStepCompleted;
  final ValueChanged<String> onFabricSelected;
  final ValueChanged<String> onColorToggled;
  final ValueChanged<String> onFabricPriceChanged;
  final VoidCallback onNewCustomerProfileToggled;
  final VoidCallback onOrderCompleted;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 1020;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: _OrderFlowMain(
                      content: content,
                      activeStepIndex: activeStepIndex,
                      completedStepIndexes: completedStepIndexes,
                      selectedFabricId: selectedFabricId,
                      selectedColorIds: selectedColorIds,
                      fabricPrice: fabricPrice,
                      showNewCustomerProfile: showNewCustomerProfile,
                      onStepSelected: onStepSelected,
                      onStepCompleted: onStepCompleted,
                      onFabricSelected: onFabricSelected,
                      onColorToggled: onColorToggled,
                      onFabricPriceChanged: onFabricPriceChanged,
                      onNewCustomerProfileToggled: onNewCustomerProfileToggled,
                      onOrderCompleted: onOrderCompleted,
                    ),
                  ),
                  const SizedBox(width: 18),
                  SizedBox(
                    width: 320,
                    child: _OrderSummary(
                      content: content,
                      activeStepIndex: activeStepIndex,
                      selectedFabricId: selectedFabricId,
                      selectedColorIds: selectedColorIds,
                      fabricPrice: fabricPrice,
                      finalMode: activeStepIndex == 3,
                    ),
                  ),
                ],
              )
            else
              Column(
                children: [
                  _OrderFlowMain(
                    content: content,
                    activeStepIndex: activeStepIndex,
                    completedStepIndexes: completedStepIndexes,
                    selectedFabricId: selectedFabricId,
                    selectedColorIds: selectedColorIds,
                    fabricPrice: fabricPrice,
                    showNewCustomerProfile: showNewCustomerProfile,
                    onStepSelected: onStepSelected,
                    onStepCompleted: onStepCompleted,
                    onFabricSelected: onFabricSelected,
                    onColorToggled: onColorToggled,
                    onFabricPriceChanged: onFabricPriceChanged,
                    onNewCustomerProfileToggled: onNewCustomerProfileToggled,
                    onOrderCompleted: onOrderCompleted,
                  ),
                  const SizedBox(height: 18),
                  _OrderSummary(
                    content: content,
                    activeStepIndex: activeStepIndex,
                    selectedFabricId: selectedFabricId,
                    selectedColorIds: selectedColorIds,
                    fabricPrice: fabricPrice,
                    finalMode: activeStepIndex == 3,
                  ),
                ],
              ),
          ],
        );
      },
    );
  }
}

class _OrderFlowMain extends StatelessWidget {
  const _OrderFlowMain({
    required this.content,
    required this.activeStepIndex,
    required this.completedStepIndexes,
    required this.selectedFabricId,
    required this.selectedColorIds,
    required this.fabricPrice,
    required this.showNewCustomerProfile,
    required this.onStepSelected,
    required this.onStepCompleted,
    required this.onFabricSelected,
    required this.onColorToggled,
    required this.onFabricPriceChanged,
    required this.onNewCustomerProfileToggled,
    required this.onOrderCompleted,
  });

  final NewOrderContent content;
  final int activeStepIndex;
  final Set<int> completedStepIndexes;
  final String selectedFabricId;
  final Set<String> selectedColorIds;
  final String fabricPrice;
  final bool showNewCustomerProfile;
  final ValueChanged<int> onStepSelected;
  final ValueChanged<int> onStepCompleted;
  final ValueChanged<String> onFabricSelected;
  final ValueChanged<String> onColorToggled;
  final ValueChanged<String> onFabricPriceChanged;
  final VoidCallback onNewCustomerProfileToggled;
  final VoidCallback onOrderCompleted;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 920),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            content.title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 22),
          _OrderStepper(
            steps: content.steps,
            activeStepIndex: activeStepIndex,
            completedStepIndexes: completedStepIndexes,
            onStepSelected: onStepSelected,
          ),
          const SizedBox(height: 30),
          _StepBody(
            content: content,
            activeStepIndex: activeStepIndex,
            selectedFabricId: selectedFabricId,
            selectedColorIds: selectedColorIds,
            fabricPrice: fabricPrice,
            showNewCustomerProfile: showNewCustomerProfile,
            onStepSelected: onStepSelected,
            onStepCompleted: onStepCompleted,
            onFabricSelected: onFabricSelected,
            onColorToggled: onColorToggled,
            onFabricPriceChanged: onFabricPriceChanged,
            onNewCustomerProfileToggled: onNewCustomerProfileToggled,
            onOrderCompleted: onOrderCompleted,
          ),
        ],
      ),
    );
  }
}

class _OrderStepper extends StatelessWidget {
  const _OrderStepper({
    required this.steps,
    required this.activeStepIndex,
    required this.completedStepIndexes,
    required this.onStepSelected,
  });

  final List<String> steps;
  final int activeStepIndex;
  final Set<int> completedStepIndexes;
  final ValueChanged<int> onStepSelected;

  @override
  Widget build(BuildContext context) {
    final highestCompletedStep = completedStepIndexes.isEmpty
        ? 0
        : completedStepIndexes.reduce((a, b) => a > b ? a : b);
    final completedProgress = steps.length <= 1
        ? 0.0
        : highestCompletedStep / (steps.length - 1);

    return SizedBox(
      height: 84,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 20,
            right: 20,
            top: 34,
            child: Container(height: 2, color: AppColors.outlineVariant),
          ),
          Positioned(
            left: 20,
            right: 20,
            top: 34,
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: completedProgress,
              child: Container(height: 2, color: AppColors.success),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < steps.length; i++)
                InkWell(
                  onTap: () => onStepSelected(i),
                  borderRadius: BorderRadius.circular(999),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: completedStepIndexes.contains(i)
                              ? AppColors.success
                              : i == activeStepIndex
                              ? AppColors.primary
                              : AppColors.background,
                          shape: BoxShape.circle,
                          border:
                              completedStepIndexes.contains(i) ||
                                  i == activeStepIndex
                              ? null
                              : Border.all(
                                  color: AppColors.outlineVariant,
                                  width: 2,
                                ),
                          boxShadow: const [
                            BoxShadow(
                              color: AppColors.background,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: Center(
                          child: completedStepIndexes.contains(i)
                              ? const Icon(Icons.check, color: Colors.white)
                              : Text(
                                  '${i + 1}',
                                  style: TextStyle(
                                    color: i == activeStepIndex
                                        ? Colors.white
                                        : AppColors.onSurfaceVariant,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        steps[i],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: i == activeStepIndex
                              ? AppColors.primary
                              : completedStepIndexes.contains(i)
                              ? AppColors.success
                              : AppColors.onSurfaceVariant,
                          fontWeight: i == activeStepIndex
                              ? FontWeight.w900
                              : FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepBody extends StatelessWidget {
  const _StepBody({
    required this.content,
    required this.activeStepIndex,
    required this.selectedFabricId,
    required this.selectedColorIds,
    required this.fabricPrice,
    required this.showNewCustomerProfile,
    required this.onStepSelected,
    required this.onStepCompleted,
    required this.onFabricSelected,
    required this.onColorToggled,
    required this.onFabricPriceChanged,
    required this.onNewCustomerProfileToggled,
    required this.onOrderCompleted,
  });

  final NewOrderContent content;
  final int activeStepIndex;
  final String selectedFabricId;
  final Set<String> selectedColorIds;
  final String fabricPrice;
  final bool showNewCustomerProfile;
  final ValueChanged<int> onStepSelected;
  final ValueChanged<int> onStepCompleted;
  final ValueChanged<String> onFabricSelected;
  final ValueChanged<String> onColorToggled;
  final ValueChanged<String> onFabricPriceChanged;
  final VoidCallback onNewCustomerProfileToggled;
  final VoidCallback onOrderCompleted;

  @override
  Widget build(BuildContext context) {
    return switch (activeStepIndex) {
      0 => _CustomerStep(
        content: content,
        showNewCustomerProfile: showNewCustomerProfile,
        onNewCustomerProfileToggled: onNewCustomerProfileToggled,
        onContinue: () {
          onStepCompleted(0);
          onStepSelected(1);
        },
      ),
      1 => _FabricStep(
        fabrics: content.fabrics,
        colors: content.colors,
        selectedFabricId: selectedFabricId,
        selectedColorIds: selectedColorIds,
        fabricPrice: fabricPrice,
        onFabricSelected: onFabricSelected,
        onColorToggled: onColorToggled,
        onFabricPriceChanged: onFabricPriceChanged,
        onContinue: () {
          onStepCompleted(1);
          onStepSelected(2);
        },
      ),
      2 => _MeasurementStep(
        measurements: content.measurements,
        customerName: content.customers.first,
        onBack: () => onStepSelected(1),
        onContinue: () {
          onStepCompleted(2);
          onStepSelected(3);
        },
      ),
      _ => _DetailsStep(
        content: content,
        selectedFabricId: selectedFabricId,
        fabricPrice: fabricPrice,
        onBack: () => onStepSelected(2),
        onComplete: () {
          onStepCompleted(3);
          onOrderCompleted();
        },
      ),
    };
  }
}

class _CustomerStep extends StatelessWidget {
  const _CustomerStep({
    required this.content,
    required this.showNewCustomerProfile,
    required this.onNewCustomerProfileToggled,
    required this.onContinue,
  });

  final NewOrderContent content;
  final bool showNewCustomerProfile;
  final VoidCallback onNewCustomerProfileToggled;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _Panel(
          title: 'Select or Create Customer',
          trailing: TextButton.icon(
            onPressed: onNewCustomerProfileToggled,
            icon: Icon(
              showNewCustomerProfile ? Icons.close : Icons.add,
              size: 18,
            ),
            label: Text(showNewCustomerProfile ? 'Close' : 'New Profile'),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              textStyle: const TextStyle(fontWeight: FontWeight.w900),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TextField(
                decoration: InputDecoration(
                  hintText: 'Search by name, phone or ID...',
                  prefixIcon: Icon(Icons.manage_search),
                ),
              ),
              if (showNewCustomerProfile) ...[
                const SizedBox(height: 16),
                const _NewProfileForm(),
              ],
              const SizedBox(height: 18),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 650 ? 2 : 1;
                  final visibleCustomers = content.customers.take(2).toList();

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: visibleCustomers.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      mainAxisExtent: 88,
                    ),
                    itemBuilder: (context, index) {
                      final customer = visibleCustomers[index];
                      return _CustomerCard(
                        name: customer,
                        phone: _customerPhone(index),
                        selected: index == 0,
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                foregroundColor: AppColors.onSurfaceVariant,
                minimumSize: const Size(112, 52),
                textStyle: const TextStyle(fontWeight: FontWeight.w900),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Cancel'),
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: onContinue,
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Continue to Fabric'),
              style: FilledButton.styleFrom(
                minimumSize: const Size(208, 52),
                textStyle: const TextStyle(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CustomerCard extends StatelessWidget {
  const _CustomerCard({
    required this.name,
    required this.phone,
    required this.selected,
  });

  final String name;
  final String phone;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.primary.withValues(alpha: 0.05)
            : Colors.white.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: selected
              ? AppColors.primary
              : AppColors.outlineVariant.withValues(alpha: 0.45),
          width: 2,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: selected
                ? const Color(0xFFE1DFFF)
                : AppColors.surfaceContainerHigh,
            child: Text(
              _initials(name),
              style: TextStyle(
                color: selected
                    ? AppColors.primary
                    : AppColors.onSurfaceVariant,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  phone,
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
            selected ? Icons.check_circle : Icons.add_circle_outline,
            color: selected
                ? AppColors.primary
                : AppColors.outlineVariant.withValues(alpha: 0.75),
          ),
        ],
      ),
    );
  }
}

class _FabricStep extends StatelessWidget {
  const _FabricStep({
    required this.fabrics,
    required this.colors,
    required this.selectedFabricId,
    required this.selectedColorIds,
    required this.fabricPrice,
    required this.onFabricSelected,
    required this.onColorToggled,
    required this.onFabricPriceChanged,
    required this.onContinue,
  });

  final List<FabricOption> fabrics;
  final List<FabricColorOption> colors;
  final String selectedFabricId;
  final Set<String> selectedColorIds;
  final String fabricPrice;
  final ValueChanged<String> onFabricSelected;
  final ValueChanged<String> onColorToggled;
  final ValueChanged<String> onFabricPriceChanged;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      title: 'Fabric & Colors',
      subtitle:
          'Select one fabric type, then choose one or multiple colors for the tailor.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Fabric Type',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 760
                  ? 4
                  : constraints.maxWidth >= 520
                  ? 2
                  : 1;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: fabrics.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  mainAxisExtent: 142,
                ),
                itemBuilder: (context, index) {
                  final fabric = fabrics[index];
                  return _FabricCard(
                    fabric: fabric,
                    selected: fabric.id == selectedFabricId,
                    onTap: () => onFabricSelected(fabric.id),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 16),
          TextField(
            keyboardType: TextInputType.number,
            onChanged: onFabricPriceChanged,
            decoration: InputDecoration(
              labelText: 'Fabric Price',
              hintText: fabricPrice == '0' ? 'Enter fabric price' : fabricPrice,
              prefixText: 'Rs. ',
              prefixIcon: const Icon(Icons.sell_outlined),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Text(
                'Available Colors',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                '${selectedColorIds.length} selected',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final color in colors)
                _FabricColorSwatch(
                  option: color,
                  selected: selectedColorIds.contains(color.id),
                  onTap: () => onColorToggled(color.id),
                ),
            ],
          ),
          const SizedBox(height: 22),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              onPressed: onContinue,
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Next'),
              style: FilledButton.styleFrom(minimumSize: const Size(132, 52)),
            ),
          ),
        ],
      ),
    );
  }
}

class _MeasurementStep extends StatelessWidget {
  const _MeasurementStep({
    required this.measurements,
    required this.customerName,
    required this.onBack,
    required this.onContinue,
  });

  final List<MeasurementInput> measurements;
  final String customerName;
  final VoidCallback onBack;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Add Measurements',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        RichText(
          text: TextSpan(
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.onSurfaceVariant),
            children: [
              const TextSpan(
                text: 'Select a template or enter custom measurements for ',
              ),
              TextSpan(
                text: customerName,
                style: const TextStyle(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const TextSpan(text: '.'),
            ],
          ),
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 860;

            return isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: _MeasurementFormColumn(
                          measurements: measurements,
                        ),
                      ),
                      const SizedBox(width: 18),
                      const SizedBox(
                        width: 300,
                        child: _MeasurementAssistColumn(),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _MeasurementFormColumn(measurements: measurements),
                      const SizedBox(height: 18),
                      const _MeasurementAssistColumn(),
                    ],
                  );
          },
        ),
        const SizedBox(height: 22),
        _MeasurementsFooterActions(onBack: onBack, onContinue: onContinue),
      ],
    );
  }
}

class _MeasurementFormColumn extends StatelessWidget {
  const _MeasurementFormColumn({required this.measurements});

  final List<MeasurementInput> measurements;

  @override
  Widget build(BuildContext context) {
    final values = {
      for (final item in measurements) item.label.toLowerCase(): item.value,
    };

    return Column(
      children: [
        const _MeasurementTemplateSelector(),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 640;

            final cards = [
              _MeasurementFormCard(
                title: 'Kameez / قمیض',
                icon: Icons.checkroom_outlined,
                fields: [
                  _MeasurementFieldData(
                    label: 'Length',
                    urduLabel: 'لمبائی',
                    value: values['length'] ?? '42.5',
                  ),
                  _MeasurementFieldData(
                    label: 'Shoulder',
                    urduLabel: 'تیرا',
                    value: values['shoulder'] ?? '18.0',
                  ),
                  _MeasurementFieldData(
                    label: 'Chest',
                    urduLabel: 'چھاتی',
                    value: values['chest'] ?? '24.0',
                  ),
                  _MeasurementFieldData(
                    label: 'Waist',
                    urduLabel: 'کمر',
                    value: values['waist'] ?? '22.5',
                  ),
                  const _MeasurementFieldData(
                    label: 'Hip',
                    urduLabel: 'گھیر',
                    value: '25.0',
                  ),
                  _MeasurementFieldData(
                    label: 'Sleeve',
                    urduLabel: 'بازو',
                    value: values['sleeve'] ?? '24.5',
                  ),
                  const _MeasurementFieldData(
                    label: 'Armhole',
                    urduLabel: 'کندھا',
                    value: '10.0',
                  ),
                  _MeasurementFieldData(
                    label: 'Collar',
                    urduLabel: 'کالر',
                    value: values['neck'] ?? '16.5',
                  ),
                ],
              ),
              const _MeasurementFormCard(
                title: 'Shalwar / شلوار',
                icon: Icons.local_laundry_service_outlined,
                singleColumn: true,
                fields: [
                  _MeasurementFieldData(
                    label: 'Length',
                    urduLabel: 'لمبائی',
                    value: '40.0',
                  ),
                  _MeasurementFieldData(
                    label: 'Waist / Panja',
                    urduLabel: 'نیفہ',
                    value: '26.0',
                  ),
                  _MeasurementFieldData(
                    label: 'Hip',
                    urduLabel: 'گھیر',
                    value: '32.0',
                  ),
                  _MeasurementFieldData(
                    label: 'Thigh',
                    urduLabel: 'ران',
                    value: '15.0',
                  ),
                  _MeasurementFieldData(
                    label: 'Bottom (Pancha)',
                    urduLabel: 'پائنچہ',
                    value: '9.0',
                  ),
                ],
              ),
            ];

            if (!isWide) {
              return Column(
                children: [
                  for (final card in cards) ...[
                    card,
                    if (card != cards.last) const SizedBox(height: 18),
                  ],
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: cards.first),
                const SizedBox(width: 18),
                Expanded(child: cards.last),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _MeasurementTemplateSelector extends StatelessWidget {
  const _MeasurementTemplateSelector();

  @override
  Widget build(BuildContext context) {
    const templates = [
      _MeasurementTemplateData('Adult Male', Icons.person_outline, true),
      _MeasurementTemplateData('Adult Female', Icons.woman_outlined, false),
      _MeasurementTemplateData('Child', Icons.child_care_outlined, false),
      _MeasurementTemplateData('VIP', Icons.star_outline, false),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.analytics_outlined, color: AppColors.primary),
              const SizedBox(width: 10),
              Text(
                'Measurement Template',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 520 ? 4 : 2;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: templates.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 112,
                ),
                itemBuilder: (context, index) {
                  final template = templates[index];
                  return _MeasurementTemplateCard(template: template);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MeasurementTemplateCard extends StatelessWidget {
  const _MeasurementTemplateCard({required this.template});

  final _MeasurementTemplateData template;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: template.selected
            ? AppColors.primary.withValues(alpha: 0.05)
            : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: template.selected
              ? AppColors.primary
              : AppColors.outlineVariant,
          width: template.selected ? 2 : 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: template.selected
                ? AppColors.primary
                : AppColors.surfaceContainer,
            child: Icon(
              template.icon,
              color: template.selected
                  ? Colors.white
                  : AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            template.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.onSurface,
              fontWeight: template.selected ? FontWeight.w900 : FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _MeasurementFormCard extends StatelessWidget {
  const _MeasurementFormCard({
    required this.title,
    required this.icon,
    required this.fields,
    this.singleColumn = false,
  });

  final String title;
  final IconData icon;
  final List<_MeasurementFieldData> fields;
  final bool singleColumn;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'INCHES',
                  style: TextStyle(
                    color: AppColors.onSurfaceVariant,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(color: AppColors.outlineVariant, height: 1),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = singleColumn || constraints.maxWidth < 360
                  ? 1
                  : 2;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: fields.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  mainAxisExtent: 72,
                ),
                itemBuilder: (context, index) {
                  return _MeasurementInputField(data: fields[index]);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _MeasurementInputField extends StatelessWidget {
  const _MeasurementInputField({required this.data});

  final _MeasurementFieldData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                data.label,
                style: const TextStyle(
                  color: AppColors.onSurfaceVariant,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            Text(
              data.urduLabel,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                color: AppColors.onSurfaceVariant,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Expanded(
          child: TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: data.value,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MeasurementAssistColumn extends StatelessWidget {
  const _MeasurementAssistColumn();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: _panelDecoration(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 520;
          final preferences = _StylingPreferencesPanel(compact: compact);
          final notes = const _AdditionalNotesPanel();

          return compact
              ? Column(
                  children: [preferences, const SizedBox(height: 18), notes],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: preferences),
                    const SizedBox(width: 22),
                    Expanded(child: notes),
                  ],
                );
        },
      ),
    );
  }
}

class _StylingPreferencesPanel extends StatelessWidget {
  const _StylingPreferencesPanel({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    const preferences = [
      _PreferenceOption('Side\nPockets', false),
      _PreferenceOption('Front\nPocket', true),
      _PreferenceOption('Double\nStitch', false),
      _PreferenceOption('Hard\nCollar', false),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PreferenceHeader(icon: Icons.tune, title: 'STYLING PREFERENCES'),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: preferences.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: compact ? 1 : 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            mainAxisExtent: 68,
          ),
          itemBuilder: (context, index) {
            return _PreferenceTile(option: preferences[index]);
          },
        ),
      ],
    );
  }
}

class _AdditionalNotesPanel extends StatelessWidget {
  const _AdditionalNotesPanel();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _PreferenceHeader(icon: Icons.notes, title: 'ADDITIONAL NOTES'),
        const SizedBox(height: 14),
        TextField(
          minLines: 4,
          maxLines: 5,
          decoration: InputDecoration(
            hintText:
                'e.g. Loose fit for the trousers, specific button style requested...',
            alignLabelWithHint: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.outlineVariant),
            ),
          ),
        ),
      ],
    );
  }
}

class _PreferenceHeader extends StatelessWidget {
  const _PreferenceHeader({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.onSurfaceVariant),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: AppColors.onSurfaceVariant,
            fontSize: 12,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}

class _PreferenceTile extends StatelessWidget {
  const _PreferenceTile({required this.option});

  final _PreferenceOption option;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(
            option.selected ? Icons.check_box : Icons.check_box_outline_blank,
            color: option.selected
                ? AppColors.primary
                : AppColors.onSurfaceVariant,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              option.label,
              style: const TextStyle(
                color: AppColors.onSurface,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                height: 1.15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PreferenceOption {
  const _PreferenceOption(this.label, this.selected);

  final String label;
  final bool selected;
}

class _MeasurementsFooterActions extends StatelessWidget {
  const _MeasurementsFooterActions({
    required this.onBack,
    required this.onContinue,
  });

  final VoidCallback onBack;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 560;
          final back = OutlinedButton.icon(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back),
            label: const Text('Back to Fabric'),
            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
          );
          final draft = TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              minimumSize: const Size(0, 52),
              textStyle: const TextStyle(fontWeight: FontWeight.w900),
            ),
            child: const Text('Save as Draft'),
          );
          final next = FilledButton.icon(
            onPressed: onContinue,
            iconAlignment: IconAlignment.end,
            icon: const Icon(Icons.arrow_forward),
            label: const Text('Continue to Details'),
            style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                back,
                const SizedBox(height: 10),
                draft,
                const SizedBox(height: 10),
                next,
              ],
            );
          }

          return Row(
            children: [
              Expanded(child: back),
              const Spacer(),
              Expanded(child: draft),
              const SizedBox(width: 12),
              Expanded(flex: 2, child: next),
            ],
          );
        },
      ),
    );
  }
}

class _MeasurementTemplateData {
  const _MeasurementTemplateData(this.label, this.icon, this.selected);

  final String label;
  final IconData icon;
  final bool selected;
}

class _MeasurementFieldData {
  const _MeasurementFieldData({
    required this.label,
    required this.urduLabel,
    required this.value,
  });

  final String label;
  final String urduLabel;
  final String value;
}

class _DetailsStep extends StatelessWidget {
  const _DetailsStep({
    required this.content,
    required this.selectedFabricId,
    required this.fabricPrice,
    required this.onBack,
    required this.onComplete,
  });

  final NewOrderContent content;
  final String selectedFabricId;
  final String fabricPrice;
  final VoidCallback onBack;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Order Details & Finalization',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Review the summary and add specific tailoring instructions to finalize the order.',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: 22),
        _DetailsGlassCard(
          icon: Icons.edit_note,
          title: 'Special Instructions',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tailoring Notes & Fabric Handling'.toUpperCase(),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 10),
              const TextField(
                maxLines: 5,
                decoration: InputDecoration(
                  hintText:
                      'E.g., Contrast stitching on buttons, specific embroidery pattern on cuffs, handle delicate silk with extra care...',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.info_outline,
                    size: 16,
                    color: AppColors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "These notes will be printed on the tailor's job card.",
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _DetailsGlassCard(
          icon: Icons.event_outlined,
          title: 'Order Timeline',
          child: LayoutBuilder(
            builder: (context, constraints) {
              final narrow = constraints.maxWidth < 520;
              final dateField = const TextField(
                decoration: InputDecoration(
                  labelText: 'Requested Delivery Date',
                  prefixIcon: Icon(Icons.calendar_today_outlined),
                  hintText: '2024-06-25',
                ),
              );
              final processingBadge = Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bolt, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text(
                      'Standard Processing',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              );

              return narrow
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        dateField,
                        const SizedBox(height: 12),
                        processingBadge,
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(child: dateField),
                        const SizedBox(width: 16),
                        processingBadge,
                      ],
                    );
            },
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.78),
            borderRadius: BorderRadius.circular(8),
            border: const Border(
              left: BorderSide(color: Color(0xFFF59E0B), width: 4),
            ),
          ),
          child: Row(
            children: [
              const Icon(Icons.priority_high, color: Color(0xFFF59E0B)),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Urgent Order',
                      style: TextStyle(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Priority stitching & express handling (+ Rs. 1,500)',
                      style: TextStyle(color: AppColors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Switch(
                value: false,
                onChanged: (_) {},
                activeThumbColor: AppColors.primary,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onBack,
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back to Measures'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: FilledButton.icon(
                onPressed: onComplete,
                icon: const Icon(Icons.receipt_long_outlined),
                label: const Text('Complete Order & Generate Invoice'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DetailsGlassCard extends StatelessWidget {
  const _DetailsGlassCard({
    required this.icon,
    required this.title,
    required this.child,
  });

  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1D2554).withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(width: 10),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _NewProfileForm extends StatelessWidget {
  const _NewProfileForm();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final narrow = constraints.maxWidth < 620;
          final fields = [
            const TextField(
              decoration: InputDecoration(
                labelText: 'Name',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            const TextField(
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
            ),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Serial Number',
                prefixIcon: Icon(Icons.confirmation_number_outlined),
              ),
            ),
          ];

          if (narrow) {
            return Column(
              children: [
                for (final field in fields) ...[
                  field,
                  if (field != fields.last) const SizedBox(height: 12),
                ],
              ],
            );
          }

          return Row(
            children: [
              for (final field in fields) ...[
                Expanded(child: field),
                if (field != fields.last) const SizedBox(width: 12),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _FabricCard extends StatelessWidget {
  const _FabricCard({
    required this.fabric,
    required this.selected,
    required this.onTap,
  });

  final FabricOption fabric;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFFE1DFFF) : Colors.white,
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
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(fabric.icon, color: AppColors.primary),
                  const Spacer(),
                  if (selected)
                    const Icon(Icons.check_circle, color: AppColors.primary),
                ],
              ),
              const Spacer(),
              Text(
                fabric.name,
                style: const TextStyle(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                fabric.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FabricColorSwatch extends StatelessWidget {
  const _FabricColorSwatch({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final FabricColorOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 112,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: selected ? AppColors.surfaceContainerHigh : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: option.color,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: selected
                  ? const Icon(Icons.check, color: Colors.white, size: 22)
                  : null,
            ),
            const SizedBox(height: 8),
            Text(
              option.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: selected ? AppColors.primary : AppColors.onSurface,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderSummary extends StatelessWidget {
  const _OrderSummary({
    required this.content,
    required this.activeStepIndex,
    required this.selectedFabricId,
    required this.selectedColorIds,
    required this.fabricPrice,
    required this.finalMode,
  });

  final NewOrderContent content;
  final int activeStepIndex;
  final String selectedFabricId;
  final Set<String> selectedColorIds;
  final String fabricPrice;
  final bool finalMode;

  @override
  Widget build(BuildContext context) {
    final fabric = content.fabrics.firstWhere(
      (item) => item.id == selectedFabricId,
    );
    final selectedColors = content.colors
        .where((color) => selectedColorIds.contains(color.id))
        .toList();
    final fabricCost = _parsePrice(fabricPrice);
    final hasFabricSelection = activeStepIndex >= 1;
    final hasMeasurements = activeStepIndex >= 2;
    final total =
        content.baseStitchingPrice +
        (hasFabricSelection ? fabricCost : 0) +
        (hasMeasurements ? content.measurementPrice : 0);

    if (finalMode) {
      return _FinalSummaryCard(
        content: content,
        fabric: fabric,
        fabricPrice: fabricPrice,
        total: total,
      );
    }

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: _panelDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Order Summary',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 14),
              const Divider(color: AppColors.outlineVariant, height: 1),
              const SizedBox(height: 20),
              _SummaryLine(
                label: 'Customer',
                value: '${content.customers.first}\n${content.customerId}',
                multiline: true,
              ),
              _SummaryLine(
                label: 'Type',
                value: 'Pending Selection',
                valueColor: AppColors.primary,
              ),
              _SummaryLine(
                label: 'Fabric',
                value: hasFabricSelection ? fabric.name : 'Not Selected',
              ),
              if (hasFabricSelection && selectedColors.isNotEmpty) ...[
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final color in selectedColors)
                      Chip(
                        avatar: CircleAvatar(backgroundColor: color.color),
                        label: Text(color.name),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLow,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    _SummaryLine(
                      label: 'Base Stitching',
                      value: _money(content.baseStitchingPrice),
                    ),
                    _SummaryLine(
                      label: 'Fabric Price',
                      value: _money(hasFabricSelection ? fabricCost : 0),
                    ),
                    _SummaryLine(
                      label: 'Measurement Price',
                      value: _money(
                        hasMeasurements ? content.measurementPrice : 0,
                      ),
                    ),
                    const Divider(color: AppColors.outlineVariant),
                    _SummaryLine(
                      label: 'Total Payable',
                      value: _money(total),
                      bold: true,
                      valueColor: AppColors.primary,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2DAFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: Color(0xFF8236BE)),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Prices are estimated until design specifications are finalized.',
                        style: TextStyle(
                          color: Color(0xFF8236BE),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.print_outlined),
                      label: const Text('Print'),
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.share_outlined),
                      label: const Text('WhatsApp'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _LastMeasurementsPanel(measurements: content.measurements),
      ],
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({
    required this.label,
    required this.value,
    this.bold = false,
    this.multiline = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool bold;
  final bool multiline;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: multiline
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: AppColors.onSurfaceVariant),
            ),
          ),
          Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              color: valueColor ?? AppColors.onSurface,
              fontWeight: bold ? FontWeight.w900 : FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _FinalSummaryCard extends StatelessWidget {
  const _FinalSummaryCard({
    required this.content,
    required this.fabric,
    required this.fabricPrice,
    required this.total,
  });

  final NewOrderContent content;
  final FabricOption fabric;
  final String fabricPrice;
  final int total;

  @override
  Widget build(BuildContext context) {
    final fabricCost = _parsePrice(fabricPrice);
    final tax = (total * 0.05).round();
    final finalTotal = total + tax;
    final keyMeasurements = content.measurements.take(4).toList();

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.onSurface,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 28,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'FINAL SUMMARY',
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.8,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Order #TF-2094',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'PREMIUM SERVICE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _DarkInfoRow(
                icon: Icons.person_outline,
                title: content.customers.first,
                subtitle: 'CID: 884-9920 | +92 300 1234567',
              ),
              const SizedBox(height: 22),
              const Text(
                'SELECTED FABRIC',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.4,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Icon(fabric.icon, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fabric.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const Text(
                          'Category: Formal Wear',
                          style: TextStyle(color: Colors.white60),
                        ),
                        const Text(
                          'Quantity: 4.5 Meters',
                          style: TextStyle(color: Colors.white60),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'KEY MEASUREMENTS',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.4,
                ),
              ),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: keyMeasurements.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  mainAxisExtent: 48,
                ),
                itemBuilder: (context, index) {
                  final item = keyMeasurements[index];
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.label,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Text(
                          '${item.value}${item.unit}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
              const Divider(color: Colors.white12),
              _DarkPriceLine(
                label: 'Base Stitching',
                value: _money(content.baseStitchingPrice),
              ),
              _DarkPriceLine(
                label: 'Fabric Cost (4.5m)',
                value: _money(fabricCost),
              ),
              _DarkPriceLine(
                label: 'Measurement Price',
                value: _money(content.measurementPrice),
              ),
              _DarkPriceLine(label: 'Tax (5%)', value: _money(tax)),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Expanded(
                    child: Text(
                      'Total Payable',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _money(finalTotal),
                        style: const TextStyle(
                          color: Color(0xFFE1DFFF),
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Text(
                        'Inclusive of all taxes',
                        style: TextStyle(color: Colors.white38, fontSize: 10),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerHigh.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.outlineVariant),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.verified_outlined, color: AppColors.primary),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'TailorFlow Quality Guarantee: Every order undergoes a 3-point quality check before handover.',
                  style: TextStyle(
                    color: AppColors.onSurfaceVariant,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DarkInfoRow extends StatelessWidget {
  const _DarkInfoRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.white.withValues(alpha: 0.10),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DarkPriceLine extends StatelessWidget {
  const _DarkPriceLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: Colors.white70)),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _LastMeasurementsPanel extends StatelessWidget {
  const _LastMeasurementsPanel({required this.measurements});

  final List<MeasurementInput> measurements;

  @override
  Widget build(BuildContext context) {
    final visibleMeasurements = measurements.take(4).toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFD3E4FE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.history, color: AppColors.onSurfaceVariant),
              const SizedBox(width: 10),
              Text(
                'Last Measurements',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: visibleMeasurements.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              mainAxisExtent: 58,
            ),
            itemBuilder: (context, index) {
              final item = visibleMeasurements[index];
              return Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.label,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    Text(
                      '${item.value}${item.unit}',
                      style: const TextStyle(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('View Full History'),
            ),
          ),
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({
    required this.title,
    required this.child,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: _panelDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 20),
          child,
        ],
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

String _customerPhone(int index) {
  final phones = ['+92 300 1234567', '+92 321 9876543', '+92 333 7788990'];
  return phones[index % phones.length];
}

String _initials(String value) {
  final parts = value.trim().split(RegExp(r'\s+'));
  if (parts.isEmpty || parts.first.isEmpty) return 'TF';
  final first = parts.first.characters.first;
  final second = parts.length > 1 ? parts.last.characters.first : '';
  return '$first$second'.toUpperCase();
}

int _parsePrice(String value) {
  return int.tryParse(value.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
}

String _money(int value) {
  return 'Rs. ${value.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (match) => '${match[1]},')}';
}
