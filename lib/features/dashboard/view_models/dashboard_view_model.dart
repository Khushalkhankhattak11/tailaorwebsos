import 'package:flutter/material.dart';

import '../../../core/config/app_content.dart';
import '../../auth/data/auth_repository.dart';
import '../data/dashboard_repository.dart';

class DashboardViewModel extends ChangeNotifier {
  DashboardViewModel({
    required this.appContent,
    required this.dashboardRepository,
  }) {
    newCustomerIdController.text = _newCustomerId();
    _loadDashboardData();
  }

  final AppContent appContent;
  final DashboardRepository dashboardRepository;
  AppLanguage _language = AppLanguage.urdu;
  String _selectedSectionId = 'dashboard';
  int _newOrderStepIndex = 0;
  String _selectedFabricId = 'wool';
  String _selectedOrderFilter = 'All';
  String _customerSearchQuery = '';
  String? _selectedCustomerId;
  bool _urgentOrder = false;
  bool _isLoading = true;
  bool _isSavingCustomer = false;
  bool _showNewCustomerProfile = false;
  final Map<String, String> _fabricPrices = {'wool': '0'};
  final Map<String, Set<String>> _fabricColorIds = {
    'wool': {'navy'},
  };
  final Set<int> _completedNewOrderSteps = {};
  final Map<String, String> _measurementDraft = {};
  final Map<String, bool> _stylingPreferences = {
    'Side Pockets': false,
    'Front Pocket': true,
    'Double Stitch': false,
    'Hard Collar': false,
  };
  DashboardData _dashboardData = DashboardData.empty();
  AuthSession? _authSession;
  final customerSearchController = TextEditingController();
  final newCustomerNameController = TextEditingController();
  final newCustomerPhoneController = TextEditingController();
  final newCustomerIdController = TextEditingController();
  final paymentReceivedController = TextEditingController();
  final deliveryDateController = TextEditingController();
  final instructionsController = TextEditingController();

  AppContent get _content => AppContentRepository().load(language: _language);
  AppLanguage get language => _language;
  BrandContent get brand => _content.brand;
  DashboardContent get content => _content.dashboard;
  String get adminName => _authSession?.fullName ?? content.adminName;
  String get adminRole => _authSession?.role ?? content.adminRole;
  CustomerContent get customers => _customerContent();
  NewOrderContent get newOrder => _newOrderContent();
  OrderContent get orderContent => _orderContent();
  InvoiceContent get invoices => _invoiceContent();
  ReportContent get reports => _reportContent();
  SettingsContent get settings => _settingsContent();
  String get selectedSectionId => _selectedSectionId;
  int get newOrderStepIndex => _newOrderStepIndex;
  String get selectedFabricId => _selectedFabricId;
  String get fabricPrice => _fabricPrices[_selectedFabricId] ?? '0';
  Set<String> get selectedFabricIds => Set.unmodifiable(_fabricPrices.keys);
  Map<String, String> get fabricPrices => Map.unmodifiable(_fabricPrices);
  Map<String, Set<String>> get selectedColorIdsByFabric => {
    for (final entry in _fabricColorIds.entries)
      entry.key: Set.unmodifiable(entry.value),
  };
  String get selectedOrderFilter => _selectedOrderFilter;
  String get customerSearchQuery => _customerSearchQuery;
  String? get selectedCustomerId => _selectedCustomerId;
  bool get urgentOrder => _urgentOrder;
  int get urgentCharge => _urgentOrder ? 400 : 0;
  int get orderTotal =>
      _selectedFabricTotal() +
      _content.newOrder.baseStitchingPrice +
      urgentCharge;
  int get paymentReceived => _amountValue(paymentReceivedController.text);
  int get remainingPayment =>
      (orderTotal - paymentReceived).clamp(0, orderTotal);
  Map<String, bool> get stylingPreferences =>
      Map.unmodifiable(_stylingPreferences);
  bool get isLoading => _isLoading;
  bool get isSavingCustomer => _isSavingCustomer;
  bool get showNewCustomerProfile => _showNewCustomerProfile;
  Set<String> get selectedColorIds =>
      Set.unmodifiable(_fabricColorIds[_selectedFabricId] ?? const {});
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
  List<DashboardStat> get stats => _dashboardStats();
  List<RecentOrder> get orders => _recentOrders();
  List<CustomerRecord> get allCustomers =>
      List.unmodifiable(_dashboardData.customers);
  CustomerRecord? get selectedCustomer => _customerById(_selectedCustomerId);
  List<MeasurementInput> get selectedCustomerMeasurements =>
      _currentMeasurements();

  Future<void> refresh() => _loadDashboardData();

  Future<void> updateLanguage(AppLanguage language) async {
    if (_language == language) return;
    _language = language;
    _selectedOrderFilter = _content.orders.filters.first;
    notifyListeners();
    await dashboardRepository.updateSetting(
      key: 'language',
      value: language.label,
    );
  }

  void updateAuthSession(AuthSession? session) {
    if (_authSession?.uid == session?.uid &&
        _authSession?.email == session?.email &&
        _authSession?.fullName == session?.fullName &&
        _authSession?.role == session?.role &&
        _authSession?.approved == session?.approved) {
      return;
    }
    _authSession = session;
    notifyListeners();
  }

  void selectSection(String sectionId) {
    if (_selectedSectionId == sectionId) return;
    _selectedSectionId = sectionId;
    if (sectionId == 'new_order') {
      _newOrderStepIndex = 0;
      if (newCustomerIdController.text.isEmpty) {
        newCustomerIdController.text = _newCustomerId();
      }
    } else if (sectionId == 'measurements') {
      _newOrderStepIndex = 2;
    }
    notifyListeners();
  }

  void selectOrderFilter(String filter) {
    if (_selectedOrderFilter == filter) return;
    _selectedOrderFilter = filter;
    notifyListeners();
  }

  Future<void> updateOrderStatus(String orderNo, String status) async {
    final orderIndex = _dashboardData.orders.indexWhere(
      (order) => order.orderNo == orderNo,
    );
    if (orderIndex == -1) return;

    final updatedOrder = _dashboardData.orders[orderIndex].copyWith(
      status: status,
    );
    final updatedOrders = [..._dashboardData.orders];
    updatedOrders[orderIndex] = updatedOrder;
    _dashboardData = DashboardData(
      customers: _dashboardData.customers.map(_localizedCustomer).toList(),
      orders: updatedOrders,
      invoices: _dashboardData.invoices,
      settings: _dashboardData.settings,
    );
    notifyListeners();
    await dashboardRepository.saveOrder(updatedOrder);
  }

  void updateCustomerSearch(String value) {
    _customerSearchQuery = value;
    if (customerSearchController.text != value) {
      customerSearchController.text = value;
    }
    final filtered = _filteredNewOrderCustomers();
    if (_selectedCustomerId != null &&
        !filtered.any(
          (customer) => customer.customerId == _selectedCustomerId,
        )) {
      _selectedCustomerId = filtered.isEmpty ? null : filtered.first.customerId;
      _resetMeasurementDraftFromSelectedCustomer();
    }
    notifyListeners();
  }

  void selectCustomer(String customerId) {
    if (_selectedCustomerId == customerId) return;
    _selectedCustomerId = customerId;
    _resetMeasurementDraftFromSelectedCustomer();
    notifyListeners();
  }

  void updateMeasurementValue(String label, String value) {
    _measurementDraft[label.toLowerCase()] = value;
    notifyListeners();
  }

  Future<void> saveSelectedCustomerMeasurements() async {
    final selectedCustomer = _customerById(_selectedCustomerId);
    if (selectedCustomer == null) return;

    final updatedCustomer = _customerWithMeasurements(
      selectedCustomer,
      _currentMeasurements(),
    );
    _replaceCustomer(updatedCustomer);
    notifyListeners();
    await dashboardRepository.saveCustomer(updatedCustomer);
  }

  Future<void> deleteSelectedCustomerMeasurements() async {
    final selectedCustomer = _customerById(_selectedCustomerId);
    if (selectedCustomer == null) return;

    _measurementDraft.clear();
    final updatedCustomer = _customerWithMeasurements(
      selectedCustomer,
      const [],
    );
    _replaceCustomer(updatedCustomer);
    notifyListeners();
    await dashboardRepository.saveCustomer(updatedCustomer);
  }

  void updatePaymentReceived(String value) {
    notifyListeners();
  }

  void updateDeliveryDate(String value) {
    notifyListeners();
  }

  void updateInstructions(String value) {
    notifyListeners();
  }

  void toggleUrgentOrder(bool value) {
    _urgentOrder = value;
    notifyListeners();
  }

  void toggleStylingPreference(String label) {
    _stylingPreferences[label] = !(_stylingPreferences[label] ?? false);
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
    _saveDraftOrder();
    _resetNewOrderDraft();
    notifyListeners();
  }

  void selectFabric(String fabricId) {
    _fabricPrices.putIfAbsent(fabricId, () => '0');
    _fabricColorIds.putIfAbsent(fabricId, () => {'navy'});
    if (_selectedFabricId == fabricId) {
      notifyListeners();
      return;
    }
    _selectedFabricId = fabricId;
    notifyListeners();
  }

  void updateFabricPrice(String value) {
    _fabricPrices[_selectedFabricId] = value;
    notifyListeners();
  }

  void toggleNewCustomerProfile() {
    _showNewCustomerProfile = !_showNewCustomerProfile;
    if (_showNewCustomerProfile && newCustomerIdController.text.isEmpty) {
      newCustomerIdController.text = _newCustomerId();
    }
    notifyListeners();
  }

  Future<void> saveNewCustomerProfile() async {
    final name = newCustomerNameController.text.trim();
    final phone = newCustomerPhoneController.text.replaceAll(
      RegExp(r'[^0-9]'),
      '',
    );
    final typedId = newCustomerIdController.text.trim();
    if (name.isEmpty || phone.isEmpty) return;

    _isSavingCustomer = true;
    notifyListeners();

    final customer = CustomerRecord(
      name: name,
      phone: phone,
      customerId: typedId.isEmpty
          ? 'CUS-${DateTime.now().millisecondsSinceEpoch}'
          : typedId,
      lastOrder: 'No orders yet',
      totalOrders: '0 orders',
      status: 'Active',
    );
    _dashboardData = DashboardData(
      customers: [
        customer,
        ..._dashboardData.customers.where(
          (item) => item.customerId != customer.customerId,
        ),
      ],
      orders: _dashboardData.orders,
      invoices: _dashboardData.invoices,
      settings: _dashboardData.settings,
    );
    _selectedCustomerId = customer.customerId;
    _customerSearchQuery = customer.name;
    customerSearchController.text = customer.name;
    _showNewCustomerProfile = false;
    _measurementDraft.clear();
    _completedNewOrderSteps.add(0);
    _newOrderStepIndex = 1;
    newCustomerNameController.clear();
    newCustomerPhoneController.clear();
    newCustomerIdController.text = _newCustomerId();
    notifyListeners();

    await dashboardRepository.saveCustomer(customer);
    _isSavingCustomer = false;
    notifyListeners();
  }

  void toggleFabricColor(String colorId) {
    final selectedColorIds = _fabricColorIds.putIfAbsent(
      _selectedFabricId,
      () => {'navy'},
    );
    if (selectedColorIds.contains(colorId)) {
      if (selectedColorIds.length == 1) return;
      selectedColorIds.remove(colorId);
    } else {
      selectedColorIds.add(colorId);
    }
    notifyListeners();
  }

  Future<void> toggleSetting(SettingsItem item) async {
    final enabled = !(item.enabled ?? false);
    final value = enabled ? 'Enabled' : 'Off';
    _dashboardData = DashboardData(
      customers: _dashboardData.customers,
      orders: _dashboardData.orders,
      invoices: _dashboardData.invoices,
      settings: {
        ..._dashboardData.settings,
        item.key: DashboardSettingValue(value: value, enabled: enabled),
      },
    );
    notifyListeners();
    await dashboardRepository.updateSetting(
      key: item.key,
      value: value,
      enabled: enabled,
    );
  }

  Future<void> _loadDashboardData() async {
    _isLoading = true;
    notifyListeners();
    _dashboardData = await dashboardRepository.load();
    final savedLanguage = _dashboardData.settings['language']?.value;
    if (savedLanguage != null) {
      _language = AppLanguage.values.firstWhere(
        (language) => language.label == savedLanguage,
        orElse: () => AppLanguage.urdu,
      );
    }
    _resetMeasurementDraftFromSelectedCustomer();
    _isLoading = false;
    notifyListeners();
  }

  void _resetNewOrderDraft() {
    _newOrderStepIndex = 0;
    _selectedFabricId = 'wool';
    _selectedCustomerId = null;
    _customerSearchQuery = '';
    customerSearchController.clear();
    _showNewCustomerProfile = false;
    _fabricPrices
      ..clear()
      ..addAll({'wool': '0'});
    _fabricColorIds
      ..clear()
      ..addAll({
        'wool': {'navy'},
      });
    _completedNewOrderSteps.clear();
    _measurementDraft.clear();
    _urgentOrder = false;
    paymentReceivedController.clear();
    deliveryDateController.clear();
    instructionsController.clear();
    _stylingPreferences
      ..clear()
      ..addAll({
        'Side Pockets': false,
        'Front Pocket': true,
        'Double Stitch': false,
        'Hard Collar': false,
      });
  }

  CustomerContent _customerContent() {
    final base = _content.customers;
    final active = _dashboardData.customers
        .where((customer) => customer.status.toLowerCase() != 'inactive')
        .length;
    final repeatOrders = _dashboardData.customers.where((customer) {
      final count = int.tryParse(customer.totalOrders.split(' ').first) ?? 0;
      return count > 1;
    }).length;

    return CustomerContent(
      eyebrow: base.eyebrow,
      title: base.title,
      subtitle: base.subtitle,
      searchHint: base.searchHint,
      primaryAction: base.primaryAction,
      stats: [
        DashboardStat(
          icon: Icons.group_outlined,
          label: 'Total Customers',
          value: _dashboardData.customers.length.toString(),
          trend: '${_dashboardData.customers.length} saved',
        ),
        DashboardStat(
          icon: Icons.verified_user_outlined,
          label: 'Active Clients',
          value: active.toString(),
          trend: _percent(active, _dashboardData.customers.length),
        ),
        DashboardStat(
          icon: Icons.history_outlined,
          label: 'Repeat Orders',
          value: repeatOrders.toString(),
          trend: _percent(repeatOrders, _dashboardData.customers.length),
        ),
      ],
      customers: _dashboardData.customers,
    );
  }

  NewOrderContent _newOrderContent() {
    final base = _content.newOrder;
    final customerRecords = _filteredNewOrderCustomers();
    final customerNames = customerRecords
        .map((customer) => customer.name)
        .where((name) => name.trim().isNotEmpty)
        .toList();
    final selectedCustomer = _selectedNewOrderCustomer(customerRecords);

    return NewOrderContent(
      title: base.title,
      subtitle: base.subtitle,
      searchHint: base.searchHint,
      steps: base.steps,
      customers: customerNames,
      customerRecords: customerRecords,
      fabrics: base.fabrics,
      colors: base.colors,
      measurements: _currentMeasurements(),
      customerId: selectedCustomer?.customerId ?? '',
      baseStitchingPrice: base.baseStitchingPrice,
      measurementPrice: base.measurementPrice,
    );
  }

  OrderContent _orderContent() {
    final base = _content.orders;
    return OrderContent(
      title: base.title,
      subtitle: base.subtitle,
      searchHint: base.searchHint,
      filters: base.filters,
      orders: _filteredOrders(),
    );
  }

  InvoiceContent _invoiceContent() {
    final base = _content.invoices;
    return InvoiceContent(
      title: base.title,
      subtitle: base.subtitle,
      searchHint: base.searchHint,
      invoices: _dashboardData.invoices,
    );
  }

  ReportContent _reportContent() {
    final base = _content.reports;
    final totalRevenue = _dashboardData.orders.fold<int>(
      0,
      (total, order) => total + _amountValue(order.amount),
    );
    final completed = _dashboardData.orders.where((order) {
      final status = order.status.toLowerCase();
      return status == 'ready' || status == 'completed' || status == 'paid';
    }).length;
    final bars = _salesBars();

    return ReportContent(
      title: base.title,
      subtitle: base.subtitle,
      searchHint: base.searchHint,
      stats: [
        DashboardStat(
          icon: Icons.trending_up,
          label: 'Revenue',
          value: _money(totalRevenue),
          trend: '${_dashboardData.orders.length} orders',
        ),
        DashboardStat(
          icon: Icons.shopping_bag_outlined,
          label: 'Completed Orders',
          value: completed.toString(),
          trend: _percent(completed, _dashboardData.orders.length),
        ),
        DashboardStat(
          icon: Icons.person_add_alt_outlined,
          label: 'Customers',
          value: _dashboardData.customers.length.toString(),
          trend: 'Live total',
        ),
      ],
      insights: _insights(totalRevenue: totalRevenue, completed: completed),
      salesBars: bars,
    );
  }

  SettingsContent _settingsContent() {
    final base = _content.settings;
    return SettingsContent(
      title: base.title,
      subtitle: base.subtitle,
      searchHint: base.searchHint,
      sections: base.sections.map((section) {
        final isUserProfileSection = section.items.any(
          (item) => item.key == 'full_name' || item.key == 'uid',
        );

        return SettingsSection(
          title: section.title,
          description: section.description,
          icon: section.icon,
          items: section.items.map((item) {
            if (isUserProfileSection) return _authProfileSetting(item);
            if (item.key == 'language') {
              return item.copyWith(value: _language.label);
            }
            final saved = _dashboardData.settings[item.key];
            return saved == null
                ? item
                : item.copyWith(value: saved.value, enabled: saved.enabled);
          }).toList(),
        );
      }).toList(),
    );
  }

  SettingsItem _authProfileSetting(SettingsItem item) {
    final session = _authSession;
    final value = switch (item.key) {
      'full_name' => session?.fullName ?? 'Not signed in',
      'email' => session?.email ?? 'Not signed in',
      'uid' => session?.uid ?? 'Not available',
      'role' => session?.role ?? 'Not available',
      'approval' =>
        session == null ? 'Not available' : _yesNo(session.approved),
      _ => item.value,
    };
    return item.copyWith(value: value);
  }

  List<DashboardStat> _dashboardStats() {
    final activeOrders = _dashboardData.orders.where((order) {
      final status = order.status.toLowerCase();
      return status != 'ready' && status != 'completed' && status != 'paid';
    }).length;
    final urgent = _dashboardData.orders
        .where((order) => order.priority.toLowerCase() == 'urgent')
        .length;
    return [
      DashboardStat(
        icon: Icons.shopping_bag_outlined,
        label: 'Active Orders',
        value: activeOrders.toString(),
        trend: '${_dashboardData.orders.length} total',
      ),
      DashboardStat(
        icon: Icons.person_add_alt_outlined,
        label: 'Total Customers',
        value: _dashboardData.customers.length.toString(),
        trend: 'Live directory',
      ),
      DashboardStat(
        icon: Icons.event_available_outlined,
        label: 'Urgent Orders',
        value: urgent.toString(),
        trend: '$urgent priority',
      ),
    ];
  }

  List<RecentOrder> _recentOrders() {
    return _dashboardData.orders.take(5).map((order) {
      return RecentOrder(
        customer: order.customer,
        details: order.item,
        status: _localizedStatus(order.status),
        amount: order.amount,
      );
    }).toList();
  }

  List<CustomerRecord> _filteredNewOrderCustomers() {
    final query = _customerSearchQuery.trim().toLowerCase();
    if (query.isEmpty) return const [];
    return _dashboardData.customers.where((customer) {
      return customer.name.toLowerCase().contains(query) ||
          customer.phone.toLowerCase().contains(query) ||
          customer.customerId.toLowerCase().contains(query);
    }).toList();
  }

  CustomerRecord? _selectedNewOrderCustomer([
    List<CustomerRecord>? visibleCustomers,
  ]) {
    final customers = visibleCustomers ?? _filteredNewOrderCustomers();
    if (customers.isEmpty) return null;
    if (_selectedCustomerId == null) return customers.first;
    return customers.firstWhere(
      (customer) => customer.customerId == _selectedCustomerId,
      orElse: () => customers.first,
    );
  }

  List<MeasurementInput> _currentMeasurements() {
    final baseMeasurements = _content.newOrder.measurements;
    final selectedMeasurements =
        _customerById(_selectedCustomerId)?.measurements ??
        _selectedNewOrderCustomer()?.measurements ??
        const [];
    final values = <String, MeasurementInput>{
      for (final measurement in baseMeasurements)
        measurement.label.toLowerCase(): measurement,
      for (final measurement in selectedMeasurements)
        measurement.label.toLowerCase(): measurement,
    };

    return values.values.map((measurement) {
      final draftValue = _measurementDraft[measurement.label.toLowerCase()];
      return MeasurementInput(
        label: measurement.label,
        value: draftValue ?? measurement.value,
        unit: measurement.unit,
      );
    }).toList();
  }

  void _resetMeasurementDraftFromSelectedCustomer() {
    _measurementDraft.clear();
    final selectedMeasurements =
        _customerById(_selectedCustomerId)?.measurements ??
        _selectedNewOrderCustomer()?.measurements ??
        const [];
    for (final measurement in selectedMeasurements) {
      _measurementDraft[measurement.label.toLowerCase()] = measurement.value;
    }
  }

  List<OrderRecord> _filteredOrders() {
    final filters = _content.orders.filters;
    if (_selectedOrderFilter == filters[0]) return _dashboardData.orders;
    if (_selectedOrderFilter == filters[4]) {
      return _dashboardData.orders
          .where((order) => order.priority.toLowerCase() == 'urgent')
          .toList();
    }
    if (_selectedOrderFilter == filters[1]) {
      final today = _dateLabel(DateTime.now());
      return _dashboardData.orders
          .where((order) => order.date == today)
          .toList();
    }
    final status = _selectedOrderFilter == filters[2]
        ? 'Pending'
        : _selectedOrderFilter == filters[3]
        ? 'Ready'
        : _selectedOrderFilter;
    return _dashboardData.orders
        .where((order) => order.status == status)
        .toList();
  }

  List<ReportBar> _salesBars() {
    final totals = <String, int>{};
    for (final order in _dashboardData.orders) {
      final category = _categoryFor(order.item);
      totals[category] = (totals[category] ?? 0) + _amountValue(order.amount);
    }
    final maxValue = totals.values.fold<int>(
      0,
      (max, value) => value > max ? value : max,
    );
    if (totals.isEmpty) return [];

    return totals.entries.map((entry) {
      return ReportBar(
        label: entry.key,
        value: _money(entry.value),
        percent: maxValue == 0 ? 0 : entry.value / maxValue,
      );
    }).toList();
  }

  List<String> _insights({required int totalRevenue, required int completed}) {
    if (_dashboardData.orders.isEmpty) {
      return [
        'No orders have been added yet. Reports will update automatically.',
      ];
    }
    final urgent = _dashboardData.orders
        .where((order) => order.priority.toLowerCase() == 'urgent')
        .length;
    return [
      'Total recorded order value is ${_money(totalRevenue)}.',
      '$completed of ${_dashboardData.orders.length} orders are completed or ready.',
      '$urgent orders are marked urgent and need attention.',
    ];
  }

  Future<void> _saveDraftOrder() async {
    final now = DateTime.now();
    final selectedCustomer = _selectedNewOrderCustomer();
    final customer = selectedCustomer?.name ?? 'Walk-in Customer';
    final fabricDescription = _selectedFabricDescription();
    final amount = orderTotal;
    final paid = paymentReceived;
    final remaining = remainingPayment;
    final invoiceStatus = remaining == 0
        ? 'Paid'
        : paid > 0
        ? 'Partial'
        : 'Unpaid';
    final order = OrderRecord(
      orderNo: 'ORD-${now.millisecondsSinceEpoch}',
      customer: customer,
      item: fabricDescription,
      date: _dateLabel(now),
      amount: _money(amount),
      status: 'Pending',
      priority: _urgentOrder ? 'Urgent' : 'Normal',
      measurement: newOrder.measurements
          .take(2)
          .map((item) => '${item.label} ${item.value}${item.unit}')
          .join(' | '),
      paymentReceived: _money(paid),
      remainingPayment: _money(remaining),
      deliveryDate: deliveryDateController.text.trim(),
      instructions: instructionsController.text.trim(),
      urgent: _urgentOrder,
      stylingPreferences: Map.unmodifiable(_stylingPreferences),
    );
    final invoice = InvoiceRecord(
      invoiceNo: '#INV-${now.millisecondsSinceEpoch}',
      date: _dateLabel(now),
      customer: customer,
      description: order.item,
      amount: order.amount,
      status: invoiceStatus,
      paymentReceived: order.paymentReceived,
      remainingPayment: order.remainingPayment,
    );

    _dashboardData = DashboardData(
      customers: _updatedCustomersAfterOrder(order),
      orders: [order, ..._dashboardData.orders],
      invoices: [invoice, ..._dashboardData.invoices],
      settings: _dashboardData.settings,
    );
    final updatedCustomer = _customerById(selectedCustomer?.customerId);
    await dashboardRepository.saveOrder(order);
    await dashboardRepository.saveInvoice(invoice);
    if (updatedCustomer != null) {
      await dashboardRepository.saveCustomer(updatedCustomer);
    }
  }

  int _selectedFabricTotal() {
    var total = 0;
    for (final fabricId in _fabricPrices.keys) {
      final colorCount = _fabricColorIds[fabricId]?.length ?? 1;
      total += _amountValue(_fabricPrices[fabricId] ?? '0') * colorCount;
    }
    return total;
  }

  String _selectedFabricDescription() {
    final selectedNames = _content.newOrder.fabrics
        .where((fabric) => _fabricPrices.containsKey(fabric.id))
        .map((fabric) {
          final colorCount = _fabricColorIds[fabric.id]?.length ?? 1;
          return '${fabric.name} x$colorCount';
        })
        .toList();
    if (selectedNames.isEmpty) return 'Custom Order';
    return '${selectedNames.join(', ')} Custom Order';
  }

  String _newCustomerId() {
    return 'CUS-${DateTime.now().millisecondsSinceEpoch}';
  }

  List<CustomerRecord> _updatedCustomersAfterOrder(OrderRecord order) {
    final selectedCustomer = _selectedNewOrderCustomer();
    if (selectedCustomer == null) return _dashboardData.customers;
    final currentCount =
        int.tryParse(selectedCustomer.totalOrders.split(' ').first) ?? 0;
    final updatedCustomer = CustomerRecord(
      name: selectedCustomer.name,
      phone: selectedCustomer.phone,
      customerId: selectedCustomer.customerId,
      lastOrder: order.item,
      totalOrders: '${currentCount + 1} orders',
      status: selectedCustomer.status,
      measurements: _currentMeasurements(),
    );

    return [
      updatedCustomer,
      ..._dashboardData.customers.where(
        (customer) => customer.customerId != updatedCustomer.customerId,
      ),
    ];
  }

  CustomerRecord? _customerById(String? customerId) {
    if (customerId == null) return null;
    for (final customer in _dashboardData.customers) {
      if (customer.customerId == customerId) return customer;
    }
    return null;
  }

  CustomerRecord _localizedCustomer(CustomerRecord customer) {
    return CustomerRecord(
      name: customer.name,
      phone: customer.phone,
      customerId: customer.customerId,
      lastOrder: _localizedCustomerLastOrder(customer.lastOrder),
      totalOrders: _localizedTotalOrders(customer.totalOrders),
      status: _localizedStatus(customer.status),
      measurements: customer.measurements,
    );
  }

  String _localizedCustomerLastOrder(String value) {
    if (_language != AppLanguage.urdu) return value;
    if (value.toLowerCase() == 'no orders yet') return 'ابھی کوئی آرڈر نہیں';
    return value;
  }

  String _localizedTotalOrders(String value) {
    if (_language != AppLanguage.urdu) return value;
    final count = int.tryParse(value.split(' ').first);
    if (count == null) return value;
    return '$count آرڈرز';
  }

  String _localizedStatus(String value) {
    if (_language != AppLanguage.urdu) return value;
    return switch (value.toLowerCase()) {
      'active' => 'فعال',
      'inactive' => 'غیر فعال',
      'pending' => 'زیر التوا',
      'cutting' => 'کٹنگ',
      'stitching' || 'in stitching' => 'سلائی',
      'finishing' => 'فنشنگ',
      'ready' => 'تیار',
      'urgent' => 'ارجنٹ',
      'normal' => 'نارمل',
      'paid' => 'ادا شدہ',
      'partial' => 'جزوی',
      'unpaid' => 'غیر ادا شدہ',
      _ => value,
    };
  }

  CustomerRecord _customerWithMeasurements(
    CustomerRecord customer,
    List<MeasurementInput> measurements,
  ) {
    return CustomerRecord(
      name: customer.name,
      phone: customer.phone,
      customerId: customer.customerId,
      lastOrder: customer.lastOrder,
      totalOrders: customer.totalOrders,
      status: customer.status,
      measurements: measurements,
    );
  }

  void _replaceCustomer(CustomerRecord updatedCustomer) {
    _dashboardData = DashboardData(
      customers: [
        updatedCustomer,
        ..._dashboardData.customers.where(
          (customer) => customer.customerId != updatedCustomer.customerId,
        ),
      ],
      orders: _dashboardData.orders,
      invoices: _dashboardData.invoices,
      settings: _dashboardData.settings,
    );
  }

  @override
  void dispose() {
    customerSearchController.dispose();
    newCustomerNameController.dispose();
    newCustomerPhoneController.dispose();
    newCustomerIdController.dispose();
    paymentReceivedController.dispose();
    deliveryDateController.dispose();
    instructionsController.dispose();
    super.dispose();
  }
}

String _categoryFor(String item) {
  final text = item.toLowerCase();
  if (text.contains('sherwani')) return 'Sherwani';
  if (text.contains('suit')) return 'Suits';
  if (text.contains('alter')) return 'Alterations';
  if (text.contains('waistcoat')) return 'Waistcoats';
  return 'Custom Orders';
}

int _amountValue(String amount) {
  return int.tryParse(amount.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
}

String _money(int value) => 'PKR $value';

String _percent(int value, int total) {
  if (total == 0) return '0%';
  return '${((value / total) * 100).round()}%';
}

String _yesNo(bool value) => value ? 'Approved' : 'Pending';

String _dateLabel(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${months[date.month - 1]} ${date.day}, ${date.year}';
}
