import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/config/app_content.dart';

class DashboardData {
  const DashboardData({
    required this.customers,
    required this.orders,
    required this.invoices,
    required this.settings,
  });

  factory DashboardData.empty() {
    return const DashboardData(
      customers: [],
      orders: [],
      invoices: [],
      settings: {},
    );
  }

  final List<CustomerRecord> customers;
  final List<OrderRecord> orders;
  final List<InvoiceRecord> invoices;
  final Map<String, DashboardSettingValue> settings;
}

class DashboardSettingValue {
  const DashboardSettingValue({required this.value, this.enabled});

  final String value;
  final bool? enabled;
}

abstract class DashboardRepository {
  Future<DashboardData> load({String? userId, String? shopName});

  Future<void> saveOrder(OrderRecord order, {String? userId, String? shopName});

  Future<void> saveInvoice(InvoiceRecord invoice, {String? userId, String? shopName});

  Future<void> saveCustomer(CustomerRecord customer, {String? userId, String? shopName});

  Future<void> deleteCustomer(CustomerRecord customer, {String? userId, String? shopName});

  Future<void> updateSetting({
    required String key,
    required String value,
    bool? enabled,
    String? userId,
    String? shopName,
  });
}

class FirebaseDashboardRepository implements DashboardRepository {
  FirebaseDashboardRepository({
    FirebaseFirestore? firestore,
    String? userId,
    String? shopName,
  }) : _firestore = firestore ?? FirebaseFirestore.instance {
    _userId = userId;
    _shopName = shopName;
  }

  final FirebaseFirestore _firestore;
  String? _userId;
  String? _shopName;

  void setContext({String? userId, String? shopName}) {
    _userId = userId;
    _shopName = shopName;
  }

  String? _getUid(String? userId) => (userId != null && userId.isNotEmpty) ? userId : _userId;
  String? _getShop(String? shopName) => (shopName != null && shopName.isNotEmpty) ? shopName : _shopName;

  CollectionReference<Map<String, dynamic>>? _userCol(String? userId, String col) {
    final uid = _getUid(userId);
    if (uid == null || uid.isEmpty) return null;
    return _firestore.collection('users').doc(uid).collection(col);
  }

  @override
  Future<DashboardData> load({String? userId, String? shopName}) async {
    final uid = _getUid(userId);
    final sName = _getShop(shopName);

    if (uid == null || uid.isEmpty) {
      return DashboardData.empty();
    }

    final userCustomersRef = _userCol(uid, 'customers')!;
    final userOrdersRef = _userCol(uid, 'orders')!;
    final userInvoicesRef = _userCol(uid, 'invoices')!;
    final userSettingsRef = _userCol(uid, 'settings')!;

    List<CustomerRecord> customers = [];
    List<OrderRecord> orders = [];
    List<InvoiceRecord> invoices = [];
    Map<String, DashboardSettingValue> settings = {};

    try {
      final snapshots = await Future.wait([
        userCustomersRef.get(),
        userOrdersRef.orderBy('createdAt', descending: true).get().catchError(
              (_) => userOrdersRef.get(),
            ),
        userInvoicesRef.orderBy('createdAt', descending: true).get().catchError(
              (_) => userInvoicesRef.get(),
            ),
        userSettingsRef.get(),
      ]);

      customers = snapshots[0].docs.map(_customerFromDoc).toList();
      orders = snapshots[1].docs.map(_orderFromDoc).toList();
      invoices = snapshots[2].docs.map(_invoiceFromDoc).toList();
      settings = {
        for (final doc in snapshots[3].docs)
          doc.id: DashboardSettingValue(
            value: _string(doc.data(), 'value'),
            enabled: doc.data()['enabled'] as bool?,
          ),
      };
    } catch (_) {}

    // Fallback: If user subcollections are empty, inspect root collections for items matching uid or shopName
    if (customers.isEmpty && orders.isEmpty && invoices.isEmpty) {
      try {
        final rootSnapshots = await Future.wait([
          _firestore.collection('customers').get(),
          _firestore.collection('orders').get(),
          _firestore.collection('invoices').get(),
          _firestore.collection('settings').get(),
        ]);

        bool matchesUser(Map<String, dynamic> data) {
          final docUid = data['userId'] ?? data['uid'];
          final docShop = data['shopName'];
          if (docUid != null && docUid.toString().isNotEmpty) {
            return docUid.toString() == uid;
          }
          if (docShop != null &&
              docShop.toString().isNotEmpty &&
              sName != null &&
              sName.isNotEmpty) {
            return docShop.toString() == sName;
          }
          return false;
        }

        customers = rootSnapshots[0]
            .docs
            .where((doc) => matchesUser(doc.data()))
            .map(_customerFromDoc)
            .toList();

        orders = rootSnapshots[1]
            .docs
            .where((doc) => matchesUser(doc.data()))
            .map(_orderFromDoc)
            .toList();

        invoices = rootSnapshots[2]
            .docs
            .where((doc) => matchesUser(doc.data()))
            .map(_invoiceFromDoc)
            .toList();

        // Asynchronously copy found root items to user subcollections for future isolation
        for (final c in customers) {
          saveCustomer(c, userId: uid, shopName: sName);
        }
        for (final o in orders) {
          saveOrder(o, userId: uid, shopName: sName);
        }
        for (final inv in invoices) {
          saveInvoice(inv, userId: uid, shopName: sName);
        }
      } catch (_) {}
    }

    return DashboardData(
      customers: customers,
      orders: orders,
      invoices: invoices,
      settings: settings,
    );
  }

  @override
  Future<void> saveCustomer(CustomerRecord customer, {String? userId, String? shopName}) async {
    final uid = _getUid(userId);
    final sName = _getShop(shopName);

    final data = {
      'name': customer.name,
      'phone': customer.phone,
      'customerId': customer.customerId,
      'lastOrder': customer.lastOrder,
      'totalOrders': customer.totalOrders,
      'status': customer.status,
      'userId': uid,
      'shopName': sName,
      'measurements': [
        for (final measurement in customer.measurements)
          {
            'label': measurement.label,
            'value': measurement.value,
            'unit': measurement.unit,
          },
      ],
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (uid != null && uid.isNotEmpty) {
      await _userCol(uid, 'customers')!.doc(customer.customerId).set(data, SetOptions(merge: true));
      await _firestore.collection('customers').doc('${uid}_${customer.customerId}').set(data, SetOptions(merge: true));
    } else {
      await _firestore.collection('customers').doc(customer.customerId).set(data, SetOptions(merge: true));
    }
  }

  @override
  Future<void> saveOrder(OrderRecord order, {String? userId, String? shopName}) async {
    final uid = _getUid(userId);
    final sName = _getShop(shopName);

    final data = {
      'orderNo': order.orderNo,
      'customerId': order.customerId,
      'customer': order.customer,
      'item': order.item,
      'date': order.date,
      'amount': order.amount,
      'status': order.status,
      'priority': order.priority,
      'measurement': order.measurement,
      'paymentReceived': order.paymentReceived,
      'remainingPayment': order.remainingPayment,
      'deliveryDate': order.deliveryDate,
      'instructions': order.instructions,
      'urgent': order.urgent,
      'measurementTemplate': order.measurementTemplate,
      'stylingPreferences': order.stylingPreferences,
      'userId': uid,
      'shopName': sName,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (uid != null && uid.isNotEmpty) {
      await _userCol(uid, 'orders')!.doc(order.orderNo).set(data, SetOptions(merge: true));
      await _firestore.collection('orders').doc('${uid}_${order.orderNo}').set(data, SetOptions(merge: true));
    } else {
      await _firestore.collection('orders').doc(order.orderNo).set(data, SetOptions(merge: true));
    }
  }

  @override
  Future<void> saveInvoice(InvoiceRecord invoice, {String? userId, String? shopName}) async {
    final uid = _getUid(userId);
    final sName = _getShop(shopName);

    final data = {
      'invoiceNo': invoice.invoiceNo,
      'customerId': invoice.customerId,
      'date': invoice.date,
      'customer': invoice.customer,
      'description': invoice.description,
      'amount': invoice.amount,
      'status': invoice.status,
      'paymentReceived': invoice.paymentReceived,
      'remainingPayment': invoice.remainingPayment,
      'userId': uid,
      'shopName': sName,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (uid != null && uid.isNotEmpty) {
      await _userCol(uid, 'invoices')!.doc(invoice.invoiceNo).set(data, SetOptions(merge: true));
      await _firestore.collection('invoices').doc('${uid}_${invoice.invoiceNo}').set(data, SetOptions(merge: true));
    } else {
      await _firestore.collection('invoices').doc(invoice.invoiceNo).set(data, SetOptions(merge: true));
    }
  }

  @override
  Future<void> updateSetting({
    required String key,
    required String value,
    bool? enabled,
    String? userId,
    String? shopName,
  }) async {
    final uid = _getUid(userId);
    final data = {
      'value': value,
      // ignore: use_null_aware_elements
      if (enabled != null) 'enabled': enabled,
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (uid != null && uid.isNotEmpty) {
      await _userCol(uid, 'settings')!.doc(key).set(data, SetOptions(merge: true));
    } else {
      await _firestore.collection('settings').doc(key).set(data, SetOptions(merge: true));
    }
  }

  CustomerRecord _customerFromDoc(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    return CustomerRecord(
      name: _string(data, 'name', fallback: _string(data, 'fullName')),
      phone: _string(data, 'phone'),
      customerId: _string(data, 'customerId', fallback: doc.id),
      lastOrder: _string(data, 'lastOrder', fallback: 'No orders yet'),
      totalOrders: _string(data, 'totalOrders', fallback: '0 orders'),
      status: _string(data, 'status', fallback: 'Active'),
      measurements: _measurementsFromData(data),
    );
  }

  OrderRecord _orderFromDoc(QueryDocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data();
    return OrderRecord(
      orderNo: _string(data, 'orderNo', fallback: doc.id),
      customerId: _string(data, 'customerId'),
      customer: _string(data, 'customer'),
      item: _string(data, 'item'),
      date: _string(data, 'date'),
      amount: _string(data, 'amount'),
      status: _string(data, 'status', fallback: 'Pending'),
      priority: _string(data, 'priority', fallback: 'Normal'),
      measurement: _string(data, 'measurement'),
      paymentReceived: _string(data, 'paymentReceived'),
      remainingPayment: _string(data, 'remainingPayment'),
      deliveryDate: _string(data, 'deliveryDate'),
      instructions: _string(data, 'instructions'),
      urgent: data['urgent'] == true,
      measurementTemplate: _string(data, 'measurementTemplate'),
      stylingPreferences: _boolMap(data, 'stylingPreferences'),
    );
  }

  InvoiceRecord _invoiceFromDoc(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    return InvoiceRecord(
      invoiceNo: _string(data, 'invoiceNo', fallback: doc.id),
      customerId: _string(data, 'customerId'),
      date: _string(data, 'date'),
      customer: _string(data, 'customer'),
      description: _string(data, 'description'),
      amount: _string(data, 'amount'),
      status: _string(data, 'status', fallback: 'Unpaid'),
      paymentReceived: _string(data, 'paymentReceived'),
      remainingPayment: _string(data, 'remainingPayment'),
    );
  }

  @override
  Future<void> deleteCustomer(CustomerRecord customer, {String? userId, String? shopName}) async {
    final uid = _getUid(userId);
    if (uid != null && uid.isNotEmpty) {
      final batch = _firestore.batch();
      batch.delete(_userCol(uid, 'customers')!.doc(customer.customerId));
      batch.delete(_firestore.collection('customers').doc('${uid}_${customer.customerId}'));
      await batch.commit();
    } else {
      await _firestore.collection('customers').doc(customer.customerId).delete();
    }
  }
}

class LocalDashboardRepository implements DashboardRepository {
  LocalDashboardRepository({DashboardData? initialData}) {
    if (initialData != null) {
      _userData['default'] = initialData;
    }
  }

  final Map<String, DashboardData> _userData = {};

  DashboardData _getData(String? userId) {
    final key = (userId != null && userId.isNotEmpty) ? userId : 'default';
    return _userData[key] ?? DashboardData.empty();
  }

  void _setData(String? userId, DashboardData data) {
    final key = (userId != null && userId.isNotEmpty) ? userId : 'default';
    _userData[key] = data;
  }

  @override
  Future<DashboardData> load({String? userId, String? shopName}) async {
    return _getData(userId);
  }

  @override
  Future<void> saveCustomer(CustomerRecord customer, {String? userId, String? shopName}) async {
    final current = _getData(userId);
    _setData(
      userId,
      DashboardData(
        customers: [
          customer,
          ...current.customers.where(
            (item) => item.customerId != customer.customerId,
          ),
        ],
        orders: current.orders,
        invoices: current.invoices,
        settings: current.settings,
      ),
    );
  }

  @override
  Future<void> deleteCustomer(CustomerRecord customer, {String? userId, String? shopName}) async {
    final current = _getData(userId);
    _setData(
      userId,
      DashboardData(
        customers: current.customers
            .where((item) => item.customerId != customer.customerId)
            .toList(),
        orders: current.orders.where((order) {
          return order.customerId != customer.customerId &&
              order.customer != customer.name;
        }).toList(),
        invoices: current.invoices.where((invoice) {
          return invoice.customerId != customer.customerId &&
              invoice.customer != customer.name;
        }).toList(),
        settings: current.settings,
      ),
    );
  }

  @override
  Future<void> saveOrder(OrderRecord order, {String? userId, String? shopName}) async {
    final current = _getData(userId);
    _setData(
      userId,
      DashboardData(
        customers: current.customers,
        orders: [
          order,
          ...current.orders.where((item) => item.orderNo != order.orderNo),
        ],
        invoices: current.invoices,
        settings: current.settings,
      ),
    );
  }

  @override
  Future<void> saveInvoice(InvoiceRecord invoice, {String? userId, String? shopName}) async {
    final current = _getData(userId);
    _setData(
      userId,
      DashboardData(
        customers: current.customers,
        orders: current.orders,
        invoices: [
          invoice,
          ...current.invoices.where((item) => item.invoiceNo != invoice.invoiceNo),
        ],
        settings: current.settings,
      ),
    );
  }

  @override
  Future<void> updateSetting({
    required String key,
    required String value,
    bool? enabled,
    String? userId,
    String? shopName,
  }) async {
    final current = _getData(userId);
    _setData(
      userId,
      DashboardData(
        customers: current.customers,
        orders: current.orders,
        invoices: current.invoices,
        settings: {
          ...current.settings,
          key: DashboardSettingValue(value: value, enabled: enabled),
        },
      ),
    );
  }
}

String _string(Map<String, dynamic> data, String key, {String fallback = ''}) {
  final value = data[key];
  if (value == null) return fallback;
  return value.toString();
}

List<MeasurementInput> _measurementsFromData(Map<String, dynamic> data) {
  final rawMeasurements = data['measurements'];
  if (rawMeasurements is! Iterable) return const [];

  return rawMeasurements
      .whereType<Map>()
      .map((item) {
        final measurement = Map<String, dynamic>.from(item);
        return MeasurementInput(
          label: _string(measurement, 'label'),
          value: _string(measurement, 'value'),
          unit: _string(measurement, 'unit', fallback: '"'),
        );
      })
      .where((item) => item.label.trim().isNotEmpty)
      .toList();
}

Map<String, bool> _boolMap(Map<String, dynamic> data, String key) {
  final value = data[key];
  if (value is! Map) return const {};
  return {
    for (final entry in value.entries)
      entry.key.toString(): entry.value == true,
  };
}
