import 'package:flutter/material.dart';

enum AppLanguage {
  urdu('اردو'),
  pashto('پښتو'),
  english('English');

  const AppLanguage(this.label);

  final String label;
}

class AppContent {
  AppContent({
    required this.brand,
    required this.auth,
    required this.dashboard,
    required this.customers,
    required this.newOrder,
    required this.orders,
    required this.invoices,
    required this.reports,
    required this.settings,
    required this.featureItems,
  });

  final BrandContent brand;
  final AuthContent auth;
  final DashboardContent dashboard;
  final CustomerContent customers;
  final NewOrderContent newOrder;
  final OrderContent orders;
  final InvoiceContent invoices;
  final ReportContent reports;
  final SettingsContent settings;
  final List<FeatureItem> featureItems;
}

class BrandContent {
  BrandContent({
    required this.name,
    required this.caption,
    required this.headline,
    required this.description,
  });

  final String name;
  final String caption;
  final String headline;
  final String description;
}

class AuthContent {
  AuthContent({
    required this.loginTitle,
    required this.loginSubtitle,
    required this.signupTitle,
    required this.signupSubtitle,
    required this.emailLabel,
    required this.emailHint,
    required this.passwordLabel,
    required this.passwordHint,
    required this.nameLabel,
    required this.nameHint,
    required this.loginButton,
    required this.signupButton,
    required this.forgotPassword,
  });

  final String loginTitle;
  final String loginSubtitle;
  final String signupTitle;
  final String signupSubtitle;
  final String emailLabel;
  final String emailHint;
  final String passwordLabel;
  final String passwordHint;
  final String nameLabel;
  final String nameHint;
  final String loginButton;
  final String signupButton;
  final String forgotPassword;
}

class FeatureItem {
  FeatureItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

class DashboardContent {
  DashboardContent({
    required this.searchHint,
    required this.greeting,
    required this.subtitle,
    required this.primaryAction,
    required this.secondaryAction,
    required this.adminName,
    required this.adminRole,
    required this.navItems,
    required this.stats,
    required this.orders,
  });

  final String searchHint;
  final String greeting;
  final String subtitle;
  final String primaryAction;
  final String secondaryAction;
  final String adminName;
  final String adminRole;
  final List<NavItem> navItems;
  final List<DashboardStat> stats;
  final List<RecentOrder> orders;
}

class NavItem {
  NavItem({required this.id, required this.icon, required this.label});

  final String id;
  final IconData icon;
  final String label;
}

class DashboardStat {
  DashboardStat({
    required this.icon,
    required this.label,
    required this.value,
    required this.trend,
  });

  final IconData icon;
  final String label;
  final String value;
  final String trend;
}

class RecentOrder {
  RecentOrder({
    required this.customer,
    required this.details,
    required this.status,
    required this.amount,
  });

  final String customer;
  final String details;
  final String status;
  final String amount;
}

class CustomerContent {
  CustomerContent({
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.searchHint,
    required this.primaryAction,
    required this.stats,
    required this.customers,
  });

  final String eyebrow;
  final String title;
  final String subtitle;
  final String searchHint;
  final String primaryAction;
  final List<DashboardStat> stats;
  final List<CustomerRecord> customers;
}

class CustomerRecord {
  CustomerRecord({
    required this.name,
    required this.phone,
    required this.customerId,
    required this.lastOrder,
    required this.totalOrders,
    required this.status,
    this.measurements = const [],
  });

  final String name;
  final String phone;
  final String customerId;
  final String lastOrder;
  final String totalOrders;
  final String status;
  final List<MeasurementInput> measurements;
}

class NewOrderContent {
  NewOrderContent({
    required this.title,
    required this.subtitle,
    required this.searchHint,
    required this.steps,
    required this.customers,
    required this.customerRecords,
    required this.fabrics,
    required this.colors,
    required this.measurements,
    required this.customerId,
    required this.baseStitchingPrice,
    required this.measurementPrice,
  });

  final String title;
  final String subtitle;
  final String searchHint;
  final List<String> steps;
  final List<String> customers;
  final List<CustomerRecord> customerRecords;
  final List<FabricOption> fabrics;
  final List<FabricColorOption> colors;
  final List<MeasurementInput> measurements;
  final String customerId;
  final int baseStitchingPrice;
  final int measurementPrice;
}

class FabricOption {
  FabricOption({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
  });

  final String id;
  final String name;
  final String description;
  final IconData icon;
}

class FabricColorOption {
  FabricColorOption({
    required this.id,
    required this.name,
    required this.color,
  });

  final String id;
  final String name;
  final Color color;
}

class MeasurementInput {
  MeasurementInput({
    required this.label,
    required this.value,
    required this.unit,
  });

  final String label;
  final String value;
  final String unit;
}

class OrderContent {
  OrderContent({
    required this.title,
    required this.subtitle,
    required this.searchHint,
    required this.filters,
    required this.orders,
  });

  final String title;
  final String subtitle;
  final String searchHint;
  final List<String> filters;
  final List<OrderRecord> orders;
}

class OrderRecord {
  OrderRecord({
    required this.orderNo,
    required this.customer,
    required this.item,
    required this.date,
    required this.amount,
    required this.status,
    required this.priority,
    required this.measurement,
    this.paymentReceived = '',
    this.remainingPayment = '',
    this.deliveryDate = '',
    this.instructions = '',
    this.urgent = false,
    this.stylingPreferences = const {},
  });

  final String orderNo;
  final String customer;
  final String item;
  final String date;
  final String amount;
  final String status;
  final String priority;
  final String measurement;
  final String paymentReceived;
  final String remainingPayment;
  final String deliveryDate;
  final String instructions;
  final bool urgent;
  final Map<String, bool> stylingPreferences;

  OrderRecord copyWith({
    String? orderNo,
    String? customer,
    String? item,
    String? date,
    String? amount,
    String? status,
    String? priority,
    String? measurement,
    String? paymentReceived,
    String? remainingPayment,
    String? deliveryDate,
    String? instructions,
    bool? urgent,
    Map<String, bool>? stylingPreferences,
  }) {
    return OrderRecord(
      orderNo: orderNo ?? this.orderNo,
      customer: customer ?? this.customer,
      item: item ?? this.item,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      measurement: measurement ?? this.measurement,
      paymentReceived: paymentReceived ?? this.paymentReceived,
      remainingPayment: remainingPayment ?? this.remainingPayment,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      instructions: instructions ?? this.instructions,
      urgent: urgent ?? this.urgent,
      stylingPreferences: stylingPreferences ?? this.stylingPreferences,
    );
  }
}

class InvoiceContent {
  InvoiceContent({
    required this.title,
    required this.subtitle,
    required this.searchHint,
    required this.invoices,
  });

  final String title;
  final String subtitle;
  final String searchHint;
  final List<InvoiceRecord> invoices;
}

class InvoiceRecord {
  InvoiceRecord({
    required this.invoiceNo,
    required this.date,
    required this.customer,
    required this.description,
    required this.amount,
    required this.status,
    this.paymentReceived = '',
    this.remainingPayment = '',
  });

  final String invoiceNo;
  final String date;
  final String customer;
  final String description;
  final String amount;
  final String status;
  final String paymentReceived;
  final String remainingPayment;
}

class ReportContent {
  ReportContent({
    required this.title,
    required this.subtitle,
    required this.searchHint,
    required this.stats,
    required this.insights,
    required this.salesBars,
  });

  final String title;
  final String subtitle;
  final String searchHint;
  final List<DashboardStat> stats;
  final List<String> insights;
  final List<ReportBar> salesBars;
}

class ReportBar {
  ReportBar({required this.label, required this.value, required this.percent});

  final String label;
  final String value;
  final double percent;
}

class SettingsContent {
  SettingsContent({
    required this.title,
    required this.subtitle,
    required this.searchHint,
    required this.sections,
  });

  final String title;
  final String subtitle;
  final String searchHint;
  final List<SettingsSection> sections;
}

class SettingsSection {
  SettingsSection({
    required this.title,
    required this.description,
    required this.icon,
    required this.items,
  });

  final String title;
  final String description;
  final IconData icon;
  final List<SettingsItem> items;
}

class SettingsItem {
  SettingsItem({
    required this.key,
    required this.label,
    required this.value,
    this.enabled,
  });

  final String key;
  final String label;
  final String value;
  final bool? enabled;

  SettingsItem copyWith({String? value, bool? enabled}) {
    return SettingsItem(
      key: key,
      label: label,
      value: value ?? this.value,
      enabled: enabled ?? this.enabled,
    );
  }
}

class AppContentRepository {
  AppContent load({AppLanguage language = AppLanguage.urdu}) {
    String t(String key) => _localizedValues[language]?[key] ?? key;

    return AppContent(
      brand: BrandContent(
        name: 'TailorFlow',
        caption: t('brandCaption'),
        headline: t('brandHeadline'),
        description: t('brandDescription'),
      ),
      auth: AuthContent(
        loginTitle: t('loginTitle'),
        loginSubtitle: t('loginSubtitle'),
        signupTitle: t('signupTitle'),
        signupSubtitle: t('signupSubtitle'),
        emailLabel: t('emailLabel'),
        emailHint: 'name@tailorflow.com',
        passwordLabel: t('passwordLabel'),
        passwordHint: t('passwordHint'),
        nameLabel: t('nameLabel'),
        nameHint: 'Khan Tailors',
        loginButton: t('loginButton'),
        signupButton: t('signupButton'),
        forgotPassword: t('forgotPassword'),
      ),
      dashboard: DashboardContent(
        searchHint: t('dashboardSearchHint'),
        greeting: t('dashboardGreeting'),
        subtitle: t('dashboardSubtitle'),
        primaryAction: t('newCustomer'),
        secondaryAction: t('newOrder'),
        adminName: 'Ahmed Khan',
        adminRole: t('masterTailor'),
        navItems: [
          NavItem(
            id: 'dashboard',
            icon: Icons.dashboard_outlined,
            label: t('dashboard'),
          ),
          NavItem(
            id: 'customers',
            icon: Icons.person_outline,
            label: t('customers'),
          ),
          NavItem(
            id: 'new_order',
            icon: Icons.add_circle_outline,
            label: t('newOrder'),
          ),
          NavItem(
            id: 'orders',
            icon: Icons.shopping_cart_outlined,
            label: t('orders'),
          ),
          NavItem(
            id: 'measurements',
            icon: Icons.straighten,
            label: t('measurements'),
          ),
          NavItem(
            id: 'invoices',
            icon: Icons.receipt_long_outlined,
            label: t('invoices'),
          ),
          NavItem(
            id: 'reports',
            icon: Icons.analytics_outlined,
            label: t('reports'),
          ),
          NavItem(
            id: 'settings',
            icon: Icons.settings_outlined,
            label: t('settings'),
          ),
        ],
        stats: [],
        orders: [],
      ),
      customers: CustomerContent(
        eyebrow: t('clientDirectory'),
        title: t('customerManagement'),
        subtitle: t('customerSubtitle'),
        searchHint: t('customerSearchHint'),
        primaryAction: t('newCustomer'),
        stats: [],
        customers: [],
      ),
      newOrder: NewOrderContent(
        title: t('createNewOrder'),
        subtitle: t('newOrderSubtitle'),
        searchHint: t('newOrderSearchHint'),
        steps: [t('customer'), t('fabric'), t('measures'), t('details')],
        customers: [],
        customerRecords: [],
        fabrics: [
          FabricOption(
            id: 'wool',
            name: t('wool'),
            description: t('woolDescription'),
            icon: Icons.texture,
          ),
          FabricOption(
            id: 'cotton',
            name: t('cotton'),
            description: t('cottonDescription'),
            icon: Icons.checkroom_outlined,
          ),
          FabricOption(
            id: 'linen',
            name: t('linen'),
            description: t('linenDescription'),
            icon: Icons.waves_outlined,
          ),
          FabricOption(
            id: 'silk',
            name: t('silk'),
            description: t('silkDescription'),
            icon: Icons.auto_awesome,
          ),
        ],
        colors: [
          FabricColorOption(
            id: 'black',
            name: t('black'),
            color: Color(0xFF111827),
          ),
          FabricColorOption(
            id: 'navy',
            name: t('navy'),
            color: Color(0xFF172554),
          ),
          FabricColorOption(
            id: 'charcoal',
            name: t('charcoal'),
            color: Color(0xFF374151),
          ),
          FabricColorOption(
            id: 'cream',
            name: t('cream'),
            color: Color(0xFFF5F0DC),
          ),
          FabricColorOption(
            id: 'maroon',
            name: t('maroon'),
            color: Color(0xFF7F1D1D),
          ),
          FabricColorOption(
            id: 'olive',
            name: t('olive'),
            color: Color(0xFF3F6212),
          ),
          FabricColorOption(
            id: 'slate',
            name: t('slate'),
            color: Color(0xFF475569),
          ),
          FabricColorOption(
            id: 'gold',
            name: t('gold'),
            color: Color(0xFFD97706),
          ),
        ],
        measurements: [
          MeasurementInput(label: t('shoulder'), value: '', unit: '"'),
          MeasurementInput(label: t('chest'), value: '', unit: '"'),
          MeasurementInput(label: t('sleeve'), value: '', unit: '"'),
          MeasurementInput(label: t('length'), value: '', unit: '"'),
          MeasurementInput(label: t('waist'), value: '', unit: '"'),
          MeasurementInput(label: t('neck'), value: '', unit: '"'),
          MeasurementInput(label: t('hip'), value: '', unit: '"'),
          MeasurementInput(label: t('armhole'), value: '', unit: '"'),
          MeasurementInput(label: t('collar'), value: '', unit: '"'),
          MeasurementInput(label: t('shalwarLength'), value: '', unit: '"'),
          MeasurementInput(label: t('waistPanja'), value: '', unit: '"'),
          MeasurementInput(label: t('shalwarHip'), value: '', unit: '"'),
          MeasurementInput(label: t('thigh'), value: '', unit: '"'),
          MeasurementInput(label: t('bottomPancha'), value: '', unit: '"'),
        ],
        customerId: '#CUST-8821',
        baseStitchingPrice: 1600,
        measurementPrice: 1600,
      ),
      orders: OrderContent(
        title: t('orderManagement'),
        subtitle: t('orderSubtitle'),
        searchHint: t('orderSearchHint'),
        filters: [t('all'), t('today'), t('pending'), t('ready'), t('urgent')],
        orders: [],
      ),
      invoices: InvoiceContent(
        title: t('invoiceManagement'),
        subtitle: t('invoiceSubtitle'),
        searchHint: t('invoiceSearchHint'),
        invoices: [],
      ),
      reports: ReportContent(
        title: t('reportsTitle'),
        subtitle: t('reportsSubtitle'),
        searchHint: t('reportsSearchHint'),
        stats: [],
        insights: [],
        salesBars: [],
      ),
      settings: SettingsContent(
        title: t('settings'),
        subtitle: t('settingsSubtitle'),
        searchHint: t('settingsSearchHint'),
        sections: [
          SettingsSection(
            title: t('businessProfile'),
            description: t('businessProfileDescription'),
            icon: Icons.account_circle_outlined,
            items: [
              SettingsItem(
                key: 'full_name',
                label: t('fullName'),
                value: t('notSet'),
              ),
              SettingsItem(key: 'email', label: t('email'), value: t('notSet')),
              SettingsItem(key: 'role', label: t('role'), value: t('notSet')),
              SettingsItem(
                key: 'approval',
                label: t('approval'),
                value: t('notSet'),
              ),
              SettingsItem(key: 'uid', label: 'UID', value: t('notSet')),
            ],
          ),
          SettingsSection(
            title: t('preferences'),
            description: t('preferencesDescription'),
            icon: Icons.tune_outlined,
            items: [
              SettingsItem(
                key: 'language',
                label: t('language'),
                value: language.label,
              ),
              SettingsItem(key: 'currency', label: t('currency'), value: 'PKR'),
              SettingsItem(
                key: 'order_reminders',
                label: t('orderReminders'),
                value: t('enabled'),
                enabled: true,
              ),
            ],
          ),
          SettingsSection(
            title: t('security'),
            description: t('securityDescription'),
            icon: Icons.shield_outlined,
            items: [
              SettingsItem(
                key: 'email_login',
                label: t('emailLogin'),
                value: t('enabled'),
                enabled: true,
              ),
              SettingsItem(
                key: 'two_step_verification',
                label: t('twoStepVerification'),
                value: t('off'),
                enabled: false,
              ),
            ],
          ),
        ],
      ),
      featureItems: [
        FeatureItem(icon: Icons.straighten, label: t('measurements')),
        FeatureItem(icon: Icons.shopping_bag_outlined, label: t('orders')),
        FeatureItem(icon: Icons.receipt_long_outlined, label: t('invoices')),
      ],
    );
  }
}

const _english = {
  'brandCaption': 'Premium tailoring SaaS',
  'brandHeadline':
      'Manage your tailoring studio from first measurement to final order.',
  'brandDescription':
      'TailorFlow keeps customer profiles, orders, invoices, and deadlines organized for every screen your team uses.',
  'loginTitle': 'Welcome back',
  'loginSubtitle': 'Sign in with email and password to manage your workshop.',
  'signupTitle': 'Create your account',
  'signupSubtitle': 'Start organizing orders, customers, and invoices.',
  'emailLabel': 'Work email',
  'passwordLabel': 'Password',
  'passwordHint': 'Enter your password',
  'nameLabel': 'Full name',
  'loginButton': 'Sign in',
  'signupButton': 'Create account',
  'forgotPassword': 'Forgot password?',
  'dashboardSearchHint': 'Search orders, customers, or invoices...',
  'dashboardGreeting': 'Welcome back, Ahmed',
  'dashboardSubtitle': 'Here is the live overview of your tailoring workshop.',
  'newCustomer': 'New Customer',
  'newOrder': 'New Order',
  'masterTailor': 'Master Tailor',
  'dashboard': 'Dashboard',
  'customers': 'Customers',
  'orders': 'Orders',
  'measurements': 'Measurements',
  'invoices': 'Invoices',
  'reports': 'Reports',
  'settings': 'Settings',
  'clientDirectory': 'Client Directory',
  'customerManagement': 'Customer Management',
  'customerSubtitle':
      'Manage your client base, tailoring history, and measurement profiles with precision.',
  'customerSearchHint': 'Search customers by name, phone or ID...',
  'createNewOrder': 'Create New Order',
  'newOrderSubtitle':
      'Select customer, fabric, colors, measurements, and final order details.',
  'newOrderSearchHint': 'Search orders, customers...',
  'customer': 'Customer',
  'fabric': 'Fabric',
  'measures': 'Measures',
  'details': 'Details',
  'wool': 'Wool',
  'cotton': 'Cotton',
  'linen': 'Linen',
  'silk': 'Silk',
  'woolDescription': 'Premium suiting and sherwani base fabric.',
  'cottonDescription': 'Breathable daily and semi-formal fabric.',
  'linenDescription': 'Lightweight summer tailoring fabric.',
  'silkDescription': 'Luxury finish for premium occasion wear.',
  'black': 'Black',
  'navy': 'Navy',
  'charcoal': 'Charcoal',
  'cream': 'Cream',
  'maroon': 'Maroon',
  'olive': 'Olive',
  'slate': 'Slate',
  'gold': 'Gold',
  'shoulder': 'Shoulder',
  'chest': 'Chest',
  'sleeve': 'Sleeve',
  'length': 'Length',
  'waist': 'Waist',
  'neck': 'Neck',
  'hip': 'Hip',
  'armhole': 'Armhole',
  'collar': 'Collar',
  'shalwarLength': 'Shalwar Length',
  'waistPanja': 'Waist / Panja',
  'shalwarHip': 'Shalwar Hip',
  'thigh': 'Thigh',
  'bottomPancha': 'Bottom (Pancha)',
  'orderManagement': 'Order Management',
  'orderSubtitle':
      'Track and manage bespoke tailoring commissions across your workshop.',
  'orderSearchHint': 'Search orders, clients...',
  'all': 'All',
  'today': 'Today',
  'pending': 'Pending',
  'ready': 'Ready',
  'urgent': 'Urgent',
  'invoiceManagement': 'Invoices Management',
  'invoiceSubtitle': 'Review recent invoices, statuses, and invoice details.',
  'invoiceSearchHint': 'Search invoices...',
  'reportsTitle': 'Business Reports & Analytics',
  'reportsSubtitle':
      'Track revenue, order performance, customer growth, and workshop health.',
  'reportsSearchHint': 'Search orders, customers, or reports...',
  'settingsSubtitle':
      'Manage account profile, language, notifications, and system preferences.',
  'settingsSearchHint': 'Search settings...',
  'businessProfile': 'Business Profile',
  'businessProfileDescription': 'Current signed-in user from Firebase users.',
  'fullName': 'Full Name',
  'email': 'Email',
  'role': 'Role',
  'approval': 'Approval',
  'notSet': 'Not set',
  'preferences': 'Preferences',
  'preferencesDescription': 'Workspace behavior and localization.',
  'language': 'Language',
  'currency': 'Currency',
  'orderReminders': 'Order Reminders',
  'enabled': 'Enabled',
  'off': 'Off',
  'security': 'Security',
  'securityDescription': 'Account and session controls.',
  'emailLogin': 'Email Login',
  'twoStepVerification': 'Two-step Verification',
  'notSignedIn': 'Not signed in',
  'notAvailable': 'Not available',
  'approved': 'Approved',
  'waiting': 'Pending',
};

final _urdu = {
  ..._english,
  'brandCaption': 'پریمیم ٹیلرنگ سافٹ ویئر',
  'brandHeadline': 'پہلی پیمائش سے آخری آرڈر تک اپنی درزی شاپ سنبھالیں۔',
  'brandDescription':
      'TailorFlow گاہکوں، آرڈرز، رسیدوں اور ڈیڈ لائنز کو منظم رکھتا ہے۔',
  'loginTitle': 'خوش آمدید',
  'loginSubtitle':
      'اپنی ورکشاپ چلانے کے لیے ای میل اور پاس ورڈ سے لاگ اِن کریں۔',
  'signupTitle': 'اکاؤنٹ بنائیں',
  'signupSubtitle': 'آرڈرز، گاہکوں اور رسیدوں کو منظم کرنا شروع کریں۔',
  'emailLabel': 'کام کی ای میل',
  'passwordLabel': 'پاس ورڈ',
  'passwordHint': 'اپنا پاس ورڈ درج کریں',
  'nameLabel': 'پورا نام',
  'loginButton': 'لاگ اِن',
  'signupButton': 'اکاؤنٹ بنائیں',
  'forgotPassword': 'پاس ورڈ بھول گئے؟',
  'dashboardSearchHint': 'آرڈرز، گاہک یا رسیدیں تلاش کریں...',
  'dashboardGreeting': 'خوش آمدید، احمد',
  'dashboardSubtitle': 'یہ آپ کی ٹیلرنگ ورکشاپ کا لائیو جائزہ ہے۔',
  'newCustomer': 'نیا گاہک',
  'newOrder': 'نیا آرڈر',
  'masterTailor': 'ماسٹر درزی',
  'dashboard': 'ڈیش بورڈ',
  'customers': 'گاہک',
  'orders': 'آرڈرز',
  'measurements': 'پیمائشیں',
  'invoices': 'رسیدیں',
  'reports': 'رپورٹس',
  'settings': 'سیٹنگز',
  'clientDirectory': 'گاہکوں کی فہرست',
  'customerManagement': 'گاہک مینجمنٹ',
  'customerSubtitle': 'گاہک، تاریخ اور پیمائش پروفائلز آسانی سے سنبھالیں۔',
  'customerSearchHint': 'نام، فون یا آئی ڈی سے گاہک تلاش کریں...',
  'createNewOrder': 'نیا آرڈر بنائیں',
  'newOrderSubtitle': 'گاہک، کپڑا، رنگ، پیمائش اور آرڈر تفصیل منتخب کریں۔',
  'newOrderSearchHint': 'آرڈرز یا گاہک تلاش کریں...',
  'customer': 'گاہک',
  'fabric': 'کپڑا',
  'measures': 'پیمائش',
  'details': 'تفصیل',
  'wool': 'اون',
  'cotton': 'کاٹن',
  'linen': 'لینن',
  'silk': 'ریشم',
  'woolDescription': 'سوٹنگ اور شیروانی کے لیے پریمیم کپڑا۔',
  'cottonDescription': 'روزمرہ اور نیم رسمی لباس کے لیے آرام دہ کپڑا۔',
  'linenDescription': 'گرمیوں کی ٹیلرنگ کے لیے ہلکا کپڑا۔',
  'silkDescription': 'خاص مواقع کے لیے لگژری فنش۔',
  'black': 'کالا',
  'navy': 'نیوی',
  'charcoal': 'چارکول',
  'cream': 'کریم',
  'maroon': 'میرون',
  'olive': 'زیتونی',
  'slate': 'سلیٹ',
  'gold': 'سنہری',
  'shoulder': 'کندھا',
  'chest': 'چھاتی',
  'sleeve': 'بازو',
  'length': 'لمبائی',
  'waist': 'کمر',
  'neck': 'گردن',
  'hip': 'ہپ',
  'armhole': 'آرم ہول',
  'collar': 'کالر',
  'shalwarLength': 'شلوار لمبائی',
  'waistPanja': 'نیفہ / پانچا',
  'shalwarHip': 'شلوار ہپ',
  'thigh': 'ران',
  'bottomPancha': 'پائنچہ',
  'orderManagement': 'آرڈر مینجمنٹ',
  'orderSubtitle': 'ورکشاپ کے تمام ٹیلرنگ آرڈرز کو مرحلہ وار سنبھالیں۔',
  'orderSearchHint': 'آرڈرز یا گاہک تلاش کریں...',
  'all': 'سب',
  'today': 'آج',
  'pending': 'زیر التوا',
  'ready': 'تیار',
  'urgent': 'ارجنٹ',
  'invoiceManagement': 'رسید مینجمنٹ',
  'invoiceSubtitle': 'رسیدیں، اسٹیٹس اور تفصیل دیکھیں۔',
  'invoiceSearchHint': 'رسیدیں تلاش کریں...',
  'reportsTitle': 'کاروباری رپورٹس',
  'reportsSubtitle': 'آمدنی، آرڈرز، گاہک اور ورکشاپ کی حالت دیکھیں۔',
  'reportsSearchHint': 'آرڈرز، گاہک یا رپورٹس تلاش کریں...',
  'settingsSubtitle': 'اکاؤنٹ، زبان، نوٹیفکیشنز اور سسٹم ترجیحات سنبھالیں۔',
  'settingsSearchHint': 'سیٹنگز تلاش کریں...',
  'businessProfile': 'بزنس پروفائل',
  'businessProfileDescription': 'Firebase users سے موجودہ صارف کی معلومات۔',
  'fullName': 'پورا نام',
  'email': 'ای میل',
  'role': 'کردار',
  'approval': 'منظوری',
  'notSet': 'سیٹ نہیں',
  'preferences': 'ترجیحات',
  'preferencesDescription': 'ورک اسپیس رویہ اور زبان۔',
  'language': 'زبان',
  'currency': 'کرنسی',
  'orderReminders': 'آرڈر یاد دہانی',
  'enabled': 'فعال',
  'off': 'بند',
  'security': 'سیکیورٹی',
  'securityDescription': 'اکاؤنٹ اور سیشن کنٹرولز۔',
  'emailLogin': 'ای میل لاگ اِن',
  'twoStepVerification': 'دو مرحلہ تصدیق',
  'notSignedIn': 'لاگ اِن نہیں',
  'notAvailable': 'دستیاب نہیں',
  'approved': 'منظور شدہ',
  'waiting': 'زیر التوا',
};

final _pashto = {
  ..._english,
  'brandCaption': 'پریمیم خیاطي سافټویر',
  'brandHeadline': 'له لومړۍ اندازې تر وروستي آرډر پورې خپله خیاطي اداره کړئ.',
  'brandDescription':
      'TailorFlow د پیرودونکو، آرډرونو، رسیدونو او وختونو تنظیم اسانه کوي.',
  'loginTitle': 'بېرته ښه راغلاست',
  'loginSubtitle': 'د ورکشاپ مدیریت لپاره ایمیل او پاسورډ سره ننوځئ.',
  'signupTitle': 'اکاونټ جوړ کړئ',
  'signupSubtitle': 'آرډرونه، پیرودونکي او رسیدونه تنظیمول پیل کړئ.',
  'emailLabel': 'د کار ایمیل',
  'passwordLabel': 'پاسورډ',
  'passwordHint': 'خپل پاسورډ ولیکئ',
  'nameLabel': 'بشپړ نوم',
  'loginButton': 'ننوتل',
  'signupButton': 'اکاونټ جوړول',
  'forgotPassword': 'پاسورډ مو هېر شوی؟',
  'dashboardSearchHint': 'آرډرونه، پیرودونکي یا رسیدونه ولټوئ...',
  'dashboardGreeting': 'ښه راغلاست، احمد',
  'dashboardSubtitle': 'دا ستاسو د خیاطي ورکشاپ ژوندی لنډیز دی.',
  'newCustomer': 'نوی پیرودونکی',
  'newOrder': 'نوی آرډر',
  'masterTailor': 'ماسټر خیاط',
  'dashboard': 'ډشبورډ',
  'customers': 'پیرودونکي',
  'orders': 'آرډرونه',
  'measurements': 'اندازې',
  'invoices': 'رسیدونه',
  'reports': 'رپورټونه',
  'settings': 'تنظیمات',
  'clientDirectory': 'د پیرودونکو لست',
  'customerManagement': 'د پیرودونکو مدیریت',
  'customerSubtitle': 'پیرودونکي، تاریخچه او د اندازو پروفایلونه اداره کړئ.',
  'customerSearchHint': 'په نوم، فون یا آی ډي پیرودونکی ولټوئ...',
  'createNewOrder': 'نوی آرډر جوړ کړئ',
  'newOrderSubtitle': 'پیرودونکی، ټوکر، رنګونه، اندازې او تفصیل وټاکئ.',
  'newOrderSearchHint': 'آرډرونه یا پیرودونکي ولټوئ...',
  'customer': 'پیرودونکی',
  'fabric': 'ټوکر',
  'measures': 'اندازې',
  'details': 'تفصیل',
  'wool': 'وړۍ',
  'cotton': 'کاټن',
  'linen': 'لینن',
  'silk': 'ورېښم',
  'orderManagement': 'د آرډر مدیریت',
  'orderSubtitle': 'د ورکشاپ ټول آرډرونه د تولید پړاوونو کې اداره کړئ.',
  'orderSearchHint': 'آرډرونه یا پیرودونکي ولټوئ...',
  'all': 'ټول',
  'today': 'نن',
  'pending': 'انتظار',
  'ready': 'چمتو',
  'urgent': 'بیړنی',
  'invoiceManagement': 'د رسیدونو مدیریت',
  'invoiceSubtitle': 'رسیدونه، حالتونه او تفصیل وګورئ.',
  'invoiceSearchHint': 'رسیدونه ولټوئ...',
  'reportsTitle': 'د کاروبار راپورونه',
  'reportsSubtitle': 'عاید، آرډرونه، پیرودونکي او ورکشاپ وڅارئ.',
  'settingsSubtitle': 'اکاونټ، ژبه، خبرتیاوې او سیسټم تنظیمات اداره کړئ.',
  'businessProfile': 'د کاروبار پروفایل',
  'preferences': 'غوره توبونه',
  'language': 'ژبه',
  'currency': 'اسعار',
  'security': 'امنیت',
  'fullName': 'بشپړ نوم',
  'email': 'ایمیل',
  'role': 'رول',
  'approval': 'منظوري',
  'notSet': 'نه دی ټاکل شوی',
  'enabled': 'فعال',
  'off': 'بند',
  'notSignedIn': 'نه یاست ننوتلي',
  'notAvailable': 'نشته',
  'approved': 'منظور',
  'waiting': 'انتظار',
};

final _localizedValues = {
  AppLanguage.english: _english,
  AppLanguage.urdu: _urdu,
  AppLanguage.pashto: _pashto,
};
