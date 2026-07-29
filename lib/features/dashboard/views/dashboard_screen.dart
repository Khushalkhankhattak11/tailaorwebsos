import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/config/app_content.dart';
import '../../../core/theme/app_colors.dart';
import '../view_models/dashboard_view_model.dart';
import '../widgets/app_shell_sidebar.dart';
import '../widgets/customer_content_view.dart';
import '../widgets/dashboard_top_bar.dart';
import '../widgets/invoice_content_view.dart';
import '../widgets/measurement_content_view.dart';
import '../widgets/new_order_flow_view.dart';
import '../widgets/order_content_view.dart';
import '../widgets/recent_orders_panel.dart';
import '../widgets/report_content_view.dart';
import '../widgets/settings_content_view.dart';
import '../widgets/stat_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _mobileMenuOpen = false;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DashboardViewModel>();
    if (viewModel.isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final textDirection = viewModel.language == AppLanguage.english
        ? TextDirection.rtl
        : TextDirection.ltr;

    return Directionality(
      textDirection: textDirection,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 900;
          final sidebarVisible = isDesktop || _mobileMenuOpen;

          return Scaffold(
            backgroundColor: AppColors.background,
            body: Stack(
              children: [
                Row(
                  children: [
                    AppShellSidebar(
                      brand: viewModel.brand,
                      items: viewModel.navItems,
                      language: viewModel.language,
                      selectedItemId: viewModel.selectedSectionId,
                      onItemSelected: viewModel.selectSection,
                      expanded: isDesktop,
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          DashboardTopBar(
                            searchHint: viewModel.searchHint,
                            adminName: viewModel.adminName,
                            adminEmail: viewModel.adminEmail,
                            language: viewModel.language,
                            showMenuButton: !isDesktop,
                            onMenuPressed: () {
                              setState(() => _mobileMenuOpen = true);
                            },
                            onLanguageChanged: viewModel.updateLanguage,
                          ),
                          Expanded(
                            child: SingleChildScrollView(
                              padding: EdgeInsets.all(isDesktop ? 32 : 16),
                              child: _DashboardBody(viewModel: viewModel),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (!isDesktop && sidebarVisible) ...[
                  Positioned.fill(
                    child: GestureDetector(
                      onTap: () => setState(() => _mobileMenuOpen = false),
                      child: Container(
                        color: Colors.black.withValues(alpha: 0.2),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    bottom: 0,
                    left: textDirection == TextDirection.ltr ? 0 : null,
                    right: textDirection == TextDirection.rtl ? 0 : null,
                    child: AppShellSidebar(
                      brand: viewModel.brand,
                      items: viewModel.navItems,
                      language: viewModel.language,
                      selectedItemId: viewModel.selectedSectionId,
                      onItemSelected: (sectionId) {
                        viewModel.selectSection(sectionId);
                        setState(() => _mobileMenuOpen = false);
                      },
                      expanded: true,
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class _DashboardBody extends StatelessWidget {
  const _DashboardBody({required this.viewModel});

  final DashboardViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return switch (viewModel.selectedSectionId) {
      'dashboard' => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _DashboardHeader(content: viewModel.content),
          const SizedBox(height: 24),
          _StatsGrid(stats: viewModel.stats),
          const SizedBox(height: 24),
          RecentOrdersPanel(
            orders: viewModel.orders,
            language: viewModel.language,
            onViewAll: () => viewModel.selectSection('orders'),
          ),
        ],
      ),
      'customers' => CustomerContentView(
        content: viewModel.customers,
        language: viewModel.language,
        onCustomerDeleted: viewModel.deleteCustomer,
      ),
      'new_order' => NewOrderFlowView(
        withClothes: viewModel.withClothes,
        content: viewModel.newOrder,
        language: viewModel.language,
        activeStepIndex: viewModel.newOrderStepIndex,
        completedStepIndexes: viewModel.completedNewOrderSteps,
        selectedFabricId: viewModel.selectedFabricId,
        selectedMeasurementTemplate: viewModel.selectedMeasurementTemplate,
        selectedFabricIds: viewModel.selectedFabricIds,
        selectedCustomerId: viewModel.selectedCustomerId,
        selectedColorIds: viewModel.selectedColorIds,
        selectedColorIdsByFabric: viewModel.selectedColorIdsByFabric,
        fabricPrice: viewModel.fabricPrice,
        fabricPrices: viewModel.fabricPrices,
        customerSearchQuery: viewModel.customerSearchQuery,
        showNewCustomerProfile: viewModel.showNewCustomerProfile,
        isSavingCustomer: viewModel.isSavingCustomer,
        urgentOrder: viewModel.urgentOrder,
        urgentCharge: viewModel.urgentCharge,
        orderTotal: viewModel.orderTotal,
        paymentReceived: viewModel.paymentReceived,
        remainingPayment: viewModel.remainingPayment,
        stylingPreferences: viewModel.stylingPreferences,
        customerSearchController: viewModel.customerSearchController,
        newCustomerNameController: viewModel.newCustomerNameController,
        newCustomerPhoneController: viewModel.newCustomerPhoneController,
        newCustomerIdController: viewModel.newCustomerIdController,
        paymentReceivedController: viewModel.paymentReceivedController,
        deliveryDateController: viewModel.deliveryDateController,
        instructionsController: viewModel.instructionsController,
        urgentChargeController: viewModel.urgentChargeController,
        onStepSelected: viewModel.selectNewOrderStep,
        onStepCompleted: viewModel.completeNewOrderStep,
        onCustomerSearchChanged: viewModel.updateCustomerSearch,
        onCustomerSelected: viewModel.selectCustomer,
        onFabricSelected: viewModel.selectFabric,
        onColorToggled: viewModel.toggleFabricColor,
        onFabricPriceChanged: viewModel.updateFabricPrice,
        onMeasurementTemplateSelected: viewModel.selectMeasurementTemplate,
        onMeasurementChanged: viewModel.updateMeasurementValue,
        onPaymentReceivedChanged: viewModel.updatePaymentReceived,
        onDeliveryDateChanged: viewModel.updateDeliveryDate,
        onInstructionsChanged: viewModel.updateInstructions,
        onUrgentOrderChanged: viewModel.toggleUrgentOrder,
        onUrgentChargeChanged: viewModel.updateUrgentCharge,
        onStylingPreferenceToggled: viewModel.toggleStylingPreference,
        onNewCustomerProfileToggled: viewModel.toggleNewCustomerProfile,
        onNewCustomerDraftCleared: viewModel.clearNewCustomerDraft,
        onNewCustomerProfileSaved: viewModel.saveNewCustomerProfile,
        onOrderCompleted: viewModel.completeOrderAndReset,
      ),
      'orders' => OrderContentView(
        content: viewModel.orderContent,
        language: viewModel.language,
        selectedFilter: viewModel.selectedOrderFilter,
        onFilterSelected: viewModel.selectOrderFilter,
        onOrderStatusChanged: viewModel.updateOrderStatus,
      ),
      'measurements' => MeasurementContentView(
        customers: viewModel.allCustomers,
        selectedCustomer: viewModel.selectedCustomer,
        measurements: viewModel.selectedCustomerMeasurements,
        language: viewModel.language,
        onCustomerSelected: viewModel.selectCustomer,
        onMeasurementChanged: viewModel.updateMeasurementValue,
        onMeasurementsSaved: viewModel.saveSelectedCustomerMeasurements,
        onMeasurementsDeleted: viewModel.deleteSelectedCustomerMeasurements,
      ),
      'invoices' => InvoiceContentView(
        content: viewModel.invoices,
        language: viewModel.language,
      ),
      'reports' => ReportContentView(
        content: viewModel.reports,
        language: viewModel.language,
      ),
      'settings' => SettingsContentView(
        content: viewModel.settings,
        language: viewModel.language,
        onToggleSetting: viewModel.toggleSetting,
        onLanguageChanged: viewModel.updateLanguage,
      ),
      _ => _ComingSoonSection(title: viewModel.selectedTitle),
    };
  }
}

class _ComingSoonSection extends StatelessWidget {
  const _ComingSoonSection({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.78),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'This module is ready to connect when its workflow is built.',
            style: TextStyle(color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({required this.content});

  final DashboardContent content;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 16,
      runSpacing: 16,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                content.greeting,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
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
          children: [
            OutlinedButton.icon(
              onPressed: () {
                context.read<DashboardViewModel>().selectSection('customers');
              },
              icon: const Icon(Icons.person_add_alt_outlined),
              label: Text(content.primaryAction),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(148, 48),
                side: const BorderSide(color: AppColors.outlineVariant),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            FilledButton.icon(
              onPressed: () {
                context.read<DashboardViewModel>().selectSection('new_order');
              },
              icon: const Icon(Icons.add_circle_outline),
              label: Text(content.secondaryAction),
              style: FilledButton.styleFrom(minimumSize: const Size(132, 48)),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({required this.stats});

  final List<DashboardStat> stats;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 1100
            ? 4
            : constraints.maxWidth >= 640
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
