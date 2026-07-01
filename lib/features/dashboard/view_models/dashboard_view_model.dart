import 'package:flutter/material.dart';

import '../../../core/config/app_content.dart';

class DashboardViewModel extends ChangeNotifier {
  DashboardViewModel({required this.appContent});

  final AppContent appContent;
  String _selectedSectionId = 'dashboard';
  int _newOrderStepIndex = 0;
  String _selectedFabricId = 'wool';
  String _fabricPrice = '0';
  bool _showNewCustomerProfile = false;
  final Set<String> _selectedColorIds = {'navy'};
  final Set<int> _completedNewOrderSteps = {};

  BrandContent get brand => appContent.brand;
  DashboardContent get content => appContent.dashboard;
  CustomerContent get customers => appContent.customers;
  NewOrderContent get newOrder => appContent.newOrder;
  OrderContent get orderContent => appContent.orders;
  InvoiceContent get invoices => appContent.invoices;
  ReportContent get reports => appContent.reports;
  SettingsContent get settings => appContent.settings;
  String get selectedSectionId => _selectedSectionId;
  int get newOrderStepIndex => _newOrderStepIndex;
  String get selectedFabricId => _selectedFabricId;
  String get fabricPrice => _fabricPrice;
  bool get showNewCustomerProfile => _showNewCustomerProfile;
  Set<String> get selectedColorIds => Set.unmodifiable(_selectedColorIds);
  Set<int> get completedNewOrderSteps =>
      Set.unmodifiable(_completedNewOrderSteps);
  String get selectedTitle {
    return navItems.firstWhere((item) => item.id == _selectedSectionId).label;
  }

  String get searchHint {
    return switch (_selectedSectionId) {
      'customers' => customers.searchHint,
      'new_order' => newOrder.searchHint,
      'measurements' => newOrder.searchHint,
      'orders' => orderContent.searchHint,
      'invoices' => invoices.searchHint,
      'reports' => reports.searchHint,
      'settings' => settings.searchHint,
      _ => content.searchHint,
    };
  }

  List<NavItem> get navItems => content.navItems;
  List<DashboardStat> get stats => content.stats;
  List<RecentOrder> get orders => content.orders;

  void selectSection(String sectionId) {
    if (_selectedSectionId == sectionId) return;
    _selectedSectionId = sectionId;
    if (sectionId == 'new_order') {
      _newOrderStepIndex = 0;
    } else if (sectionId == 'measurements') {
      _newOrderStepIndex = 2;
    }
    notifyListeners();
  }

  void selectNewOrderStep(int index) {
    if (_newOrderStepIndex == index) return;
    _newOrderStepIndex = index;
    notifyListeners();
  }

  void completeNewOrderStep(int index) {
    if (_completedNewOrderSteps.contains(index)) return;
    _completedNewOrderSteps.add(index);
    notifyListeners();
  }

  void completeOrderAndReset() {
    _completedNewOrderSteps.addAll({0, 1, 2, 3});
    _resetNewOrderDraft();
    notifyListeners();
  }

  void selectFabric(String fabricId) {
    if (_selectedFabricId == fabricId) return;
    _selectedFabricId = fabricId;
    notifyListeners();
  }

  void updateFabricPrice(String value) {
    _fabricPrice = value;
    notifyListeners();
  }

  void toggleNewCustomerProfile() {
    _showNewCustomerProfile = !_showNewCustomerProfile;
    notifyListeners();
  }

  void toggleFabricColor(String colorId) {
    if (_selectedColorIds.contains(colorId)) {
      if (_selectedColorIds.length == 1) return;
      _selectedColorIds.remove(colorId);
    } else {
      _selectedColorIds.add(colorId);
    }
    notifyListeners();
  }

  void _resetNewOrderDraft() {
    _newOrderStepIndex = 0;
    _selectedFabricId = 'wool';
    _fabricPrice = '0';
    _showNewCustomerProfile = false;
    _selectedColorIds
      ..clear()
      ..add('navy');
    _completedNewOrderSteps.clear();
  }
}
