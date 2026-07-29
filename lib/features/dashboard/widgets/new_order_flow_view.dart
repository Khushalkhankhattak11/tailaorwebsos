import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../core/config/app_content.dart';
import '../../../core/platform/receipt_printer.dart';
import '../../../core/theme/app_colors.dart';
import '../view_models/dashboard_view_model.dart';

class NewOrderFlowView extends StatelessWidget {
  const NewOrderFlowView({
    super.key,
    required this.withClothes,
    required this.content,
    required this.language,
    required this.activeStepIndex,
    required this.completedStepIndexes,
    required this.selectedFabricId,
    required this.selectedMeasurementTemplate,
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
    required this.urgentChargeController,
    required this.onStepSelected,
    required this.onStepCompleted,
    required this.onCustomerSearchChanged,
    required this.onCustomerSelected,
    required this.onFabricSelected,
    required this.onColorToggled,
    required this.onFabricPriceChanged,
    required this.onMeasurementTemplateSelected,
    required this.onMeasurementChanged,
    required this.onPaymentReceivedChanged,
    required this.onDeliveryDateChanged,
    required this.onInstructionsChanged,
    required this.onUrgentOrderChanged,
    required this.onUrgentChargeChanged,
    required this.onStylingPreferenceToggled,
    required this.onNewCustomerProfileToggled,
    required this.onNewCustomerDraftCleared,
    required this.onNewCustomerProfileSaved,
    required this.onOrderCompleted,
  });

  final bool? withClothes;
  final NewOrderContent content;
  final AppLanguage language;
  final int activeStepIndex;
  final Set<int> completedStepIndexes;
  final String selectedFabricId;
  final String selectedMeasurementTemplate;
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
  final TextEditingController urgentChargeController;
  final ValueChanged<int> onStepSelected;
  final ValueChanged<int> onStepCompleted;
  final ValueChanged<String> onCustomerSearchChanged;
  final ValueChanged<String> onCustomerSelected;
  final ValueChanged<String> onFabricSelected;
  final ValueChanged<String> onColorToggled;
  final ValueChanged<String> onFabricPriceChanged;
  final ValueChanged<String> onMeasurementTemplateSelected;
  final void Function(String label, String value) onMeasurementChanged;
  final ValueChanged<String> onPaymentReceivedChanged;
  final ValueChanged<String> onDeliveryDateChanged;
  final ValueChanged<String> onInstructionsChanged;
  final ValueChanged<bool> onUrgentOrderChanged;
  final ValueChanged<String> onUrgentChargeChanged;
  final ValueChanged<String> onStylingPreferenceToggled;
  final VoidCallback onNewCustomerProfileToggled;
  final VoidCallback onNewCustomerDraftCleared;
  final Future<void> Function() onNewCustomerProfileSaved;
  final VoidCallback onOrderCompleted;

  @override
  Widget build(BuildContext context) {
    if (withClothes == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final viewModel = Provider.of<DashboardViewModel>(context, listen: false);
        _showOrderTypeDialog(context, viewModel);
      });
    }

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
                      withClothes: withClothes,
                      content: content,
                      language: language,
                      activeStepIndex: activeStepIndex,
                      completedStepIndexes: completedStepIndexes,
                      selectedFabricId: selectedFabricId,
                      selectedMeasurementTemplate: selectedMeasurementTemplate,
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
                      urgentChargeController: urgentChargeController,
                      onStepSelected: onStepSelected,
                      onStepCompleted: onStepCompleted,
                      onCustomerSearchChanged: onCustomerSearchChanged,
                      onCustomerSelected: onCustomerSelected,
                      onFabricSelected: onFabricSelected,
                      onColorToggled: onColorToggled,
                      onFabricPriceChanged: onFabricPriceChanged,
                      onMeasurementTemplateSelected:
                          onMeasurementTemplateSelected,
                      onMeasurementChanged: onMeasurementChanged,
                      onPaymentReceivedChanged: onPaymentReceivedChanged,
                      onDeliveryDateChanged: onDeliveryDateChanged,
                      onInstructionsChanged: onInstructionsChanged,
                      onUrgentOrderChanged: onUrgentOrderChanged,
                      onUrgentChargeChanged: onUrgentChargeChanged,
                      onStylingPreferenceToggled: onStylingPreferenceToggled,
                      onNewCustomerProfileToggled: onNewCustomerProfileToggled,
                      onNewCustomerDraftCleared: onNewCustomerDraftCleared,
                      onNewCustomerProfileSaved: onNewCustomerProfileSaved,
                      onOrderCompleted: onOrderCompleted,
                    ),
                  ),
                  const SizedBox(width: 18),
                  SizedBox(
                    width: 320,
                    child: _OrderSummary(
                      withClothes: withClothes,
                      content: content,
                      language: language,
                      activeStepIndex: activeStepIndex,
                      selectedFabricId: selectedFabricId,
                      selectedFabricIds: selectedFabricIds,
                      selectedColorIdsByFabric: selectedColorIdsByFabric,
                      fabricPrices: fabricPrices,
                      urgentCharge: urgentCharge,
                      orderTotal: orderTotal,
                      paymentReceived: paymentReceived,
                      remainingPayment: remainingPayment,
                      stylingPreferences: stylingPreferences,
                      deliveryDate: deliveryDateController.text.trim(),
                      instructions: instructionsController.text.trim(),
                      finalMode: activeStepIndex == (withClothes == false ? 2 : 3),
                    ),
                  ),
                ],
              )
            else
              Column(
                children: [
                  _OrderFlowMain(
                    withClothes: withClothes,
                    content: content,
                    language: language,
                    activeStepIndex: activeStepIndex,
                    completedStepIndexes: completedStepIndexes,
                    selectedFabricId: selectedFabricId,
                    selectedMeasurementTemplate: selectedMeasurementTemplate,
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
                    urgentChargeController: urgentChargeController,
                    onStepSelected: onStepSelected,
                    onStepCompleted: onStepCompleted,
                    onCustomerSearchChanged: onCustomerSearchChanged,
                    onCustomerSelected: onCustomerSelected,
                    onFabricSelected: onFabricSelected,
                    onColorToggled: onColorToggled,
                    onFabricPriceChanged: onFabricPriceChanged,
                    onMeasurementTemplateSelected:
                        onMeasurementTemplateSelected,
                    onMeasurementChanged: onMeasurementChanged,
                    onPaymentReceivedChanged: onPaymentReceivedChanged,
                    onDeliveryDateChanged: onDeliveryDateChanged,
                    onInstructionsChanged: onInstructionsChanged,
                    onUrgentOrderChanged: onUrgentOrderChanged,
                    onUrgentChargeChanged: onUrgentChargeChanged,
                    onStylingPreferenceToggled: onStylingPreferenceToggled,
                    onNewCustomerProfileToggled: onNewCustomerProfileToggled,
                    onNewCustomerDraftCleared: onNewCustomerDraftCleared,
                    onNewCustomerProfileSaved: onNewCustomerProfileSaved,
                    onOrderCompleted: onOrderCompleted,
                  ),
                  const SizedBox(height: 18),
                  _OrderSummary(
                    withClothes: withClothes,
                    content: content,
                    language: language,
                    activeStepIndex: activeStepIndex,
                    selectedFabricId: selectedFabricId,
                    selectedFabricIds: selectedFabricIds,
                    selectedColorIdsByFabric: selectedColorIdsByFabric,
                    fabricPrices: fabricPrices,
                    urgentCharge: urgentCharge,
                    orderTotal: orderTotal,
                    paymentReceived: paymentReceived,
                    remainingPayment: remainingPayment,
                    stylingPreferences: stylingPreferences,
                    deliveryDate: deliveryDateController.text.trim(),
                    instructions: instructionsController.text.trim(),
                    finalMode: activeStepIndex == (withClothes == false ? 2 : 3),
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
    required this.withClothes,
    required this.content,
    required this.language,
    required this.activeStepIndex,
    required this.completedStepIndexes,
    required this.selectedFabricId,
    required this.selectedMeasurementTemplate,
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
    required this.urgentChargeController,
    required this.onStepSelected,
    required this.onStepCompleted,
    required this.onCustomerSearchChanged,
    required this.onCustomerSelected,
    required this.onFabricSelected,
    required this.onColorToggled,
    required this.onFabricPriceChanged,
    required this.onMeasurementTemplateSelected,
    required this.onMeasurementChanged,
    required this.onPaymentReceivedChanged,
    required this.onDeliveryDateChanged,
    required this.onInstructionsChanged,
    required this.onUrgentOrderChanged,
    required this.onUrgentChargeChanged,
    required this.onStylingPreferenceToggled,
    required this.onNewCustomerProfileToggled,
    required this.onNewCustomerDraftCleared,
    required this.onNewCustomerProfileSaved,
    required this.onOrderCompleted,
  });

  final bool? withClothes;
  final NewOrderContent content;
  final AppLanguage language;
  final int activeStepIndex;
  final Set<int> completedStepIndexes;
  final String selectedFabricId;
  final String selectedMeasurementTemplate;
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
  final TextEditingController urgentChargeController;
  final ValueChanged<int> onStepSelected;
  final ValueChanged<int> onStepCompleted;
  final ValueChanged<String> onCustomerSearchChanged;
  final ValueChanged<String> onCustomerSelected;
  final ValueChanged<String> onFabricSelected;
  final ValueChanged<String> onColorToggled;
  final ValueChanged<String> onFabricPriceChanged;
  final ValueChanged<String> onMeasurementTemplateSelected;
  final void Function(String label, String value) onMeasurementChanged;
  final ValueChanged<String> onPaymentReceivedChanged;
  final ValueChanged<String> onDeliveryDateChanged;
  final ValueChanged<String> onInstructionsChanged;
  final ValueChanged<bool> onUrgentOrderChanged;
  final ValueChanged<String> onUrgentChargeChanged;
  final ValueChanged<String> onStylingPreferenceToggled;
  final VoidCallback onNewCustomerProfileToggled;
  final VoidCallback onNewCustomerDraftCleared;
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
            withClothes: withClothes,
            content: content,
            language: language,
            activeStepIndex: activeStepIndex,
            selectedFabricId: selectedFabricId,
            selectedMeasurementTemplate: selectedMeasurementTemplate,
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
            urgentChargeController: urgentChargeController,
            onStepSelected: onStepSelected,
            onStepCompleted: onStepCompleted,
            onCustomerSearchChanged: onCustomerSearchChanged,
            onCustomerSelected: onCustomerSelected,
            onFabricSelected: onFabricSelected,
            onColorToggled: onColorToggled,
            onFabricPriceChanged: onFabricPriceChanged,
            onMeasurementTemplateSelected: onMeasurementTemplateSelected,
            onMeasurementChanged: onMeasurementChanged,
            onPaymentReceivedChanged: onPaymentReceivedChanged,
            onDeliveryDateChanged: onDeliveryDateChanged,
            onInstructionsChanged: onInstructionsChanged,
            onUrgentOrderChanged: onUrgentOrderChanged,
            onUrgentChargeChanged: onUrgentChargeChanged,
            onStylingPreferenceToggled: onStylingPreferenceToggled,
            onNewCustomerProfileToggled: onNewCustomerProfileToggled,
            onNewCustomerDraftCleared: onNewCustomerDraftCleared,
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
                  onTap: () {
                    if (i > activeStepIndex) {
                      final viewModel = context.read<DashboardViewModel>();
                      final selectedCustomerId = viewModel.selectedCustomerId;
                      final newCustomerName = viewModel.newCustomerNameController.text.trim();
                      final hasCustomer = (selectedCustomerId != null && selectedCustomerId.isNotEmpty) ||
                          newCustomerName.isNotEmpty;

                      if (!hasCustomer) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Customer details are required. Please select or create a customer first.'),
                          ),
                        );
                        return;
                      }

                      final detailsStepIndex = viewModel.withClothes == false ? 2 : 3;
                      if (i >= detailsStepIndex) {
                        final hasMeasurement = viewModel.newOrder.measurements.any((m) => m.value.trim().isNotEmpty);
                        if (!hasMeasurement) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('At least one measurement is required before proceeding to details.'),
                            ),
                          );
                          return;
                        }
                      }
                    }
                    onStepSelected(i);
                  },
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
    required this.withClothes,
    required this.content,
    required this.language,
    required this.activeStepIndex,
    required this.selectedFabricId,
    required this.selectedMeasurementTemplate,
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
    required this.urgentChargeController,
    required this.onStepSelected,
    required this.onStepCompleted,
    required this.onCustomerSearchChanged,
    required this.onCustomerSelected,
    required this.onFabricSelected,
    required this.onColorToggled,
    required this.onFabricPriceChanged,
    required this.onMeasurementTemplateSelected,
    required this.onMeasurementChanged,
    required this.onPaymentReceivedChanged,
    required this.onDeliveryDateChanged,
    required this.onInstructionsChanged,
    required this.onUrgentOrderChanged,
    required this.onUrgentChargeChanged,
    required this.onStylingPreferenceToggled,
    required this.onNewCustomerProfileToggled,
    required this.onNewCustomerDraftCleared,
    required this.onNewCustomerProfileSaved,
    required this.onOrderCompleted,
  });

  final bool? withClothes;
  final NewOrderContent content;
  final AppLanguage language;
  final int activeStepIndex;
  final String selectedFabricId;
  final String selectedMeasurementTemplate;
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
  final TextEditingController urgentChargeController;
  final ValueChanged<int> onStepSelected;
  final ValueChanged<int> onStepCompleted;
  final ValueChanged<String> onCustomerSearchChanged;
  final ValueChanged<String> onCustomerSelected;
  final ValueChanged<String> onFabricSelected;
  final ValueChanged<String> onColorToggled;
  final ValueChanged<String> onFabricPriceChanged;
  final ValueChanged<String> onMeasurementTemplateSelected;
  final void Function(String label, String value) onMeasurementChanged;
  final ValueChanged<String> onPaymentReceivedChanged;
  final ValueChanged<String> onDeliveryDateChanged;
  final ValueChanged<String> onInstructionsChanged;
  final ValueChanged<bool> onUrgentOrderChanged;
  final ValueChanged<String> onUrgentChargeChanged;
  final ValueChanged<String> onStylingPreferenceToggled;
  final VoidCallback onNewCustomerProfileToggled;
  final VoidCallback onNewCustomerDraftCleared;
  final Future<void> Function() onNewCustomerProfileSaved;
  final VoidCallback onOrderCompleted;

  @override
  Widget build(BuildContext context) {
    if (withClothes == false) {
      return switch (activeStepIndex) {
        0 => _CustomerStep(
          content: content,
          language: language,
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
          onNewCustomerDraftCleared: onNewCustomerDraftCleared,
          onNewCustomerProfileSaved: onNewCustomerProfileSaved,
          onContinue: () {
            final hasCustomer = (selectedCustomerId != null && selectedCustomerId!.isNotEmpty) ||
                newCustomerNameController.text.trim().isNotEmpty;
            if (!hasCustomer) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Customer details are required. Please select or create a customer first.'),
                ),
              );
              return;
            }
            onStepCompleted(0);
            onStepSelected(1);
          },
        ),
        1 => _MeasurementStep(
          language: language,
          measurements: content.measurements,
          customerName: _selectedCustomerName(content),
          selectedTemplate: selectedMeasurementTemplate,
          stylingPreferences: stylingPreferences,
          onTemplateSelected: onMeasurementTemplateSelected,
          onMeasurementChanged: onMeasurementChanged,
          onStylingPreferenceToggled: onStylingPreferenceToggled,
          onBack: () => onStepSelected(0),
          onContinue: () {
            final hasMeasurement = content.measurements.any(
              (item) => item.value.trim().isNotEmpty,
            );
            if (!hasMeasurement) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Enter at least one measurement before details.'),
                ),
              );
              return;
            }
            onStepCompleted(1);
            onStepSelected(2);
          },
        ),
        _ => _DetailsStep(
          withClothes: withClothes,
          content: content,
          language: language,
          urgentOrder: urgentOrder,
          urgentCharge: urgentCharge,
          orderTotal: orderTotal,
          paymentReceived: paymentReceived,
          remainingPayment: remainingPayment,
          paymentReceivedController: paymentReceivedController,
          deliveryDateController: deliveryDateController,
          instructionsController: instructionsController,
          urgentChargeController: urgentChargeController,
          onPaymentReceivedChanged: onPaymentReceivedChanged,
          onDeliveryDateChanged: onDeliveryDateChanged,
          onInstructionsChanged: onInstructionsChanged,
          onUrgentOrderChanged: onUrgentOrderChanged,
          onUrgentChargeChanged: onUrgentChargeChanged,
          onBack: () => onStepSelected(1),
          onComplete: () {
            onStepCompleted(2);
            onOrderCompleted();
          },
        ),
      };
    }

    return switch (activeStepIndex) {
      0 => _CustomerStep(
        content: content,
        language: language,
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
        onNewCustomerDraftCleared: onNewCustomerDraftCleared,
        onNewCustomerProfileSaved: onNewCustomerProfileSaved,
        onContinue: () {
          final hasCustomer = (selectedCustomerId != null && selectedCustomerId!.isNotEmpty) ||
              newCustomerNameController.text.trim().isNotEmpty;
          if (!hasCustomer) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Customer details are required. Please select or create a customer first.'),
              ),
            );
            return;
          }
          onStepCompleted(0);
          onStepSelected(1);
        },
      ),
      1 => _FabricStep(
        language: language,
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
        language: language,
        measurements: content.measurements,
        customerName: _selectedCustomerName(content),
        selectedTemplate: selectedMeasurementTemplate,
        stylingPreferences: stylingPreferences,
        onTemplateSelected: onMeasurementTemplateSelected,
        onMeasurementChanged: onMeasurementChanged,
        onStylingPreferenceToggled: onStylingPreferenceToggled,
        onBack: () => onStepSelected(1),
        onContinue: () {
          final hasMeasurement = content.measurements.any(
            (item) => item.value.trim().isNotEmpty,
          );
          if (!hasMeasurement) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Enter at least one measurement before details.'),
              ),
            );
            return;
          }
          onStepCompleted(2);
          onStepSelected(3);
        },
      ),
      _ => _DetailsStep(
        withClothes: withClothes,
        content: content,
        language: language,
        urgentOrder: urgentOrder,
        urgentCharge: urgentCharge,
        orderTotal: orderTotal,
        paymentReceived: paymentReceived,
        remainingPayment: remainingPayment,
        paymentReceivedController: paymentReceivedController,
        deliveryDateController: deliveryDateController,
        instructionsController: instructionsController,
        urgentChargeController: urgentChargeController,
        onPaymentReceivedChanged: onPaymentReceivedChanged,
        onDeliveryDateChanged: onDeliveryDateChanged,
        onInstructionsChanged: onInstructionsChanged,
        onUrgentOrderChanged: onUrgentOrderChanged,
        onUrgentChargeChanged: onUrgentChargeChanged,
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
    required this.language,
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
    required this.onNewCustomerDraftCleared,
    required this.onNewCustomerProfileSaved,
    required this.onContinue,
  });

  final NewOrderContent content;
  final AppLanguage language;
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
  final VoidCallback onNewCustomerDraftCleared;
  final Future<void> Function() onNewCustomerProfileSaved;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final canContinue = selectedCustomerId != null;

    return Column(
      children: [
        _Panel(
          title: _orderText(language, 'searchCustomer'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ExpandableCustomerSearch(
                controller: customerSearchController,
                language: language,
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
                      return Text(
                        _orderText(language, 'noMatchingCustomer'),
                        style: const TextStyle(
                          color: AppColors.onSurfaceVariant,
                        ),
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
          title: _orderText(language, 'createCustomer'),
          child: _NewProfileForm(
            language: language,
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
              onPressed: onNewCustomerDraftCleared,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.onSurfaceVariant,
                minimumSize: const Size(112, 52),
                textStyle: const TextStyle(fontWeight: FontWeight.w900),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(_orderText(language, 'cancel')),
            ),
            const Spacer(),
            FilledButton.icon(
              onPressed: canContinue ? onContinue : null,
              iconAlignment: IconAlignment.end,
              icon: const Icon(Icons.arrow_forward),
              label: Text(_orderText(language, 'continueToFabric')),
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
    required this.language,
    required this.query,
    required this.onChanged,
  });

  final TextEditingController controller;
  final AppLanguage language;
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
        label: Text(_orderText(widget.language, 'searchCustomer')),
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
        hintText: _orderText(widget.language, 'searchByNamePhoneId'),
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
    required this.language,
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

  final AppLanguage language;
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
      title: _orderText(language, 'fabricColors'),
      subtitle: _orderText(language, 'fabricColorsSubtitle'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _orderText(language, 'fabricType'),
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
                    language: language,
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
              labelText: _orderText(language, 'fabricPrice'),
              helperText:
                  '${_orderText(language, 'for')} ${_fabricName(fabrics, selectedFabricId)} ${_orderText(language, 'perCloth')}',
              hintText: fabricPrice == '0'
                  ? _orderText(language, 'enterFabricPrice')
                  : fabricPrice,
              prefixText: 'Rs. ',
              prefixIcon: const Icon(Icons.sell_outlined),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Text(
                _orderText(language, 'availableColors'),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                language == AppLanguage.english
                    ? '${selectedColorIds.length} منتخب'
                    : '${selectedColorIds.length} selected',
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
              label: Text(_orderText(language, 'next')),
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
    required this.language,
    required this.measurements,
    required this.customerName,
    required this.selectedTemplate,
    required this.stylingPreferences,
    required this.onTemplateSelected,
    required this.onMeasurementChanged,
    required this.onStylingPreferenceToggled,
    required this.onBack,
    required this.onContinue,
  });

  final AppLanguage language;
  final List<MeasurementInput> measurements;
  final String customerName;
  final String selectedTemplate;
  final Map<String, bool> stylingPreferences;
  final ValueChanged<String> onTemplateSelected;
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
          _orderText(language, 'addMeasurements'),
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
              TextSpan(text: _orderText(language, 'measurementIntroPrefix')),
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
                          language: language,
                          measurements: measurements,
                          selectedTemplate: selectedTemplate,
                          onTemplateSelected: onTemplateSelected,
                          onMeasurementChanged: onMeasurementChanged,
                        ),
                      ),
                      const SizedBox(width: 18),
                      SizedBox(
                        width: 300,
                        child: _MeasurementAssistColumn(
                          language: language,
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
                        language: language,
                        measurements: measurements,
                        selectedTemplate: selectedTemplate,
                        onTemplateSelected: onTemplateSelected,
                        onMeasurementChanged: onMeasurementChanged,
                      ),
                      const SizedBox(height: 18),
                      _MeasurementAssistColumn(
                        language: language,
                        stylingPreferences: stylingPreferences,
                        onStylingPreferenceToggled: onStylingPreferenceToggled,
                      ),
                    ],
                  );
          },
        ),
        const SizedBox(height: 22),
        _MeasurementsFooterActions(
          language: language,
          onBack: onBack,
          onContinue: onContinue,
        ),
      ],
    );
  }
}

class _MeasurementFormColumn extends StatelessWidget {
  const _MeasurementFormColumn({
    required this.language,
    required this.measurements,
    required this.selectedTemplate,
    required this.onTemplateSelected,
    required this.onMeasurementChanged,
  });

  final AppLanguage language;
  final List<MeasurementInput> measurements;
  final String selectedTemplate;
  final ValueChanged<String> onTemplateSelected;
  final void Function(String label, String value) onMeasurementChanged;

  @override
  Widget build(BuildContext context) {
    final values = {
      for (final item in measurements) item.label.toLowerCase(): item.value,
    };

    return Column(
      children: [
        _MeasurementTemplateSelector(
          language: language,
          selectedTemplate: selectedTemplate,
          onTemplateSelected: onTemplateSelected,
        ),
        const SizedBox(height: 18),
        _MeasurementFormCard(
          title: language == AppLanguage.english ? 'پیمائشیں / Measurements' : 'Measurements / پیمائشیں',
          icon: Icons.straighten_outlined,
          onMeasurementChanged: onMeasurementChanged,
          fields: [
            _MeasurementFieldData(
              label: 'Length',
              urduLabel: 'لمبائی قمیض',
              value: values['length'] ?? '',
            ),
            _MeasurementFieldData(
              label: 'Sleeve',
              urduLabel: 'بازو',
              value: values['sleeve'] ?? '',
            ),
            _MeasurementFieldData(
              label: 'Shoulder',
              urduLabel: 'تیرا',
              value: values['shoulder'] ?? '',
            ),
            _MeasurementFieldData(
              label: 'Collar',
              urduLabel: 'کالر / گلہ',
              value: values['collar'] ?? values['neck'] ?? '',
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
              urduLabel: 'گھیرا',
              value: values['hip'] ?? '',
            ),
            _MeasurementFieldData(
              label: 'Shalwar Length',
              storageKey: 'Shalwar Length',
              urduLabel: 'لمبائی شلوار',
              value: values['shalwar length'] ?? '',
            ),
            _MeasurementFieldData(
              label: 'Bottom (Pancha)',
              storageKey: 'Bottom (Pancha)',
              urduLabel: 'پائنچہ',
              value: values['bottom (pancha)'] ?? '',
            ),
          ],
        ),
      ],
    );
  }
}

class _MeasurementTemplateSelector extends StatelessWidget {
  const _MeasurementTemplateSelector({
    required this.language,
    required this.selectedTemplate,
    required this.onTemplateSelected,
  });

  final AppLanguage language;
  final String selectedTemplate;
  final ValueChanged<String> onTemplateSelected;

  @override
  Widget build(BuildContext context) {
    final templates = [
      _MeasurementTemplateData(
        _orderText(language, 'adultMale'),
        'Adult Male',
        Icons.person_outline,
        selectedTemplate == 'Adult Male',
      ),
      _MeasurementTemplateData(
        _orderText(language, 'child'),
        'Child',
        Icons.child_care_outlined,
        selectedTemplate == 'Child',
      ),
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
                _orderText(language, 'measurementTemplate'),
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
                  return _MeasurementTemplateCard(
                    template: template,
                    onTap: () => onTemplateSelected(template.value),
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

class _MeasurementTemplateCard extends StatelessWidget {
  const _MeasurementTemplateCard({required this.template, required this.onTap});

  final _MeasurementTemplateData template;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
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
                fontWeight: template.selected
                    ? FontWeight.w900
                    : FontWeight.w700,
                fontSize: 13,
              ),
            ),
          ],
        ),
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
  });

  final String title;
  final IconData icon;
  final List<_MeasurementFieldData> fields;
  final void Function(String label, String value) onMeasurementChanged;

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
              const columns = 1;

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

class _MeasurementInputField extends StatefulWidget {
  const _MeasurementInputField({
    required this.data,
    required this.onMeasurementChanged,
  });

  final _MeasurementFieldData data;
  final void Function(String label, String value) onMeasurementChanged;

  @override
  State<_MeasurementInputField> createState() => _MeasurementInputFieldState();
}

class _MeasurementInputFieldState extends State<_MeasurementInputField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.data.value);
  }

  @override
  void didUpdateWidget(covariant _MeasurementInputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data.key != widget.data.key ||
        _controller.text != widget.data.value) {
      _controller.value = TextEditingValue(
        text: widget.data.value,
        selection: TextSelection.collapsed(offset: widget.data.value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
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
            controller: _controller,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
            ],
            onChanged: (value) => widget.onMeasurementChanged(data.key, value),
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
    required this.language,
    required this.stylingPreferences,
    required this.onStylingPreferenceToggled,
  });

  final AppLanguage language;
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
            language: language,
            compact: compact,
            stylingPreferences: stylingPreferences,
            onStylingPreferenceToggled: onStylingPreferenceToggled,
          );
          final notes = _AdditionalNotesPanel(language: language);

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
    required this.language,
    required this.compact,
    required this.stylingPreferences,
    required this.onStylingPreferenceToggled,
  });

  final AppLanguage language;
  final bool compact;
  final Map<String, bool> stylingPreferences;
  final ValueChanged<String> onStylingPreferenceToggled;

  @override
  Widget build(BuildContext context) {
    String getLocalizedLabel(String key) {
      return switch (key) {
        'Front' => language == AppLanguage.english ? 'فرنٹ' : 'Front',
        'Side' => language == AppLanguage.english ? 'سائیڈ' : 'Side',
        'Cuff' => language == AppLanguage.english ? 'کف' : 'Cuff',
        'Collar Ban' => language == AppLanguage.english ? 'کالربین' : 'Collar Ban',
        'Hip' => language == AppLanguage.english ? 'ہپ' : 'Hip',
        'Pleat' => language == AppLanguage.english ? 'پلیٹ' : 'Pleat',
        _ => key,
      };
    }

    final keys = ['Front', 'Side', 'Hip', 'Collar Ban', 'Cuff', 'Pleat'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PreferenceHeader(
          icon: Icons.tune,
          title: _orderText(language, 'stylingPreferences'),
        ),
        const SizedBox(height: 18),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: keys.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: compact ? 2 : 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 54,
          ),
          itemBuilder: (context, index) {
            final key = keys[index];
            final selected = stylingPreferences[key] ?? false;

            return InkWell(
              onTap: () => onStylingPreferenceToggled(key),
              borderRadius: BorderRadius.circular(8),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.primaryContainer.withValues(alpha: 0.2)
                      : AppColors.background.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: selected ? AppColors.primary : AppColors.outlineVariant,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      selected ? Icons.check_box : Icons.check_box_outline_blank,
                      color: selected ? AppColors.primary : AppColors.onSurfaceVariant,
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        getLocalizedLabel(key),
                        style: TextStyle(
                          color: selected ? AppColors.primary : AppColors.onSurface,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _AdditionalNotesPanel extends StatelessWidget {
  const _AdditionalNotesPanel({required this.language});

  final AppLanguage language;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PreferenceHeader(
          icon: Icons.notes,
          title: _orderText(language, 'additionalNotes'),
        ),
        const SizedBox(height: 14),
        TextField(
          minLines: 4,
          maxLines: 5,
          decoration: InputDecoration(
            hintText: _orderText(language, 'additionalNotesHint'),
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


class _MeasurementsFooterActions extends StatelessWidget {
  const _MeasurementsFooterActions({
    required this.language,
    required this.onBack,
    required this.onContinue,
  });

  final AppLanguage language;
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
            label: Text(_orderText(language, 'backToFabric')),
            style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
          );
          final draft = TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              minimumSize: const Size(0, 52),
              textStyle: const TextStyle(fontWeight: FontWeight.w900),
            ),
            child: Text(_orderText(language, 'saveAsDraft')),
          );
          final next = FilledButton.icon(
            onPressed: onContinue,
            iconAlignment: IconAlignment.end,
            icon: const Icon(Icons.arrow_forward),
            label: Text(_orderText(language, 'continueToDetails')),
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
  const _MeasurementTemplateData(
    this.label,
    this.value,
    this.icon,
    this.selected,
  );

  final String label;
  final String value;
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

class _DetailsStep extends StatefulWidget {
  const _DetailsStep({
    this.withClothes,
    required this.content,
    required this.language,
    required this.urgentOrder,
    required this.urgentCharge,
    required this.orderTotal,
    required this.paymentReceived,
    required this.remainingPayment,
    required this.paymentReceivedController,
    required this.deliveryDateController,
    required this.instructionsController,
    required this.urgentChargeController,
    required this.onPaymentReceivedChanged,
    required this.onDeliveryDateChanged,
    required this.onInstructionsChanged,
    required this.onUrgentOrderChanged,
    required this.onUrgentChargeChanged,
    required this.onBack,
    required this.onComplete,
  });

  final bool? withClothes;
  final NewOrderContent content;
  final AppLanguage language;
  final bool urgentOrder;
  final int urgentCharge;
  final int orderTotal;
  final int paymentReceived;
  final int remainingPayment;
  final TextEditingController paymentReceivedController;
  final TextEditingController deliveryDateController;
  final TextEditingController instructionsController;
  final TextEditingController urgentChargeController;
  final ValueChanged<String> onPaymentReceivedChanged;
  final ValueChanged<String> onDeliveryDateChanged;
  final ValueChanged<String> onInstructionsChanged;
  final ValueChanged<bool> onUrgentOrderChanged;
  final ValueChanged<String> onUrgentChargeChanged;
  final VoidCallback onBack;
  final VoidCallback onComplete;

  @override
  State<_DetailsStep> createState() => _DetailsStepState();
}

class _DetailsStepState extends State<_DetailsStep> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _orderText(widget.language, 'orderDetailsFinalization'),
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppColors.onSurface,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _orderText(widget.language, 'orderDetailsSubtitle'),
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.onSurfaceVariant),
        ),
        const SizedBox(height: 22),
        _DetailsGlassCard(
          icon: Icons.edit_note,
          title: _orderText(widget.language, 'specialInstructions'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _orderText(widget.language, 'tailoringNotes').toUpperCase(),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: widget.instructionsController,
                onChanged: widget.onInstructionsChanged,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: _orderText(widget.language, 'tailoringNotesHint'),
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
                      _orderText(widget.language, 'jobCardNotice'),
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
          title: _orderText(widget.language, 'orderTimeline'),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final narrow = constraints.maxWidth < 520;
              Future<void> pickDeliveryDate() async {
                final now = DateTime.now();
                final current = DateTime.tryParse(
                  widget.deliveryDateController.text.trim(),
                );
                final picked = await showDatePicker(
                  context: context,
                  initialDate: current ?? now,
                  firstDate: DateTime(now.year - 1),
                  lastDate: DateTime(now.year + 5),
                  builder: (context, child) {
                    return Directionality(
                      textDirection: TextDirection.ltr,
                      child: child ?? const SizedBox.shrink(),
                    );
                  },
                );
                if (picked == null) return;

                final value = _receiptDate(picked);
                widget.deliveryDateController.text = value;
                widget.onDeliveryDateChanged(value);
              }

              final dateField = TextField(
                controller: widget.deliveryDateController,
                readOnly: true,
                onTap: pickDeliveryDate,
                decoration: InputDecoration(
                  labelText: _orderText(widget.language, 'requestedDeliveryDate'),
                  prefixIcon: const Icon(Icons.calendar_today_outlined),
                  suffixIcon: const Icon(Icons.expand_more),
                  hintText: _orderText(widget.language, 'selectDeliveryDate'),
                ),
              );
              final processingBadge = widget.urgentOrder
                  ? Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.bolt, color: AppColors.primary),
                          const SizedBox(width: 8),
                          Text(
                            _orderText(widget.language, 'urgentProcessing'),
                            style: const TextStyle(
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
          title: _orderText(widget.language, 'payment'),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final narrow = constraints.maxWidth < 620;
              final paymentField = TextField(
                controller: widget.paymentReceivedController,
                keyboardType: TextInputType.number,
                onChanged: widget.onPaymentReceivedChanged,
                decoration: InputDecoration(
                  labelText: _orderText(widget.language, 'paymentReceivedLabel'),
                  prefixText: 'Rs. ',
                  prefixIcon: const Icon(Icons.account_balance_wallet_outlined),
                ),
              );
              final summary = _PaymentSummary(
                language: widget.language,
                total: widget.orderTotal,
                paid: widget.paymentReceived,
                remaining: widget.remainingPayment,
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.priority_high, color: Color(0xFFF59E0B)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _orderText(widget.language, 'urgentOrderLabel'),
                          style: const TextStyle(
                            color: AppColors.onSurface,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _orderText(widget.language, 'urgentOrderDesc'),
                          style: const TextStyle(color: AppColors.onSurfaceVariant, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: widget.urgentOrder,
                    onChanged: widget.onUrgentOrderChanged,
                    activeThumbColor: AppColors.primary,
                  ),
                ],
              ),
              if (widget.urgentOrder) ...[
                const SizedBox(height: 16),
                const Divider(color: AppColors.outlineVariant),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Icon(Icons.payments_outlined, color: AppColors.onSurfaceVariant),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: widget.urgentChargeController,
                        keyboardType: TextInputType.number,
                        onChanged: widget.onUrgentChargeChanged,
                        decoration: InputDecoration(
                          labelText: _orderText(widget.language, 'urgentPriceLabel'),
                          prefixText: 'Rs. ',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: widget.onBack,
                icon: const Icon(Icons.arrow_back),
                label: Text(_orderText(widget.language, 'backToMeasures')),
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
              child: OutlinedButton.icon(
                onPressed: () {
                  final viewModel = context.read<DashboardViewModel>();
                  final receiptHtml = viewModel.generateCurrentDraftReceiptHtml();
                  printReceiptHtml(receiptHtml);
                },
                icon: const Icon(Icons.print_outlined),
                label: Text(
                  widget.language == AppLanguage.english
                      ? 'رسید پرنٹ کریں'
                      : 'Print Receipt',
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: FilledButton.icon(
                onPressed: () {
                  final viewModel = context.read<DashboardViewModel>();
                  try {
                    final receiptHtml = viewModel.generateCurrentDraftReceiptHtml();
                    printReceiptHtml(receiptHtml);
                  } catch (_) {}
                  widget.onComplete();
                },
                icon: const Icon(Icons.check_circle_outline),
                label: Text(_orderText(widget.language, 'completeOrderInvoice')),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: AppColors.primary,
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
    this.withClothes,
    required this.content,
    required this.fabricLineItems,
    required this.fabricCost,
    required this.orderTotal,
    required this.paymentReceived,
    required this.remainingPayment,
    required this.urgentCharge,
    required this.stylingPreferences,
    required this.deliveryDate,
    required this.instructions,
  });

  final bool? withClothes;
  final NewOrderContent content;
  final List<_FabricLineItem> fabricLineItems;
  final int fabricCost;
  final int orderTotal;
  final int paymentReceived;
  final int remainingPayment;
  final int urgentCharge;
  final Map<String, bool> stylingPreferences;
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
                withClothes: withClothes,
                content: content,
                fabricLineItems: fabricLineItems,
                fabricCost: fabricCost,
                orderTotal: orderTotal,
                paymentReceived: paymentReceived,
                remainingPayment: remainingPayment,
                urgentCharge: urgentCharge,
                stylingPreferences: stylingPreferences,
                deliveryDate: deliveryDate,
                instructions: instructions,
                shopName: context.read<DashboardViewModel>().shopName,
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
    required this.language,
    required this.total,
    required this.paid,
    required this.remaining,
  });

  final AppLanguage language;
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
          _SummaryLine(label: _orderText(language, 'totalPayable'), value: _money(total)),
          _SummaryLine(label: _orderText(language, 'paymentPaid'), value: _money(paid)),
          _SummaryLine(
            label: _orderText(language, 'remaining'),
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
    required this.language,
    required this.nameController,
    required this.phoneController,
    required this.customerIdController,
    required this.isSaving,
    required this.onSaved,
  });

  final AppLanguage language;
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
              inputFormatters: [
                FilteringTextInputFormatter.deny(RegExp(r'[0-9]')),
              ],
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.person_outline),
              ).copyWith(labelText: _orderText(language, 'name')),
            ),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: _orderText(language, 'phoneNumber'),
                prefixIcon: const Icon(Icons.phone_outlined),
              ),
            ),
            TextField(
              controller: customerIdController,
              readOnly: true,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                labelText: _orderText(language, 'serialNumber'),
                prefixIcon: const Icon(Icons.confirmation_number_outlined),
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
                  label: Text(
                    isSaving
                        ? _orderText(language, 'saving')
                        : _orderText(language, 'saveProfile'),
                  ),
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
                  label: Text(
                    isSaving
                        ? _orderText(language, 'saving')
                        : _orderText(language, 'save'),
                  ),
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
    required this.language,
    required this.selected,
    required this.active,
    required this.colorCount,
    required this.price,
    required this.onTap,
  });

  final FabricOption fabric;
  final AppLanguage language;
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
                  language == AppLanguage.english
                      ? '${colorCount == 0 ? 1 : colorCount} کپڑا x ${_money(_parsePrice(price))}'
                      : '${colorCount == 0 ? 1 : colorCount} cloth x ${_money(_parsePrice(price))}',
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
    required this.withClothes,
    required this.content,
    required this.language,
    required this.activeStepIndex,
    required this.selectedFabricId,
    required this.selectedFabricIds,
    required this.selectedColorIdsByFabric,
    required this.fabricPrices,
    required this.urgentCharge,
    required this.orderTotal,
    required this.paymentReceived,
    required this.remainingPayment,
    required this.stylingPreferences,
    required this.deliveryDate,
    required this.instructions,
    required this.finalMode,
  });

  final bool? withClothes;
  final NewOrderContent content;
  final AppLanguage language;
  final int activeStepIndex;
  final String selectedFabricId;
  final Set<String> selectedFabricIds;
  final Map<String, Set<String>> selectedColorIdsByFabric;
  final Map<String, String> fabricPrices;
  final int urgentCharge;
  final int orderTotal;
  final int paymentReceived;
  final int remainingPayment;
  final Map<String, bool> stylingPreferences;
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
        withClothes: withClothes,
        content: content,
        language: language,
        fabricLineItems: fabricLineItems,
        urgentCharge: urgentCharge,
        paymentReceived: paymentReceived,
        remainingPayment: remainingPayment,
        stylingPreferences: stylingPreferences,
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
                _orderText(language, 'orderSummary'),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 14),
              const Divider(color: AppColors.outlineVariant, height: 1),
              const SizedBox(height: 20),
              _SummaryLine(
                label: _orderText(language, 'customer'),
                value: content.customerId.isEmpty
                    ? ''
                    : '${_selectedCustomerName(content)}\n${content.customerId}',
                multiline: true,
              ),
              _SummaryLine(
                label: _orderText(language, 'type'),
                value: withClothes == null
                    ? _orderText(language, 'pendingSelection')
                    : (withClothes == true
                        ? _orderText(language, 'withClothes')
                        : _orderText(language, 'stitchingOnly')),
                valueColor: AppColors.primary,
              ),
              if (withClothes != false) ...[
                _SummaryLine(
                  label: _orderText(language, 'fabric'),
                  value: hasFabricSelection && fabricLineItems.isNotEmpty
                      ? fabricLineItems.map((item) => item.fabric.name).join(', ')
                      : _orderText(language, 'notSelected'),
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
                            language == AppLanguage.english
                                ? '${item.fabric.name}: ${item.quantity} کپڑا x ${_money(item.unitPrice)} = ${_money(item.total)}'
                                : '${item.fabric.name}: ${item.quantity} cloth x ${_money(item.unitPrice)} = ${_money(item.total)}',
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
                      label: _orderText(language, 'baseStitching'),
                      value: _money(content.baseStitchingPrice),
                    ),
                    if (withClothes != false)
                      _SummaryLine(
                        label: _orderText(language, 'fabricPrice'),
                        value: _money(hasFabricSelection ? fabricCost : 0),
                      ),
                    if (urgentCharge > 0)
                      _SummaryLine(
                        label: _orderText(language, 'urgentFee'),
                        value: _money(urgentCharge),
                      ),
                    const Divider(color: AppColors.outlineVariant),
                    _SummaryLine(
                      label: _orderText(language, 'totalPayable'),
                      value: _money(total),
                      bold: true,
                      valueColor: AppColors.primary,
                    ),
                    _SummaryLine(
                      label: _orderText(language, 'payment'),
                      value: _money(paymentReceived),
                    ),
                    _SummaryLine(
                      label: _orderText(language, 'remaining'),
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
        _LastMeasurementsPanel(
          measurements: content.measurements,
          language: language,
        ),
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
    required this.withClothes,
    required this.content,
    required this.language,
    required this.fabricLineItems,
    required this.total,
    required this.urgentCharge,
    required this.paymentReceived,
    required this.remainingPayment,
    required this.stylingPreferences,
    required this.deliveryDate,
    required this.instructions,
  });

  final bool? withClothes;
  final NewOrderContent content;
  final AppLanguage language;
  final List<_FabricLineItem> fabricLineItems;
  final int total;
  final int urgentCharge;
  final int paymentReceived;
  final int remainingPayment;
  final Map<String, bool> stylingPreferences;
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
              if (withClothes != false) ...[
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
              ],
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
                  crossAxisCount: 1,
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
                label: _orderText(language, 'baseStitching'),
                value: _money(content.baseStitchingPrice),
              ),
              if (withClothes != false)
                _DarkPriceLine(
                  label: _orderText(language, 'fabricCost'),
                  value: _money(fabricCost),
                ),
              if (urgentCharge > 0)
                _DarkPriceLine(
                  label: _orderText(language, 'urgentFee'),
                  value: _money(urgentCharge),
                ),
              _DarkPriceLine(
                label: _orderText(language, 'paymentPaid'),
                value: _money(paymentReceived),
              ),
              _DarkPriceLine(
                label: _orderText(language, 'remaining'),
                value: _money(remainingPayment),
              ),
              if (deliveryDate.trim().isNotEmpty)
                _DarkPriceLine(label: 'Delivery Date', value: deliveryDate),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      _orderText(language, 'totalPayable'),
                      style: const TextStyle(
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
          withClothes: withClothes,
          content: content,
          fabricLineItems: fabricLineItems,
          fabricCost: fabricCost,
          orderTotal: total,
          paymentReceived: paymentReceived,
          remainingPayment: remainingPayment,
          urgentCharge: urgentCharge,
          stylingPreferences: stylingPreferences,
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
  const _LastMeasurementsPanel({
    required this.measurements,
    required this.language,
  });

  final List<MeasurementInput> measurements;
  final AppLanguage language;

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
                _orderText(language, 'lastMeasurements'),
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
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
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
  required Map<String, bool> stylingPreferences,
  required String deliveryDate,
  required String instructions,
  bool? withClothes,
  String shopName = 'Khattak Clothes House',
}) {
  final isWithClothes = withClothes ?? fabricLineItems.isNotEmpty;
  final customer = _selectedCustomer(content);
  final fabricRows = fabricLineItems.isEmpty
      ? '<div class="muted">No fabric selected</div>'
      : fabricLineItems.map((item) {
          final colors = item.colors.map((color) => color.name).join(', ');
          return '''
            <div class="item">
              <div class="fabric-side">
                <span>Fabric</span>
                <strong>${_html(item.fabric.name)}</strong>
                <span>${item.quantity} x ${_money(item.unitPrice)}</span>
              </div>
              <div class="color-side">
                <span>Color</span>
                <strong>${_html(colors.isEmpty ? '-' : colors)}</strong>
                <b>${_money(item.total)}</b>
              </div>
            </div>
          ''';
        }).join();
  final fabricBlock = !isWithClothes
      ? ''
      : '''
        <div class="section">
          <h2>Fabric</h2>
          $fabricRows
        </div>
      ''';
  final measurements = content.measurements
      .where((item) => item.value.trim().isNotEmpty)
      .toList();
  final measurementRows = measurements.isEmpty
      ? '<div class="muted">No measurements entered</div>'
      : measurements.map((item) {
          return '''
            <div class="measure">
              <span>${_html(item.label)}</span>
              <b>${_html(item.value)}${_html(item.unit)}</b>
            </div>
          ''';
        }).join();
  final name = customer?.name ?? '';
  final serial = content.customerId;
  final delivery = deliveryDate.isEmpty ? '-' : deliveryDate;
  final selectedPreferences = stylingPreferences.entries
      .where((entry) => entry.value)
      .map((entry) => entry.key)
      .toList();
  final preferenceRows = selectedPreferences.isEmpty
      ? '<div class="muted">No styling preferences selected</div>'
      : selectedPreferences.map((label) {
          return '<div class="pref"><span>${_html(label)}</span><b>Yes</b></div>';
        }).join();
  final preferencesBlock =
      '''
    <div class="section">
      <h2>Styling Preferences</h2>
      <div class="pref-grid">$preferenceRows</div>
    </div>
  ''';
  final instructionBlock = instructions.trim().isEmpty
      ? ''
      : '''
        <div class="section">
          <h2>Instructions</h2>
          <p class="note">${_html(instructions.trim())}</p>
        </div>
      ''';
  final tailorPaymentRows =
      '''
    <div class="line total"><span>Total Payment</span><b>${_money(orderTotal)}</b></div>
    <div class="line"><span>Remaining</span><b>${_money(remainingPayment)}</b></div>
  ''';

  String copy({required bool tailor}) {
    if (tailor) {
      return '''
        <section class="copy tailor">
          <div class="copy-title">TAILOR COPY</div>
          <div class="receipt-head">
            <div>
              <span>Name</span>
              <b>${_html(name)}</b>
            </div>
            <div class="right">
              <span>Serial</span>
              <b>${_html(serial)}</b>
            </div>
          </div>
          <div class="delivery-row">
            <span>Delivery Date</span>
            <b>${_html(delivery)}</b>
          </div>
          <div class="section"><h2>Measurements</h2><div class="measure-grid">$measurementRows</div></div>
          $fabricBlock
          $preferencesBlock
          <div class="section">
            <h2>Payment</h2>
            $tailorPaymentRows
          </div>
          $instructionBlock
        </section>
      ''';
    }

    final customerPaymentRows = '''
      <div class="line total"><span>Total Payable</span><b>${_money(orderTotal)}</b></div>
      <div class="line"><span>Paid Payment</span><b>${_money(paymentReceived)}</b></div>
      <div class="line"><span>Remaining</span><b>${_money(remainingPayment)}</b></div>
    ''';

    final baseUrl = 'https://tailorwebpanel.web.app';
    final trackingUrl = '$baseUrl/?order=${Uri.encodeComponent(serial)}';
    final qrSvg = generateQrSvgString(trackingUrl, size: 100);

    final qrBlock = '''
      <div class="qr-block">
        $qrSvg
        <div class="qr-text">Scan QR Code to Track Clothes Progress Live</div>
      </div>
    ''';

    return '''
      <section class="copy customer">
        <div class="copy-title">CUSTOMER COPY</div>
        <div class="receipt-head">
          <div>
            <span>Name</span>
            <b>${_html(name)}</b>
          </div>
          <div class="right">
            <span>Serial</span>
            <b>${_html(serial)}</b>
          </div>
        </div>
        <div class="delivery-row">
          <span>Delivery Date</span>
          <b>${_html(delivery)}</b>
        </div>
        $fabricBlock
        <div class="section">
          <h2>Payment Summary</h2>
          $customerPaymentRows
        </div>
        $qrBlock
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
        @page { size: A4; margin: 8mm; }
        * { box-sizing: border-box; }
        body {
          background: #f2f2f2;
          color: #111;
          font-family: "Courier New", Courier, monospace;
          font-size: 10px;
          line-height: 1.25;
          margin: 0;
          padding: 10px;
        }
        .paper {
          background: #fff;
          box-shadow: 0 10px 30px rgba(0,0,0,.18);
          margin: 0 auto;
          max-width: 360px;
          min-height: calc(297mm - 16mm);
          padding: 14px 16px;
        }
        .brand {
          border-bottom: 1px dashed #111;
          margin-bottom: 8px;
          padding-bottom: 8px;
          text-align: center;
        }
        .brand h1 {
          font-family: Arial, sans-serif;
          font-size: 22px;
          letter-spacing: 1px;
          margin: 0;
        }
        .brand p { margin: 3px 0 0; }
        .copy {
          border-bottom: 1px dashed #111;
          page-break-inside: avoid;
          padding: 8px 0 10px;
        }
        .copy.customer { border-bottom: 0; }
        .copy-title {
          background: #111;
          color: #fff;
          font-family: Arial, sans-serif;
          font-size: 11px;
          font-weight: 700;
          letter-spacing: 1px;
          margin: 0 auto 8px;
          padding: 4px 8px;
          text-align: center;
          width: max-content;
        }
        .receipt-head,
        .delivery-row,
        .line,
        .item,
        .measure,
        .pref {
          display: flex;
          justify-content: space-between;
          gap: 10px;
        }
        .receipt-head {
          align-items: flex-start;
          margin-bottom: 4px;
        }
        .receipt-head > div,
        .delivery-row > span,
        .delivery-row > b {
          min-width: 0;
        }
        .receipt-head > div {
          display: flex;
          flex-direction: column;
          max-width: 50%;
        }
        .receipt-head .right {
          align-items: flex-end;
          text-align: right;
        }
        .delivery-row {
          border-bottom: 1px dotted #aaa;
          padding-bottom: 5px;
        }
        .receipt-head span,
        .delivery-row span,
        .line span,
        .measure span,
        .pref span,
        .item span,
        .muted {
          color: #555;
        }
        h2 {
          border-bottom: 1px dotted #aaa;
          font-family: Arial, sans-serif;
          font-size: 10px;
          letter-spacing: .8px;
          margin: 8px 0 5px;
          padding-bottom: 3px;
          text-transform: uppercase;
        }
        .measure-grid {
          display: grid;
          gap: 4px 8px;
          grid-template-columns: repeat(3, 1fr);
        }
        .pref-grid {
          display: grid;
          gap: 3px 10px;
          grid-template-columns: 1fr;
        }
        .measure b,
        .pref b,
        .line b {
          font-weight: 700;
          text-align: right;
        }
        .receipt-head b,
        .delivery-row b {
          font-weight: 700;
          overflow-wrap: anywhere;
        }
        .item {
          align-items: flex-start;
          border-bottom: 1px dotted #ddd;
          padding: 4px 0;
        }
        .item div {
          display: flex;
          flex-direction: column;
          min-width: 0;
        }
        .fabric-side,
        .color-side {
          width: 50%;
        }
        .color-side {
          align-items: flex-end;
          text-align: right;
        }
        .item b { white-space: normal; }
        .line {
          border-bottom: 1px dotted #ddd;
          padding: 3px 0;
        }
        .line.total {
          border-bottom: 1px dashed #111;
          border-top: 1px dashed #111;
          font-size: 11px;
          margin: 4px 0;
          padding: 5px 0;
        }
        .qr-block {
          border-top: 1px dashed #111;
          margin-top: 10px;
          padding-top: 8px;
          text-align: center;
        }
        .qr-block img {
          display: block;
          margin: 0 auto 4px;
        }
        .qr-text {
          color: #222;
          font-family: Arial, sans-serif;
          font-size: 8.5px;
          font-weight: 700;
          letter-spacing: 0.2px;
        }
        .note {
          margin: 0;
          white-space: pre-wrap;
        }
        .thanks {
          border-top: 1px dashed #111;
          font-family: Arial, sans-serif;
          font-size: 10px;
          font-weight: 700;
          margin-top: 10px;
          padding-top: 8px;
          text-align: center;
        }
        @media print {
          body { background: #fff; padding: 0; }
          .paper {
            box-shadow: none;
            margin: 0 auto;
            max-width: 360px;
            min-height: auto;
            padding: 0;
          }
        }
      </style>
    </head>
    <body>
      <main class="paper">
        <header class="brand">
          <h1>${_html(shopName.isEmpty ? "Khattak Clothes House" : shopName)}</h1>
          <p>Quality Tailoring Receipt</p>
        </header>
        ${copy(tailor: true)}
        ${copy(tailor: false)}
        <div class="thanks">Thank you for your order</div>
      </main>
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

String _orderText(AppLanguage language, String key) {
  return switch (key) {
    'searchCustomer' => 'Search Customer',
    'createCustomer' => 'Create Customer',
    'continueToFabric' => 'Continue to Fabric',
    'cancel' => 'Cancel',
    'noMatchingCustomer' =>
      'No matching customer found. Create a new customer below.',
    'searchByNamePhoneId' => 'Search by name, phone or ID...',
    'name' => 'Name',
    'phoneNumber' => 'Phone Number',
    'serialNumber' => 'Serial Number',
    'saveProfile' => 'Save Profile',
    'save' => 'Save',
    'saving' => 'Saving...',
    'fabricColors' => 'Fabric & Colors',
    'fabricColorsSubtitle' =>
      'Select fabric categories, enter each category price, then choose colors for the active category.',
    'fabricType' => 'Fabric Type',
    'fabricPrice' => 'Fabric Price',
    'for' => 'For',
    'perCloth' => 'per cloth',
    'enterFabricPrice' => 'Enter fabric price',
    'availableColors' => 'Available Colors',
    'next' => 'Next',
    'orderSummary' => 'Order Summary',
    'customer' => 'Customer',
    'type' => 'Type',
    'pendingSelection' => 'Pending Selection',
    'fabric' => 'Fabric',
    'notSelected' => 'Not Selected',
    'baseStitching' => 'Base Stitching',
    'fabricCost' => 'Fabric Cost',
    'urgentFee' => 'Urgent Fee',
    'totalPayable' => 'Total Payable',
    'payment' => 'Payment',
    'paymentPaid' => 'Payment Paid',
    'remaining' => 'Remaining',
    'lastMeasurements' => 'Last Measurements',
    'addMeasurements' => 'Add Measurements',
    'measurementIntroPrefix' =>
      'Select a template or enter custom measurements for ',
    'measurementTemplate' => 'Measurement Template',
    'adultMale' => 'Adult Male',
    'child' => 'Child',
    'backToFabric' => 'Back to Fabric',
    'saveAsDraft' => 'Save as Draft',
    'continueToDetails' => 'Continue to Details',
    'stylingPreferences' => 'STYLING PREFERENCES',
    'additionalNotes' => 'ADDITIONAL NOTES',
    'additionalNotesHint' =>
      'e.g. Loose fit for the trousers, specific button style requested...',
    'selectOrderType' => 'Select Order Type',
    'selectOrderTypeSubtitle' =>
      'Please select whether this order includes fabric or is stitching only.',
    'withClothes' => 'Clothes',
    'withClothesDesc' => 'Fabric included from stock',
    'withoutClothes' => 'Without Clothes',
    'withoutClothesDesc' => 'Stitching only (Customer\'s own fabric)',
    'stitchingOnly' => 'Stitching Only',
    'orderDetailsFinalization' => 'Order Details & Finalization',
    'orderDetailsSubtitle' => 'Review the summary and add specific tailoring instructions to finalize the order.',
    'specialInstructions' => 'Special Instructions',
    'tailoringNotes' => 'Tailoring Notes & Fabric Handling',
    'tailoringNotesHint' => 'E.g., Contrast stitching on buttons, specific embroidery pattern on cuffs, handle delicate silk with extra care...',
    'jobCardNotice' => "These notes will be printed on the tailor's job card.",
    'orderTimeline' => 'Order Timeline',
    'requestedDeliveryDate' => 'Requested Delivery Date',
    'selectDeliveryDate' => 'Select delivery date',
    'urgentProcessing' => 'Urgent Processing',
    'paymentReceivedLabel' => 'Payment Received',
    'backToMeasures' => 'Back to Measures',
    'completeOrderInvoice' => 'Complete Order & Generate Invoice',
    'urgentOrderLabel' => 'Urgent Order',
    'urgentOrderDesc' => 'Priority stitching & express handling',
    'urgentPriceLabel' => 'Urgent Price',
    _ => key,
  };
}

void _showOrderTypeDialog(BuildContext context, DashboardViewModel viewModel) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      final language = viewModel.language;
      final textDirection = language == AppLanguage.english ? TextDirection.rtl : TextDirection.ltr;
      return Directionality(
        textDirection: textDirection,
        child: Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          backgroundColor: AppColors.background,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 12),
                      Text(
                        _orderText(language, 'selectOrderType'),
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppColors.onSurface,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _orderText(language, 'selectOrderTypeSubtitle'),
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 28),
                      Row(
                        children: [
                          Expanded(
                            child: _OrderTypeCard(
                              title: _orderText(language, 'withClothes'),
                              subtitle: _orderText(language, 'withClothesDesc'),
                              icon: Icons.checkroom_outlined,
                              onTap: () {
                                viewModel.setWithClothes(true);
                                Navigator.of(context).pop();
                              },
                            ),
                          ),
                          const SizedBox(width: 18),
                          Expanded(
                            child: _OrderTypeCard(
                              title: _orderText(language, 'withoutClothes'),
                              subtitle: _orderText(language, 'withoutClothesDesc'),
                              icon: Icons.straighten_outlined,
                              onTap: () {
                                viewModel.setWithClothes(false);
                                Navigator.of(context).pop();
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 12,
                  right: textDirection == TextDirection.ltr ? 12 : null,
                  left: textDirection == TextDirection.rtl ? 12 : null,
                  child: IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      Navigator.of(context).pop();
                      viewModel.selectSection('dashboard');
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _OrderTypeCard extends StatelessWidget {
  const _OrderTypeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.outlineVariant, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.surfaceContainer,
              child: Icon(icon, color: AppColors.primary, size: 28),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.onSurface,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
