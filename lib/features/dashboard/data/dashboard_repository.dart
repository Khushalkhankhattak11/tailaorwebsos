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
  Future<DashboardData> load();

  Future<void> saveOrder(OrderRecord order);

  Future<void> saveInvoice(InvoiceRecord invoice);

  Future<void> saveCustomer(CustomerRecord customer);

  Future<void> updateSetting({
    required String key,
    required String value,
    bool? enabled,
  });
}

class FirebaseDashboardRepository implements DashboardRepository {
  FirebaseDashboardRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  @override
  Future<DashboardData> load() async {
    final snapshots = await Future.wait([
      _firestore.collection('customers').get(),
      _firestore
          .collection('orders')
          .orderBy('createdAt', descending: true)
          .get(),
      _firestore
          .collection('invoices')
          .orderBy('createdAt', descending: true)
          .get(),
      _firestore.collection('settings').get(),
    ]);

    return DashboardData(
      customers: snapshots[0].docs.map(_customerFromDoc).toList(),
      orders: snapshots[1].docs.map(_orderFromDoc).toList(),
      invoices: snapshots[2].docs.map(_invoiceFromDoc).toList(),
      settings: {
        for (final doc in snapshots[3].docs)
          doc.id: DashboardSettingValue(
            value: _string(doc.data(), 'value'),
            enabled: doc.data()['enabled'] as bool?,
          ),
      },
    );
  }

  @override
  Future<void> saveCustomer(CustomerRecord customer) {
    return _firestore.collection('customers').doc(customer.customerId).set({
      'name': customer.name,
      'phone': customer.phone,
      'customerId': customer.customerId,
      'lastOrder': customer.lastOrder,
      'totalOrders': customer.totalOrders,
      'status': customer.status,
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
    }, SetOptions(merge: true));
  }

  @override
  Future<void> saveOrder(OrderRecord order) {
    return _firestore.collection('orders').doc(order.orderNo).set({
      'orderNo': order.orderNo,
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
      'stylingPreferences': order.stylingPreferences,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  @override
  Future<void> saveInvoice(InvoiceRecord invoice) {
    return _firestore.collection('invoices').doc(invoice.invoiceNo).set({
      'invoiceNo': invoice.invoiceNo,
      'date': invoice.date,
      'customer': invoice.customer,
      'description': invoice.description,
      'amount': invoice.amount,
      'status': invoice.status,
      'paymentReceived': invoice.paymentReceived,
      'remainingPayment': invoice.remainingPayment,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  @override
  Future<void> updateSetting({
    required String key,
    required String value,
    bool? enabled,
  }) {
    return _firestore.collection('settings').doc(key).set({
      'value': value,
      // ignore: use_null_aware_elements
      if (enabled != null) 'enabled': enabled,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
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
      stylingPreferences: _boolMap(data, 'stylingPreferences'),
    );
  }

  InvoiceRecord _invoiceFromDoc(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    return InvoiceRecord(
      invoiceNo: _string(data, 'invoiceNo', fallback: doc.id),
      date: _string(data, 'date'),
      customer: _string(data, 'customer'),
      description: _string(data, 'description'),
      amount: _string(data, 'amount'),
      status: _string(data, 'status', fallback: 'Unpaid'),
      paymentReceived: _string(data, 'paymentReceived'),
      remainingPayment: _string(data, 'remainingPayment'),
    );
  }
}

class LocalDashboardRepository implements DashboardRepository {
  LocalDashboardRepository({DashboardData? initialData})
    : _data = initialData ?? DashboardData.empty();

  DashboardData _data;

  @override
  Future<DashboardData> load() async => _data;

  @override
  Future<void> saveCustomer(CustomerRecord customer) async {
    _data = DashboardData(
      customers: [
        customer,
        ..._data.customers.where(
          (item) => item.customerId != customer.customerId,
        ),
      ],
      orders: _data.orders,
      invoices: _data.invoices,
      settings: _data.settings,
    );
  }

  @override
  Future<void> saveOrder(OrderRecord order) async {
    _data = DashboardData(
      customers: _data.customers,
      orders: [
        order,
        ..._data.orders.where((item) => item.orderNo != order.orderNo),
      ],
      invoices: _data.invoices,
      settings: _data.settings,
    );
  }

  @override
  Future<void> saveInvoice(InvoiceRecord invoice) async {
    _data = DashboardData(
      customers: _data.customers,
      orders: _data.orders,
      invoices: [
        invoice,
        ..._data.invoices.where((item) => item.invoiceNo != invoice.invoiceNo),
      ],
      settings: _data.settings,
    );
  }

  @override
  Future<void> updateSetting({
    required String key,
    required String value,
    bool? enabled,
  }) async {
    _data = DashboardData(
      customers: _data.customers,
      orders: _data.orders,
      invoices: _data.invoices,
      settings: {
        ..._data.settings,
        key: DashboardSettingValue(value: value, enabled: enabled),
      },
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
