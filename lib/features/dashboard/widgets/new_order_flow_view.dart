import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/config/app_content.dart';
import '../../../core/platform/receipt_printer.dart';
import '../../../core/theme/app_colors.dart';

class NewOrderFlowView extends StatelessWidget {
  const NewOrderFlowView({
    super.key,
    required this.content,
    required this.activeStepIndex,
    required this.completedStepIndexes,
    required this.selectedFabricId,
    required this.selectedFabricIds,
    required this.selectedCustomerId,
    required this.selectedColorIds,
    required this.selectedColorIdsByFabric,
    required this.fabricPrice,
    required this.fabricPrices,
    required this.customerSearchQuery,
    required this.showNewCustomerProfile,
    required this.isSavingCustomer,
    required this.urgentOrder,
    required this.urgentCharge,
    required this.orderTotal,
    required this.paymentReceived,
    required this.remainingPayment,
    required this.stylingPreferences,
    required this.customerSearchController,
    required this.newCustomerNameController,
    required this.newCustomerPhoneController,
    required this.newCustomerIdController,
    required this.paymentReceivedController,
    required this.deliveryDateController,
    required this.instructionsController,
    required this.onStepSelected,
    required this.onStepCompleted,
    required this.onCustomerSearchChanged,
    required this.onCustomerSelected,
    required this.onFabricSelected,
    required this.onColorToggled,
    required this.onFabricPriceChanged,
    required this.onMeasurementChanged,
    required this.onPaymentReceivedChanged,
    required this.onDeliveryDateChanged,
    required this.onInstructionsChanged,
    required this.onUrgentOrderChanged,
    required this.onStylingPreferenceToggled,
    required this.onNewCustomerProfileToggled,
    required this.onNewCustomerProfileSaved,
    required this.onOrderCompleted,
  });

  final NewOrderContent content;
  final int activeStepIndex;
  final Set<int> completedStepIndexes;
  final String selectedFabricId;
  final Set<String> selectedFabricIds;
  final String? selectedCustomerId;
  final Set<String> selectedColorIds;
  final Map<String, Set<String>> selectedColorIdsByFabric;
  final String fabricPrice;
  final Map<String, String> fabricPrices;
  final String customerSearchQuery;
  final bool showNewCustomerProfile;
  final bool isSavingCustomer;
  final bool urgentOrder;
  final int urgentCharge;
  final int orderTotal;
  final int paymentReceived;
  final int remainingPayment;
  final Map<String, bool> stylingPreferences;
  final TextEditingController customerSearchController;
  final TextEditingController newCustomerNameController;
  final TextEditingController newCustomerPhoneController;
  final TextEditingController newCustomerIdController;
  final TextEditingController paymentReceivedController;
  final TextEditingController deliveryDateController;
  final TextEditingController instructionsController;
  final ValueChanged<int> onStepSelected;
  final ValueChanged<int> onStepCompleted;
  final ValueChanged<String> onCustomerSearchChanged;
  final ValueChanged<String> onCustomerSelected;
  final ValueChanged<String> onFabricSelected;
  final ValueChanged<String> onColorToggled;
  final ValueChanged<String> onFabricPriceChanged;
  final void Function(String label, String value) onMeasurementChanged;
  final ValueChanged<String> onPaymentReceivedChanged;
  final ValueChanged<String> onDeliveryDateChanged;
  final ValueChanged<String> onInstructionsChanged;
  final ValueChanged<bool> onUrgentOrderChanged;
  final ValueChanged<String> onStylingPreferenceToggled;
  final VoidCallback onNewCustomerProfileToggled;
  final Future<void> Function() onNewCustomerProfileSaved;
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
                      selectedFabricIds: selectedFabricIds,
                      selectedCustomerId: selectedCustomerId,
                      selectedColorIds: selectedColorIds,
                      selectedColorIdsByFabric: selectedColorIdsByFabric,
                      fabricPrice: fabricPrice,
                      fabricPrices: fabricPrices,
                      customerSearchQuery: customerSearchQuery,
                      showNewCustomerProfile: showNewCustomerProfile,
                      isSavingCustomer: isSavingCustomer,
                      urgentOrder: urgentOrder,
                      urgentCharge: urgentCharge,
                      orderTotal: orderTotal,
                      paymentReceived: paymentReceived,
                      remainingPayment: remainingPayment,
                      stylingPreferences: stylingPreferences,
                      customerSearchController: customerSearchController,
                      newCustomerNameController: newCustomerNameController,
                      newCustomerPhoneController: newCustomerPhoneController,
                      newCustomerIdController: newCustomerIdController,
                      paymentReceivedController: paymentReceivedController,
                      deliveryDateController: deliveryDateController,
                      instructionsController: instructionsController,
                      onStepSelected: onStepSelected,
                      onStepCompleted: onStepCompleted,
                      onCustomerSearchChanged: onCustomerSearchChanged,
                      onCustomerSelected: onCustomerSelected,
                      onFabricSelected: onFabricSelected,
                      onColorToggled: onColorToggled,
                      onFabricPriceChanged: onFabricPriceChanged,
                      onMeasurementChanged: onMeasurementChanged,
                      onPaymentReceivedChanged: onPaymentReceivedChanged,
                      onDeliveryDateChanged: onDeliveryDateChanged,
                      onInstructionsChanged: onInstructionsChanged,
                      onUrgentOrderChanged: onUrgentOrderChanged,
                      onStylingPreferenceToggled: onStylingPreferenceToggled,
                      onNewCustomerProfileToggled: onNewCustomerProfileToggled,
                      onNewCustomerProfileSaved: onNewCustomerProfileSaved,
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
                      selectedFabricIds: selectedFabricIds,
                      selectedColorIdsByFabric: selectedColorIdsByFabric,
                      fabricPrices: fabricPrices,
                      urgentCharge: urgentCharge,
                      orderTotal: orderTotal,
                      paymentReceived: paymentReceived,
                      remainingPayment: remainingPayment,
                      deliveryDate: deliveryDateController.text.trim(),
                      instructions: instructionsController.text.trim(),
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
                    selectedFabricIds: selectedFabricIds,
                    selectedCustomerId: selectedCustomerId,
                    selectedColorIds: selectedColorIds,
                    selectedColorIdsByFabric: selectedColorIdsByFabric,
                    fabricPrice: fabricPrice,
                    fabricPrices: fabricPrices,
                    customerSearchQuery: customerSearchQuery,
                    showNewCustomerProfile: showNewCustomerProfile,
                    isSavingCustomer: isSavingCustomer,
                    urgentOrder: urgentOrder,
                    urgentCharge: urgentCharge,
                    orderTotal: orderTotal,
                    paymentReceived: paymentReceived,
                    remainingPayment: remainingPayment,
                    stylingPreferences: stylingPreferences,
                    customerSearchController: customerSearchController,
                    newCustomerNameController: newCustomerNameController,
                    newCustomerPhoneController: newCustomerPhoneController,
                    newCustomerIdController: newCustomerIdController,
                    paymentReceivedController: paymentReceivedController,
                    deliveryDateController: deliveryDateController,
                    instructionsController: instructionsController,
                    onStepSelected: onStepSelected,
                    onStepCompleted: onStepCompleted,
                    onCustomerSearchChanged: onCustomerSearchChanged,
                    onCustomerSelected: onCustomerSelected,
                    onFabricSelected: onFabricSelected,
                    onColorToggled: onColorToggled,
                    onFabricPriceChanged: onFabricPriceChanged,
                    onMeasurementChanged: onMeasurementChanged,
                    onPaymentReceivedChanged: onPaymentReceivedChanged,
                    onDeliveryDateChanged: onDeliveryDateChanged,
                    onInstructionsChanged: onInstructionsChanged,
                    onUrgentOrderChanged: onUrgentOrderChanged,
                    onStylingPreferenceToggled: onStylingPreferenceToggled,
                    onNewCustomerProfileToggled: onNewCustomerProfileToggled,
                    onNewCustomerProfileSaved: onNewCustomerProfileSaved,
                    onOrderCompleted: onOrderCompleted,
                  ),
                  const SizedBox(height: 18),
                  _OrderSummary(
                    content: content,
                    activeStepIndex: activeStepIndex,
                    selectedFabricId: selectedFabricId,
                    selectedFabricIds: selectedFabricIds,
                    selectedColorIdsByFabric: selectedColorIdsByFabric,
                    fabricPrices: fabricPrices,
                    urgentCharge: urgentCharge,
                    orderTotal: orderTotal,
                    paymentReceived: paymentReceived,
                    remainingPayment: remainingPayment,
                    deliveryDate: deliveryDateController.text.trim(),
                    instructions: instructionsController.text.trim(),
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
    required this.selectedFabricIds,
    required this.selectedCustomerId,
    required this.selectedColorIds,
    required this.selectedColorIdsByFabric,
    required this.fabricPrice,
    required this.fabricPrices,
    required this.customerSearchQuery,
    required this.showNewCustomerProfile,
    required this.isSavingCustomer,
    required this.urgentOrder,
    required this.urgentCharge,
    required this.orderTotal,
    required this.paymentReceived,
    required this.remainingPayment,
    required this.stylingPreferences,
    required this.customerSearchController,
    required this.newCustomerNameController,
    required this.newCustomerPhoneController,
    required this.newCustomerIdController,
    required this.paymentReceivedController,
    required this.deliveryDateController,
    required this.instructionsController,
    required this.onStepSelected,
    required this.onStepCompleted,
    required this.onCustomerSearchChanged,
    required this.onCustomerSelected,
    required this.onFabricSelected,
    required this.onColorToggled,
    required this.onFabricPriceChanged,
    required this.onMeasurementChanged,
    required this.onPaymentReceivedChanged,
    required this.onDeliveryDateChanged,
    required this.onInstructionsChanged,
    required this.onUrgentOrderChanged,
    required this.onStylingPreferenceToggled,
    required this.onNewCustomerProfileToggled,
    required this.onNewCustomerProfileSaved,
    required this.onOrderCompleted,
  });

  final NewOrderContent content;
  final int activeStepIndex;
  final Set<int> completedStepIndexes;
  final String selectedFabricId;
  final Set<String> selectedFabricIds;
  final String? selectedCustomerId;
  final Set<String> selectedColorIds;
  final Map<String, Set<String>> selectedColorIdsByFabric;
  final String fabricPrice;
  final Map<String, String> fabricPrices;
  final String customerSearchQuery;
  final bool showNewCustomerProfile;
  final bool isSavingCustomer;
  final bool urgentOrder;
  final int urgentCharge;
  final int orderTotal;
  final int paymentReceived;
  final int remainingPayment;
  final Map<String, bool> stylingPreferences;
  final TextEditingController customerSearchController;
  final TextEditingController newCustomerNameController;
  final TextEditingController newCustomerPhoneController;
  final TextEditingController newCustomerIdController;
  final TextEditingController paymentReceivedController;
  final TextEditingController deliveryDateController;
  final TextEditingController instructionsController;
  final ValueChanged<int> onStepSelected;
  final ValueChanged<int> onStepCompleted;
  final ValueChanged<String> onCustomerSearchChanged;
  final ValueChanged<String> onCustomerSelected;
  final ValueChanged<String> onFabricSelected;
  final ValueChanged<String> onColorToggled;
  final ValueChanged<String> onFabricPriceChanged;
  final void Function(String label, String value) onMeasurementChanged;
  final ValueChanged<String> onPaymentReceivedChanged;
  final ValueChanged<String> onDeliveryDateChanged;
  final ValueChanged<String> onInstructionsChanged;
  final ValueChanged<bool> onUrgentOrderChanged;
  final ValueChanged<String> onStylingPreferenceToggled;
  final VoidCallback onNewCustomerProfileToggled;
  final Future<void> Function() onNewCustomerProfileSaved;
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
            selectedFabricIds: selectedFabricIds,
            selectedCustomerId: selectedCustomerId,
            selectedColorIds: selectedColorIds,
            selectedColorIdsByFabric: selectedColorIdsByFabric,
            fabricPrice: fabricPrice,
            fabricPrices: fabricPrices,
            customerSearchQuery: customerSearchQuery,
            showNewCustomerProfile: showNewCustomerProfile,
            isSavingCustomer: isSavingCustomer,
            urgentOrder: urgentOrder,
            urgentCharge: urgentCharge,
            orderTotal: orderTotal,
            paymentReceived: paymentReceived,
            remainingPayment: remainingPayment,
            stylingPreferences: stylingPreferences,
            customerSearchController: customerSearchController,
            newCustomerNameController: newCustomerNameController,
            newCustomerPhoneController: newCustomerPhoneController,
            newCustomerIdController: newCustomerIdController,
            paymentReceivedController: paymentReceivedController,
            deliveryDateController: deliveryDateController,
            instructionsController: instructionsController,
            onStepSelected: onStepSelected,
            onStepCompleted: onStepCompleted,
            onCustomerSearchChanged: onCustomerSearchChanged,
            onCustomerSelected: onCustomerSelected,
            onFabricSelected: onFabricSelected,
            onColorToggled: onColorToggled,
            onFabricPriceChanged: onFabricPriceChanged,
            onMeasurementChanged: onMeasurementChanged,
            onPaymentReceivedChanged: onPaymentReceivedChanged,
            onDeliveryDateChanged: onDeliveryDateChanged,
            onInstructionsChanged: onInstructionsChanged,
            onUrgentOrderChanged: onUrgentOrderChanged,
            onStylingPreferenceToggled: onStylingPreferenceToggled,
            onNewCustomerProfileToggled: onNewCustomerProfileToggled,
            onNewCustomerProfileSaved: onNewCustomerProfileSaved,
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
    required this.selectedFabricIds,
    required this.selectedCustomerId,
    required this.selectedColorIds,
    required this.selectedColorIdsByFabric,
    required this.fabricPrice,
    required this.fabricPrices,
    required this.customerSearchQuery,
    required this.showNewCustomerProfile,
    required this.isSavingCustomer,
    required this.urgentOrder,
    required this.urgentCharge,
    required this.orderTotal,
    required this.paymentReceived,
    required this.remainingPayment,
    required this.stylingPreferences,
    required this.customerSearchController,
    required this.newCustomerNameController,
    required this.newCustomerPhoneController,
    required this.newCustomerIdController,
    required this.paymentReceivedController,
    required this.deliveryDateController,
    required this.instructionsController,
    required this.onStepSelected,
    required this.onStepCompleted,
    required this.onCustomerSearchChanged,
    required this.onCustomerSelected,
    required this.onFabricSelected,
    required this.onColorToggled,
    required this.onFabricPriceChanged,
    required this.onMeasurementChanged,
    required this.onPaymentReceivedChanged,
    required this.onDeliveryDateChanged,
    required this.onInstructionsChanged,
    required this.onUrgentOrderChanged,
    required this.onStylingPreferenceToggled,
    required this.onNewCustomerProfileToggled,
    required this.onNewCustomerProfileSaved,
    required this.onOrderCompleted,
  });

  final NewOrderContent content;
  final int activeStepIndex;
  final String selectedFabricId;
  final Set<String> selectedFabricIds;
  final String? selectedCustomerId;
  final Set<String> selectedColorIds;
  final Map<String, Set<String>> selectedColorIdsByFabric;
  final String fabricPrice;
  final Map<String, String> fabricPrices;
  final String customerSearchQuery;
  final bool showNewCustomerProfile;
  final bool isSavingCustomer;
  final bool urgentOrder;
  final int urgentCharge;
  final int orderTotal;
  final int paymentReceived;
  final int remainingPayment;
  final Map<String, bool> stylingPreferences;
  final TextEditingController customerSearchController;
  final TextEditingController newCustomerNameController;
  final TextEditingController newCustomerPhoneController;
  final TextEditingController newCustomerIdController;
  final TextEditingController paymentReceivedController;
  final TextEditingController deliveryDateController;
  final TextEditingController instructionsController;
  final ValueChanged<int> onStepSelected;
  final ValueChanged<int> onStepCompleted;
  final ValueChanged<String> onCustomerSearchChanged;
  final ValueChanged<String> onCustomerSelected;
  final ValueChanged<String> onFabricSelected;
  final ValueChanged<String> onColorToggled;
  final ValueChanged<String> onFabricPriceChanged;
  final void Function(String label, String value) onMeasurementChanged;
  final ValueChanged<String> onPaymentReceivedChanged;
  final ValueChanged<String> onDeliveryDateChanged;
  final ValueChanged<String> onInstructionsChanged;
  final ValueChanged<bool> onUrgentOrderChanged;
  final ValueChanged<String> onStylingPreferenceToggled;
  final VoidCallback onNewCustomerProfileToggled;
  final Future<void> Function() onNewCustomerProfileSaved;
  final VoidCallback onOrderCompleted;

  @override
  Widget build(BuildContext context) {
    return switch (activeStepIndex) {
      0 => _CustomerStep(
        content: content,
        selectedCustomerId: selectedCustomerId,
        customerSearchQuery: customerSearchQuery,
        showNewCustomerProfile: showNewCustomerProfile,
        isSavingCustomer: isSavingCustomer,
        customerSearchController: customerSearchController,
        newCustomerNameController: newCustomerNameController,
        newCustomerPhoneController: newCustomerPhoneController,
        newCustomerIdController: newCustomerIdController,
        onCustomerSearchChanged: onCustomerSearchChanged,
        onCustomerSelected: onCustomerSelected,
        onNewCustomerProfileToggled: onNewCustomerProfileToggled,
        onNewCustomerProfileSaved: onNewCustomerProfileSaved,
        onContinue: () {
          onStepCompleted(0);
          onStepSelected(1);
        },
      ),
      1 => _FabricStep(
        fabrics: content.fabrics,
        colors: content.colors,
        selectedFabricId: selectedFabricId,
        selectedFabricIds: selectedFabricIds,
        selectedColorIds: selectedColorIds,
        selectedColorIdsByFabric: selectedColorIdsByFabric,
        fabricPrice: fabricPrice,
        fabricPrices: fabricPrices,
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
        customerName: _selectedCustomerName(content),
        stylingPreferences: stylingPreferences,
        onMeasurementChanged: onMeasurementChanged,
        onStylingPreferenceToggled: onStylingPreferenceToggled,
        onBack: () => onStepSelected(1),
        onContinue: () {
          onStepCompleted(2);
          onStepSelected(3);
        },
      ),
      _ => _DetailsStep(
        content: content,
        urgentOrder: urgentOrder,
        urgentCharge: urgentCharge,
        orderTotal: orderTotal,
        paymentReceived: paymentReceived,
        remainingPayment: remainingPayment,
        paymentReceivedController: paymentReceivedController,
        deliveryDateController: deliveryDateController,
        instructionsController: instructionsController,
        onPaymentReceivedChanged: onPaymentReceivedChanged,
        onDeliveryDateChanged: onDeliveryDateChanged,
        onInstructionsChanged: onInstructionsChanged,
        onUrgentOrderChanged: onUrgentOrderChanged,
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
    required this.selectedCustomerId,
    required this.customerSearchQuery,
    required this.showNewCustomerProfile,
    required this.isSavingCustomer,
    required this.customerSearchController,
    required this.newCustomerNameController,
    required this.newCustomerPhoneController,
    required this.newCustomerIdController,
    required this.onCustomerSearchChanged,
    required this.onCustomerSelected,
    required this.onNewCustomerProfileToggled,
    required this.onNewCustomerProfileSaved,
    required this.onContinue,
  });

  final NewOrderContent content;
  final String? selectedCustomerId;
  final String customerSearchQuery;
  final bool showNewCustomerProfile;
  final bool isSavingCustomer;
  final TextEditingController customerSearchController;
  final TextEditingController newCustomerNameController;
  final TextEditingController newCustomerPhoneController;
  final TextEditingController newCustomerIdController;
  final ValueChanged<String> onCustomerSearchChanged;
  final ValueChanged<String> onCustomerSelected;
  final VoidCallback onNewCustomerProfileToggled;
  final Future<void> Function() onNewCustomerProfileSaved;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final canContinue = selectedCustomerId != null;

    return Column(
      children: [
        _Panel(
          title: 'Search Customer',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ExpandableCustomerSearch(
                controller: customerSearchController,
                onChanged: onCustomerSearchChanged,
                query: customerSearchQuery,
              ),
              const SizedBox(height: 18),
              if (customerSearchQuery.trim().isNotEmpty)
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 650 ? 2 : 1;
                    final visibleCustomers = content.customerRecords
                        .take(6)
                        .toList();

                    if (visibleCustomers.isEmpty) {
                      return const Text(
                        'No matching customer found. Create a new customer below.',
                        style: TextStyle(color: AppColors.onSurfaceVariant),
                      );
                    }

                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: visibleCustomers.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: columns,
                        mainAxisSpacing: 14,
                        crossAxisSpacing: 14,
                        mainAxisExtent: 112,
                      ),
                      itemBuilder: (context, index) {
                        final customer = visibleCustomers[index];
                        return _CustomerCard(
                          customer: customer,
                          selected:
                              customer.customerId ==
                              (selectedCustomerId ??
                                  visibleCustomers.first.customerId),
                          onTap: () => onCustomerSelected(customer.customerId),
                        );
                      },
                    );
                  },
                ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        _Panel(
          title: 'Create Customer',
          child: _NewProfileForm(
            nameController: newCustomerNameController,
            phoneController: newCustomerPhoneController,
            customerIdController: newCustomerIdController,
            isSaving: isSavingCustomer,
            onSaved: onNewCustomerProfileSaved,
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
              onPressed: canContinue ? onContinue : null,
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
    required this.customer,
    required this.selected,
    required this.onTap,
  });

  final CustomerRecord customer;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final measurementSummary = _measurementSummary(customer.measurements);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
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
                _initials(customer.name),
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
                    customer.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${customer.customerId} | ${customer.phone}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  if (measurementSummary.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(
                      'Last measurement: $measurementSummary',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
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
      ),
    );
  }
}

class _ExpandableCustomerSearch extends StatefulWidget {
  const _ExpandableCustomerSearch({
    required this.controller,
    required this.query,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String query;
  final ValueChanged<String> onChanged;

  @override
  State<_ExpandableCustomerSearch> createState() =>
      _ExpandableCustomerSearchState();
}

class _ExpandableCustomerSearchState extends State<_ExpandableCustomerSearch> {
  late bool _open = widget.query.trim().isNotEmpty;

  @override
  void didUpdateWidget(covariant _ExpandableCustomerSearch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.query.trim().isNotEmpty && !_open) {
      _open = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_open) {
      return OutlinedButton.icon(
        onPressed: () => setState(() => _open = true),
        icon: const Icon(Icons.manage_search),
        label: const Text('Search Customer'),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          alignment: Alignment.centerLeft,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      );
    }

    return TextField(
      controller: widget.controller,
      autofocus: true,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        hintText: 'Search by name, phone or ID...',
        prefixIcon: const Icon(Icons.manage_search),
        suffixIcon: IconButton(
          tooltip: 'Close search',
          onPressed: () {
            widget.onChanged('');
            setState(() => _open = false);
          },
          icon: const Icon(Icons.close),
        ),
      ),
    );
  }
}

class _FabricStep extends StatelessWidget {
  const _FabricStep({
    required this.fabrics,
    required this.colors,
    required this.selectedFabricId,
    required this.selectedFabricIds,
    required this.selectedColorIds,
    required this.selectedColorIdsByFabric,
    required this.fabricPrice,
    required this.fabricPrices,
    required this.onFabricSelected,
    required this.onColorToggled,
    required this.onFabricPriceChanged,
    required this.onContinue,
  });

  final List<FabricOption> fabrics;
  final List<FabricColorOption> colors;
  final String selectedFabricId;
  final Set<String> selectedFabricIds;
  final Set<String> selectedColorIds;
  final Map<String, Set<String>> selectedColorIdsByFabric;
  final String fabricPrice;
  final Map<String, String> fabricPrices;
  final ValueChanged<String> onFabricSelected;
  final ValueChanged<String> onColorToggled;
  final ValueChanged<String> onFabricPriceChanged;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      title: 'Fabric & Colors',
      subtitle:
          'Select fabric categories, enter each category price, then choose colors for the active category.',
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
                    selected: selectedFabricIds.contains(fabric.id),
                    active: fabric.id == selectedFabricId,
                    colorCount:
                        selectedColorIdsByFabric[fabric.id]?.length ?? 0,
                    price: fabricPrices[fabric.id] ?? '0',
                    onTap: () => onFabricSelected(fabric.id),
                  );
                },
              );
            },
          ),
          const SizedBox(height: 16),
          TextField(
            key: ValueKey(selectedFabricId),
            keyboardType: TextInputType.number,
            onChanged: onFabricPriceChanged,
            decoration: InputDecoration(
              labelText: 'Fabric Price',
              helperText:
                  'For ${_fabricName(fabrics, selectedFabricId)} per cloth',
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
    required this.stylingPreferences,
    required this.onMeasurementChanged,
    required this.onStylingPreferenceToggled,
    required this.onBack,
    required this.onContinue,
  });

  final List<MeasurementInput> measurements;
  final String customerName;
  final Map<String, bool> stylingPreferences;
  final void Function(String label, String value) onMeasurementChanged;
  final ValueChanged<String> onStylingPreferenceToggled;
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
                          onMeasurementChanged: onMeasurementChanged,
                        ),
                      ),
                      const SizedBox(width: 18),
                      SizedBox(
                        width: 300,
                        child: _MeasurementAssistColumn(
                          stylingPreferences: stylingPreferences,
                          onStylingPreferenceToggled:
                              onStylingPreferenceToggled,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _MeasurementFormColumn(
                        measurements: measurements,
                        onMeasurementChanged: onMeasurementChanged,
                      ),
                      const SizedBox(height: 18),
                      _MeasurementAssistColumn(
                        stylingPreferences: stylingPreferences,
                        onStylingPreferenceToggled: onStylingPreferenceToggled,
                      ),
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
  const _MeasurementFormColumn({
    required this.measurements,
    required this.onMeasurementChanged,
  });

  final List<MeasurementInput> measurements;
  final void Function(String label, String value) onMeasurementChanged;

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
                onMeasurementChanged: onMeasurementChanged,
                fields: [
                  _MeasurementFieldData(
                    label: 'Length',
                    urduLabel: 'لمبائی',
                    value: values['length'] ?? '',
                  ),
                  _MeasurementFieldData(
                    label: 'Shoulder',
                    urduLabel: 'تیرا',
                    value: values['shoulder'] ?? '',
                  ),
                  _MeasurementFieldData(
                    label: 'Chest',
                    urduLabel: 'چھاتی',
                    value: values['chest'] ?? '',
                  ),
                  _MeasurementFieldData(
                    label: 'Waist',
                    urduLabel: 'کمر',
                    value: values['waist'] ?? '',
                  ),
                  _MeasurementFieldData(
                    label: 'Hip',
                    urduLabel: 'گھیر',
                    value: values['hip'] ?? '',
                  ),
                  _MeasurementFieldData(
                    label: 'Sleeve',
                    urduLabel: 'بازو',
                    value: values['sleeve'] ?? '',
                  ),
                  _MeasurementFieldData(
                    label: 'Armhole',
                    urduLabel: 'کندھا',
                    value: values['armhole'] ?? '',
                  ),
                  _MeasurementFieldData(
                    label: 'Collar',
                    urduLabel: 'کالر',
                    value: values['collar'] ?? values['neck'] ?? '',
                  ),
                ],
              ),
              _MeasurementFormCard(
                title: 'Shalwar / شلوار',
                icon: Icons.local_laundry_service_outlined,
                singleColumn: true,
                onMeasurementChanged: onMeasurementChanged,
                fields: [
                  _MeasurementFieldData(
                    label: 'Length',
                    storageKey: 'Shalwar Length',
                    urduLabel: 'لمبائی',
                    value: values['shalwar length'] ?? '',
                  ),
                  _MeasurementFieldData(
                    label: 'Waist / Panja',
                    urduLabel: 'نیفہ',
                    value: values['waist / panja'] ?? '',
                  ),
                  _MeasurementFieldData(
                    label: 'Hip',
                    storageKey: 'Shalwar Hip',
                    urduLabel: 'گھیر',
                    value: values['shalwar hip'] ?? '',
                  ),
                  _MeasurementFieldData(
                    label: 'Thigh',
                    urduLabel: 'ران',
                    value: values['thigh'] ?? '',
                  ),
                  _MeasurementFieldData(
                    label: 'Bottom (Pancha)',
                    urduLabel: 'پائنچہ',
                    value: values['bottom (pancha)'] ?? '',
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
      _MeasurementTemplateData('Child', Icons.child_care_outlined, false),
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
    required this.onMeasurementChanged,
    this.singleColumn = false,
  });

  final String title;
  final IconData icon;
  final List<_MeasurementFieldData> fields;
  final void Function(String label, String value) onMeasurementChanged;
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
                  return _MeasurementInputField(
                    data: fields[index],
                    onMeasurementChanged: onMeasurementChanged,
                  );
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
  const _MeasurementInputField({
    required this.data,
    required this.onMeasurementChanged,
  });

  final _MeasurementFieldData data;
  final void Function(String label, String value) onMeasurementChanged;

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
          child: TextFormField(
            key: ValueKey('${data.key}-${data.value}'),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
            ],
            initialValue: data.value,
            onChanged: (value) => onMeasurementChanged(data.key, value),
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
  const _MeasurementAssistColumn({
    required this.stylingPreferences,
    required this.onStylingPreferenceToggled,
  });

  final Map<String, bool> stylingPreferences;
  final ValueChanged<String> onStylingPreferenceToggled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: _panelDecoration(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 520;
          final preferences = _StylingPreferencesPanel(
            compact: compact,
            stylingPreferences: stylingPreferences,
            onStylingPreferenceToggled: onStylingPreferenceToggled,
          );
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
  const _StylingPreferencesPanel({
    required this.compact,
    required this.stylingPreferences,
    required this.onStylingPreferenceToggled,
  });

  final bool compact;
  final Map<String, bool> stylingPreferences;
  final ValueChanged<String> onStylingPreferenceToggled;

  @override
  Widget build(BuildContext context) {
    final preferences = [
      for (final entry in stylingPreferences.entries)
        _PreferenceOption(entry.key, entry.value),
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
            return _PreferenceTile(
              option: preferences[index],
              onTap: () => onStylingPreferenceToggled(preferences[index].label),
            );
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
  const _PreferenceTile({required this.option, required this.onTap});

  final _PreferenceOption option;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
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
                option.label.replaceAll(' ', '\n'),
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
    this.storageKey,
  });

  final String label;
  final String urduLabel;
  final String value;
  final String? storageKey;

  String get key => storageKey ?? label;
}

class _DetailsStep extends StatelessWidget {
  const _DetailsStep({
    required this.content,
    required this.urgentOrder,
    required this.urgentCharge,
    required this.orderTotal,
    required this.paymentReceived,
    required this.remainingPayment,
    required this.paymentReceivedController,
    required this.deliveryDateController,
    required this.instructionsController,
    required this.onPaymentReceivedChanged,
    required this.onDeliveryDateChanged,
    required this.onInstructionsChanged,
    required this.onUrgentOrderChanged,
    required this.onBack,
    required this.onComplete,
  });

  final NewOrderContent content;
  final bool urgentOrder;
  final int urgentCharge;
  final int orderTotal;
  final int paymentReceived;
  final int remainingPayment;
  final TextEditingController paymentReceivedController;
  final TextEditingController deliveryDateController;
  final TextEditingController instructionsController;
  final ValueChanged<String> onPaymentReceivedChanged;
  final ValueChanged<String> onDeliveryDateChanged;
  final ValueChanged<String> onInstructionsChanged;
  final ValueChanged<bool> onUrgentOrderChanged;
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
              TextField(
                controller: instructionsController,
                onChanged: onInstructionsChanged,
                maxLines: 5,
                decoration: const InputDecoration(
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
              Future<void> pickDeliveryDate() async {
                final now = DateTime.now();
                final current = DateTime.tryParse(
                  deliveryDateController.text.trim(),
                );
                final picked = await showDatePicker(
                  context: context,
                  initialDate: current ?? now,
                  firstDate: DateTime(now.year - 1),
                  lastDate: DateTime(now.year + 5),
                );
                if (picked == null) return;

                final value = _receiptDate(picked);
                deliveryDateController.text = value;
                onDeliveryDateChanged(value);
              }

              final dateField = TextField(
                controller: deliveryDateController,
                readOnly: true,
                onTap: pickDeliveryDate,
                decoration: const InputDecoration(
                  labelText: 'Requested Delivery Date',
                  prefixIcon: Icon(Icons.calendar_today_outlined),
                  suffixIcon: Icon(Icons.expand_more),
                  hintText: 'Select delivery date',
                ),
              );
              final processingBadge = urgentOrder
                  ? Container(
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
                            'Urgent Processing',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    )
                  : null;

              final timelineChildren = <Widget>[
                dateField,
                if (processingBadge != null) ...[
                  SizedBox(height: narrow ? 12 : 0, width: narrow ? 0 : 16),
                  processingBadge,
                ],
              ];

              return narrow
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: timelineChildren,
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(child: dateField),
                        if (processingBadge != null) ...[
                          const SizedBox(width: 16),
                          processingBadge,
                        ],
                      ],
                    );
            },
          ),
        ),
        const SizedBox(height: 18),
        _DetailsGlassCard(
          icon: Icons.payments_outlined,
          title: 'Payment',
          child: LayoutBuilder(
            builder: (context, constraints) {
              final narrow = constraints.maxWidth < 620;
              final paymentField = TextField(
                controller: paymentReceivedController,
                keyboardType: TextInputType.number,
                onChanged: onPaymentReceivedChanged,
                decoration: const InputDecoration(
                  labelText: 'Payment Received',
                  prefixText: 'Rs. ',
                  prefixIcon: Icon(Icons.account_balance_wallet_outlined),
                ),
              );
              final summary = _PaymentSummary(
                total: orderTotal,
                paid: paymentReceived,
                remaining: remainingPayment,
              );

              return narrow
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        paymentField,
                        const SizedBox(height: 14),
                        summary,
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: paymentField),
                        const SizedBox(width: 16),
                        Expanded(child: summary),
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Urgent Order',
                      style: TextStyle(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Priority stitching & express handling (+ ${_money(urgentCharge == 0 ? 400 : urgentCharge)})',
                      style: const TextStyle(color: AppColors.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Switch(
                value: urgentOrder,
                onChanged: onUrgentOrderChanged,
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

class _PrintShareActions extends StatelessWidget {
  const _PrintShareActions({
    required this.content,
    required this.fabricLineItems,
    required this.fabricCost,
    required this.orderTotal,
    required this.paymentReceived,
    required this.remainingPayment,
    required this.urgentCharge,
    required this.deliveryDate,
    required this.instructions,
  });

  final NewOrderContent content;
  final List<_FabricLineItem> fabricLineItems;
  final int fabricCost;
  final int orderTotal;
  final int paymentReceived;
  final int remainingPayment;
  final int urgentCharge;
  final String deliveryDate;
  final String instructions;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 520;
        final printButton = FilledButton.icon(
          onPressed: () {
            printReceiptHtml(
              _receiptHtml(
                content: content,
                fabricLineItems: fabricLineItems,
                fabricCost: fabricCost,
                orderTotal: orderTotal,
                paymentReceived: paymentReceived,
                remainingPayment: remainingPayment,
                urgentCharge: urgentCharge,
                deliveryDate: deliveryDate,
                instructions: instructions,
              ),
            );
          },
          icon: const Icon(Icons.print_outlined),
          label: const Text('Print Receipt'),
          style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
        );
        final shareButton = OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.share_outlined),
          label: const Text('Share'),
          style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
        );

        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [printButton, const SizedBox(height: 10), shareButton],
          );
        }

        return Row(
          children: [
            Expanded(child: printButton),
            const SizedBox(width: 12),
            Expanded(child: shareButton),
          ],
        );
      },
    );
  }
}

class _PaymentSummary extends StatelessWidget {
  const _PaymentSummary({
    required this.total,
    required this.paid,
    required this.remaining,
  });

  final int total;
  final int paid;
  final int remaining;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceLow,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          _SummaryLine(label: 'Total Payable', value: _money(total)),
          _SummaryLine(label: 'Payment', value: _money(paid)),
          _SummaryLine(
            label: 'Remaining',
            value: _money(remaining),
            bold: true,
            valueColor: remaining == 0 ? AppColors.success : AppColors.error,
          ),
        ],
      ),
    );
  }
}

class _NewProfileForm extends StatelessWidget {
  const _NewProfileForm({
    required this.nameController,
    required this.phoneController,
    required this.customerIdController,
    required this.isSaving,
    required this.onSaved,
  });

  final TextEditingController nameController;
  final TextEditingController phoneController;
  final TextEditingController customerIdController;
  final bool isSaving;
  final Future<void> Function() onSaved;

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
            TextField(
              controller: nameController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Name',
                prefixIcon: Icon(Icons.person_outline),
              ),
            ),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
            ),
            TextField(
              controller: customerIdController,
              readOnly: true,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(
                labelText: 'Serial Number',
                prefixIcon: Icon(Icons.confirmation_number_outlined),
              ),
            ),
          ];

          if (narrow) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final field in fields) ...[
                  field,
                  if (field != fields.last) const SizedBox(height: 12),
                ],
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: isSaving ? null : onSaved,
                  icon: isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(isSaving ? 'Saving...' : 'Save Profile'),
                ),
              ],
            );
          }

          return Row(
            children: [
              for (final field in fields) ...[
                Expanded(child: field),
                if (field != fields.last) const SizedBox(width: 12),
              ],
              const SizedBox(width: 12),
              SizedBox(
                width: 118,
                child: FilledButton.icon(
                  onPressed: isSaving ? null : onSaved,
                  icon: isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(isSaving ? 'Saving...' : 'Save'),
                ),
              ),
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
    required this.active,
    required this.colorCount,
    required this.price,
    required this.onTap,
  });

  final FabricOption fabric;
  final bool selected;
  final bool active;
  final int colorCount;
  final String price;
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
              width: active
                  ? 2.5
                  : selected
                  ? 1.5
                  : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(fabric.icon, color: AppColors.primary),
                  const Spacer(),
                  if (active)
                    const Icon(
                      Icons.radio_button_checked,
                      color: AppColors.primary,
                    )
                  else if (selected)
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
              if (selected) ...[
                const SizedBox(height: 8),
                Text(
                  '${colorCount == 0 ? 1 : colorCount} cloth x ${_money(_parsePrice(price))}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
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
    required this.selectedFabricIds,
    required this.selectedColorIdsByFabric,
    required this.fabricPrices,
    required this.urgentCharge,
    required this.orderTotal,
    required this.paymentReceived,
    required this.remainingPayment,
    required this.deliveryDate,
    required this.instructions,
    required this.finalMode,
  });

  final NewOrderContent content;
  final int activeStepIndex;
  final String selectedFabricId;
  final Set<String> selectedFabricIds;
  final Map<String, Set<String>> selectedColorIdsByFabric;
  final Map<String, String> fabricPrices;
  final int urgentCharge;
  final int orderTotal;
  final int paymentReceived;
  final int remainingPayment;
  final String deliveryDate;
  final String instructions;
  final bool finalMode;

  @override
  Widget build(BuildContext context) {
    final fabricLineItems = _fabricLineItems(
      fabrics: content.fabrics,
      colors: content.colors,
      selectedFabricIds: selectedFabricIds,
      selectedColorIdsByFabric: selectedColorIdsByFabric,
      fabricPrices: fabricPrices,
    );
    final fabricCost = fabricLineItems.fold<int>(
      0,
      (total, item) => total + item.total,
    );
    final hasFabricSelection = activeStepIndex >= 1;
    final total = orderTotal;

    if (finalMode) {
      return _FinalSummaryCard(
        content: content,
        fabricLineItems: fabricLineItems,
        urgentCharge: urgentCharge,
        paymentReceived: paymentReceived,
        remainingPayment: remainingPayment,
        deliveryDate: deliveryDate,
        instructions: instructions,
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
                value: content.customerId.isEmpty
                    ? ''
                    : '${_selectedCustomerName(content)}\n${content.customerId}',
                multiline: true,
              ),
              _SummaryLine(
                label: 'Type',
                value: 'Pending Selection',
                valueColor: AppColors.primary,
              ),
              _SummaryLine(
                label: 'Fabric',
                value: hasFabricSelection && fabricLineItems.isNotEmpty
                    ? fabricLineItems.map((item) => item.fabric.name).join(', ')
                    : 'Not Selected',
              ),
              if (hasFabricSelection && fabricLineItems.isNotEmpty) ...[
                const SizedBox(height: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final item in fabricLineItems)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          '${item.fabric.name}: ${item.quantity} cloth x ${_money(item.unitPrice)} = ${_money(item.total)}',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.onSurfaceVariant,
                                fontWeight: FontWeight.w700,
                              ),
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
                    if (urgentCharge > 0)
                      _SummaryLine(
                        label: 'Urgent Fee',
                        value: _money(urgentCharge),
                      ),
                    const Divider(color: AppColors.outlineVariant),
                    _SummaryLine(
                      label: 'Total Payable',
                      value: _money(total),
                      bold: true,
                      valueColor: AppColors.primary,
                    ),
                    _SummaryLine(
                      label: 'Payment',
                      value: _money(paymentReceived),
                    ),
                    _SummaryLine(
                      label: 'Remaining',
                      value: _money(remainingPayment),
                      bold: true,
                      valueColor: remainingPayment == 0
                          ? AppColors.success
                          : AppColors.error,
                    ),
                  ],
                ),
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
    required this.fabricLineItems,
    required this.total,
    required this.urgentCharge,
    required this.paymentReceived,
    required this.remainingPayment,
    required this.deliveryDate,
    required this.instructions,
  });

  final NewOrderContent content;
  final List<_FabricLineItem> fabricLineItems;
  final int total;
  final int urgentCharge;
  final int paymentReceived;
  final int remainingPayment;
  final String deliveryDate;
  final String instructions;

  @override
  Widget build(BuildContext context) {
    final fabricCost = fabricLineItems.fold<int>(
      0,
      (sum, item) => sum + item.total,
    );
    final keyMeasurements = content.measurements
        .where((item) => item.value.trim().isNotEmpty)
        .toList();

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
                title: _selectedCustomerName(content),
                subtitle: content.customerId.isEmpty
                    ? 'New customer'
                    : 'CID: ${content.customerId}',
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
              Column(
                children: [
                  for (final item in fabricLineItems)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _DarkFabricRow(item: item),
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
              _DarkPriceLine(label: 'Fabric Cost', value: _money(fabricCost)),
              if (urgentCharge > 0)
                _DarkPriceLine(
                  label: 'Urgent Fee',
                  value: _money(urgentCharge),
                ),
              _DarkPriceLine(
                label: 'Payment Paid',
                value: _money(paymentReceived),
              ),
              _DarkPriceLine(
                label: 'Remaining',
                value: _money(remainingPayment),
              ),
              if (deliveryDate.trim().isNotEmpty)
                _DarkPriceLine(label: 'Delivery Date', value: deliveryDate),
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
                        _money(total),
                        style: const TextStyle(
                          color: Color(0xFFE1DFFF),
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Text(
                        'No tax included',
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
        _PrintShareActions(
          content: content,
          fabricLineItems: fabricLineItems,
          fabricCost: fabricCost,
          orderTotal: total,
          paymentReceived: paymentReceived,
          remainingPayment: remainingPayment,
          urgentCharge: urgentCharge,
          deliveryDate: deliveryDate,
          instructions: instructions,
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

class _DarkFabricRow extends StatelessWidget {
  const _DarkFabricRow({required this.item});

  final _FabricLineItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 58,
          height: 58,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white24),
          ),
          child: Icon(item.fabric.icon, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.fabric.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                '${item.quantity} cloth x ${_money(item.unitPrice)}',
                style: const TextStyle(color: Colors.white60),
              ),
              Text(
                item.colors.map((color) => color.name).join(', '),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white60),
              ),
            ],
          ),
        ),
        Text(
          _money(item.total),
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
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
            itemCount: measurements.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: MediaQuery.sizeOf(context).width >= 1200 ? 2 : 1,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              mainAxisExtent: 58,
            ),
            itemBuilder: (context, index) {
              final item = measurements[index];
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
        ],
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.title, required this.child, this.subtitle});

  final String title;
  final String? subtitle;
  final Widget child;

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

String _selectedCustomerName(NewOrderContent content) {
  final selectedCustomer = _selectedCustomer(content);
  return selectedCustomer?.name ?? '';
}

CustomerRecord? _selectedCustomer(NewOrderContent content) {
  if (content.customerRecords.isEmpty) return null;
  if (content.customerId.isEmpty) return null;
  return content.customerRecords.firstWhere(
    (customer) => customer.customerId == content.customerId,
    orElse: () => content.customerRecords.first,
  );
}

String _receiptHtml({
  required NewOrderContent content,
  required List<_FabricLineItem> fabricLineItems,
  required int fabricCost,
  required int orderTotal,
  required int paymentReceived,
  required int remainingPayment,
  required int urgentCharge,
  required String deliveryDate,
  required String instructions,
}) {
  final customer = _selectedCustomer(content);
  final now = DateTime.now();
  final date = _receiptDate(now);
  final fabricRows = fabricLineItems.isEmpty
      ? '<tr><td colspan="4">No fabric selected</td></tr>'
      : fabricLineItems.map((item) {
          final colors = item.colors.map((color) => color.name).join(', ');
          return '''
            <tr>
              <td>${_html(item.fabric.name)}</td>
              <td>${_html(colors.isEmpty ? '-' : colors)}</td>
              <td>${item.quantity} x ${_money(item.unitPrice)}</td>
              <td>${_money(item.total)}</td>
            </tr>
          ''';
        }).join();
  final measurements = content.measurements
      .where((item) => item.value.trim().isNotEmpty)
      .toList();
  final measurementRows = measurements.isEmpty
      ? '<tr><td colspan="2">No measurements entered</td></tr>'
      : measurements.map((item) {
          return '''
            <tr>
              <td>${_html(item.label)}</td>
              <td>${_html(item.value)}${_html(item.unit)}</td>
            </tr>
          ''';
        }).join();
  final name = customer?.name ?? '';
  final phone = customer?.phone ?? '';
  final serial = content.customerId;
  final payableRows =
      '''
    <tr><td>Base Stitching</td><td>${_money(content.baseStitchingPrice)}</td></tr>
    <tr><td>Fabric Cost</td><td>${_money(fabricCost)}</td></tr>
    ${urgentCharge > 0 ? '<tr><td>Urgent Fee</td><td>${_money(urgentCharge)}</td></tr>' : ''}
    <tr class="total"><td>Total Payable</td><td>${_money(orderTotal)}</td></tr>
    <tr><td>Paid Payment</td><td>${_money(paymentReceived)}</td></tr>
    <tr><td>Remaining Payment</td><td>${_money(remainingPayment)}</td></tr>
  ''';

  String copy({required bool tailor}) {
    return '''
      <section class="receipt">
        <div class="header">
          <div>
            <h1>${tailor ? 'TAILOR COPY' : 'CUSTOMER COPY'}</h1>
            <p>TailorFlow Receipt</p>
          </div>
          <div class="meta">
            <p><strong>Date:</strong> $date</p>
            <p><strong>Serial:</strong> ${_html(serial)}</p>
          </div>
        </div>
        <div class="customer">
          <p><strong>Name:</strong> ${_html(name)}</p>
          ${tailor ? '<p><strong>Phone:</strong> ${_html(phone)}</p>' : ''}
          <p><strong>Delivery:</strong> ${_html(deliveryDate.isEmpty ? '-' : deliveryDate)}</p>
        </div>
        ${tailor ? '<h2>Measurements</h2><table><tbody>$measurementRows</tbody></table>' : ''}
        <h2>Fabric</h2>
        <table>
          <thead><tr><th>Fabric</th><th>Colors</th><th>Qty</th><th>Total</th></tr></thead>
          <tbody>$fabricRows</tbody>
        </table>
        <h2>Payment</h2>
        <table><tbody>$payableRows</tbody></table>
        ${tailor && instructions.isNotEmpty ? '<h2>Instructions</h2><p>${_html(instructions)}</p>' : ''}
      </section>
    ''';
  }

  return '''
    <!doctype html>
    <html>
    <head>
      <meta charset="utf-8">
      <title>TailorFlow Receipt</title>
      <style>
        body { font-family: Arial, sans-serif; color: #111827; margin: 0; padding: 20px; }
        .receipt { border: 1px solid #c7c4d8; border-radius: 8px; padding: 18px; margin-bottom: 18px; page-break-inside: avoid; }
        .header { display: flex; justify-content: space-between; gap: 16px; border-bottom: 1px solid #c7c4d8; padding-bottom: 10px; }
        h1 { margin: 0; font-size: 20px; }
        h2 { font-size: 14px; margin: 16px 0 8px; }
        p { margin: 4px 0; }
        .meta { text-align: right; }
        .customer { margin-top: 12px; }
        table { width: 100%; border-collapse: collapse; margin-top: 6px; }
        th, td { border: 1px solid #e5e7eb; padding: 7px; text-align: left; font-size: 12px; }
        th { background: #f2f3ff; }
        .total td { font-weight: bold; color: #4744e5; }
        @media print { body { padding: 0; } .receipt { border-radius: 0; } }
      </style>
    </head>
    <body>
      ${copy(tailor: true)}
      ${copy(tailor: false)}
    </body>
    </html>
  ''';
}

String _receiptDate(DateTime date) {
  return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}

String _html(String value) {
  return value
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;')
      .replaceAll("'", '&#39;');
}

String _measurementSummary(List<MeasurementInput> measurements) {
  if (measurements.isEmpty) return '';
  return measurements
      .take(3)
      .map((item) => '${item.label} ${item.value}${item.unit}')
      .join(' | ');
}

String _fabricName(List<FabricOption> fabrics, String fabricId) {
  return fabrics
      .firstWhere(
        (fabric) => fabric.id == fabricId,
        orElse: () => fabrics.first,
      )
      .name;
}

List<_FabricLineItem> _fabricLineItems({
  required List<FabricOption> fabrics,
  required List<FabricColorOption> colors,
  required Set<String> selectedFabricIds,
  required Map<String, Set<String>> selectedColorIdsByFabric,
  required Map<String, String> fabricPrices,
}) {
  return [
    for (final fabric in fabrics)
      if (selectedFabricIds.contains(fabric.id))
        _FabricLineItem(
          fabric: fabric,
          colors: colors
              .where(
                (color) =>
                    selectedColorIdsByFabric[fabric.id]?.contains(color.id) ??
                    false,
              )
              .toList(),
          unitPrice: _parsePrice(fabricPrices[fabric.id] ?? '0'),
        ),
  ];
}

class _FabricLineItem {
  const _FabricLineItem({
    required this.fabric,
    required this.colors,
    required this.unitPrice,
  });

  final FabricOption fabric;
  final List<FabricColorOption> colors;
  final int unitPrice;

  int get quantity => colors.isEmpty ? 1 : colors.length;
  int get total => unitPrice * quantity;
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
