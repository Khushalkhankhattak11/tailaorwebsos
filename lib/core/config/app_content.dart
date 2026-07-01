import 'package:flutter/material.dart';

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
  });

  final String name;
  final String phone;
  final String customerId;
  final String lastOrder;
  final String totalOrders;
  final String status;
}

class NewOrderContent {
  NewOrderContent({
    required this.title,
    required this.subtitle,
    required this.searchHint,
    required this.steps,
    required this.customers,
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
  });

  final String orderNo;
  final String customer;
  final String item;
  final String date;
  final String amount;
  final String status;
  final String priority;
  final String measurement;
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
  });

  final String invoiceNo;
  final String date;
  final String customer;
  final String description;
  final String amount;
  final String status;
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
  SettingsItem({required this.label, required this.value, this.enabled});

  final String label;
  final String value;
  final bool? enabled;
}

class AppContentRepository {
  AppContent load() {
    return AppContent(
      brand: BrandContent(
        name: 'TailorFlow',
        caption: 'Premium tailoring SaaS',
        headline:
            'Manage your tailoring studio from first measurement to final order.',
        description:
            'TailorFlow keeps customer profiles, orders, invoices, and deadlines organized for every screen your team uses.',
      ),
      auth: AuthContent(
        loginTitle: 'Welcome back',
        loginSubtitle:
            'Sign in with email and password to manage your workshop.',
        signupTitle: 'Create your account',
        signupSubtitle: 'Start organizing orders, customers, and invoices.',
        emailLabel: 'Work email',
        emailHint: 'name@tailorflow.com',
        passwordLabel: 'Password',
        passwordHint: 'Enter your password',
        nameLabel: 'Full name',
        nameHint: 'Khan Tailors',
        loginButton: 'Sign in',
        signupButton: 'Create account',
        forgotPassword: 'Forgot password?',
      ),
      dashboard: DashboardContent(
        searchHint: 'Search orders, customers, or invoices...',
        greeting: 'Welcome back, Ahmed',
        subtitle: 'Here is the live overview of your tailoring workshop.',
        primaryAction: 'New Customer',
        secondaryAction: 'New Order',
        adminName: 'Ahmed Khan',
        adminRole: 'Master Tailor',
        navItems: [
          NavItem(
            id: 'dashboard',
            icon: Icons.dashboard_outlined,
            label: 'Dashboard',
          ),
          NavItem(
            id: 'customers',
            icon: Icons.person_outline,
            label: 'Customers',
          ),
          NavItem(
            id: 'new_order',
            icon: Icons.add_circle_outline,
            label: 'New Order',
          ),
          NavItem(
            id: 'orders',
            icon: Icons.shopping_cart_outlined,
            label: 'Orders',
          ),
          NavItem(
            id: 'measurements',
            icon: Icons.straighten,
            label: 'Measurements',
          ),
          NavItem(
            id: 'invoices',
            icon: Icons.receipt_long_outlined,
            label: 'Invoices',
          ),
          NavItem(
            id: 'reports',
            icon: Icons.analytics_outlined,
            label: 'Reports',
          ),
          NavItem(
            id: 'settings',
            icon: Icons.settings_outlined,
            label: 'Settings',
          ),
        ],
        stats: [
          DashboardStat(
            icon: Icons.shopping_bag_outlined,
            label: 'Active Orders',
            value: '128',
            trend: '+12 this week',
          ),
          DashboardStat(
            icon: Icons.person_add_alt_outlined,
            label: 'New Customers',
            value: '24',
            trend: '+8.4%',
          ),
          DashboardStat(
            icon: Icons.event_available_outlined,
            label: 'Due Today',
            value: '11',
            trend: '3 urgent',
          ),
        ],
        orders: [
          RecentOrder(
            customer: 'Usman Ali',
            details: '3-piece suit - charcoal wool',
            status: 'In Stitching',
            amount: 'Rs 32,000',
          ),
          RecentOrder(
            customer: 'Sara Noor',
            details: 'Formal dress alterations',
            status: 'Ready',
            amount: 'Rs 8,500',
          ),
          RecentOrder(
            customer: 'Hamza Malik',
            details: 'Wedding sherwani',
            status: 'Measurement',
            amount: 'Rs 45,000',
          ),
        ],
      ),
      customers: CustomerContent(
        eyebrow: 'Client Directory',
        title: 'Customer Management',
        subtitle:
            'Manage your client base, tailoring history, and measurement profiles with precision.',
        searchHint: 'Search customers by name, phone or ID...',
        primaryAction: 'New Customer',
        stats: [
          DashboardStat(
            icon: Icons.group_outlined,
            label: 'Total Customers',
            value: '1,248',
            trend: '+32 this month',
          ),
          DashboardStat(
            icon: Icons.verified_user_outlined,
            label: 'Active Clients',
            value: '836',
            trend: '67%',
          ),
          DashboardStat(
            icon: Icons.history_outlined,
            label: 'Repeat Orders',
            value: '412',
            trend: '+14.2%',
          ),
        ],
        customers: [
          CustomerRecord(
            name: 'Zeeshan Malik',
            phone: '+92 300 1122334',
            customerId: 'CUS-1024',
            lastOrder: 'Premium Sherwani Set',
            totalOrders: '12 orders',
            status: 'VIP',
          ),
          CustomerRecord(
            name: 'Sara Noor',
            phone: '+92 321 5566778',
            customerId: 'CUS-1041',
            lastOrder: 'Formal dress alterations',
            totalOrders: '5 orders',
            status: 'Active',
          ),
          CustomerRecord(
            name: 'Hamza Malik',
            phone: '+92 333 9988776',
            customerId: 'CUS-1089',
            lastOrder: 'Wedding sherwani',
            totalOrders: '3 orders',
            status: 'New',
          ),
        ],
      ),
      newOrder: NewOrderContent(
        title: 'Create New Order',
        subtitle:
            'Select customer, fabric, colors, measurements, and final order details.',
        searchHint: 'Search orders, customers...',
        steps: ['Customer', 'Fabric', 'Measures', 'Details'],
        customers: ['Muhammad Arshad', 'Yaseen Khan', 'Zeeshan Malik'],
        fabrics: [
          FabricOption(
            id: 'wool',
            name: 'Wool',
            description: 'Premium suiting and sherwani base fabric.',
            icon: Icons.texture,
          ),
          FabricOption(
            id: 'cotton',
            name: 'Cotton',
            description: 'Breathable daily and semi-formal fabric.',
            icon: Icons.checkroom_outlined,
          ),
          FabricOption(
            id: 'linen',
            name: 'Linen',
            description: 'Lightweight summer tailoring fabric.',
            icon: Icons.waves_outlined,
          ),
          FabricOption(
            id: 'silk',
            name: 'Silk',
            description: 'Luxury finish for premium occasion wear.',
            icon: Icons.auto_awesome,
          ),
        ],
        colors: [
          FabricColorOption(
            id: 'black',
            name: 'Black',
            color: Color(0xFF111827),
          ),
          FabricColorOption(id: 'navy', name: 'Navy', color: Color(0xFF172554)),
          FabricColorOption(
            id: 'charcoal',
            name: 'Charcoal',
            color: Color(0xFF374151),
          ),
          FabricColorOption(
            id: 'cream',
            name: 'Cream',
            color: Color(0xFFF5F0DC),
          ),
          FabricColorOption(
            id: 'maroon',
            name: 'Maroon',
            color: Color(0xFF7F1D1D),
          ),
          FabricColorOption(
            id: 'olive',
            name: 'Olive',
            color: Color(0xFF3F6212),
          ),
          FabricColorOption(
            id: 'slate',
            name: 'Slate',
            color: Color(0xFF475569),
          ),
          FabricColorOption(id: 'gold', name: 'Gold', color: Color(0xFFD97706)),
        ],
        measurements: [
          MeasurementInput(label: 'Shoulder', value: '18.5', unit: '"'),
          MeasurementInput(label: 'Chest', value: '42', unit: '"'),
          MeasurementInput(label: 'Sleeve', value: '24.5', unit: '"'),
          MeasurementInput(label: 'Length', value: '40', unit: '"'),
          MeasurementInput(label: 'Waist', value: '34', unit: '"'),
          MeasurementInput(label: 'Neck', value: '15.5', unit: '"'),
        ],
        customerId: '#CUST-8821',
        baseStitchingPrice: 2500,
        measurementPrice: 1600,
      ),
      orders: OrderContent(
        title: 'Order Management',
        subtitle:
            'Track and manage bespoke tailoring commissions across your workshop.',
        searchHint: 'Search orders, clients...',
        filters: ['All', 'Today', 'Pending', 'Ready', 'Urgent'],
        orders: [
          OrderRecord(
            orderNo: 'ORD-4822',
            customer: 'Alexander Rossi',
            item: 'Charcoal Slim Fit Suit',
            date: 'Apr 24, 2024',
            amount: 'PKR 72,000',
            status: 'Pending',
            priority: 'Normal',
            measurement: 'Chest 40 • Waist 34',
          ),
          OrderRecord(
            orderNo: 'ORD-4823',
            customer: 'Zeeshan Malik',
            item: 'Premium Sherwani Set',
            date: 'Apr 25, 2024',
            amount: 'PKR 145,000',
            status: 'In Stitching',
            priority: 'Urgent',
            measurement: 'Shoulder 18 • Length 42',
          ),
          OrderRecord(
            orderNo: 'ORD-4824',
            customer: 'Sara Noor',
            item: 'Formal Dress Alterations',
            date: 'Apr 26, 2024',
            amount: 'PKR 18,500',
            status: 'Ready',
            priority: 'Normal',
            measurement: 'Hem 2in • Sleeve 1in',
          ),
          OrderRecord(
            orderNo: 'ORD-4825',
            customer: 'Hamza Malik',
            item: 'Wedding Waistcoat',
            date: 'Apr 27, 2024',
            amount: 'PKR 32,000',
            status: 'Measurement',
            priority: 'Review',
            measurement: 'Chest 42 • Waist 36',
          ),
        ],
      ),
      invoices: InvoiceContent(
        title: 'Invoices Management',
        subtitle: 'Review recent invoices, statuses, and invoice details.',
        searchHint: 'Search invoices...',
        invoices: [
          InvoiceRecord(
            invoiceNo: '#INV-2024-089',
            date: 'Jan 24, 2024',
            customer: 'Zeeshan Malik',
            description: '3x Premium Sherwani Set',
            amount: 'PKR 145,000',
            status: 'Paid',
          ),
          InvoiceRecord(
            invoiceNo: '#INV-2024-090',
            date: 'Jan 25, 2024',
            customer: 'Sara Noor',
            description: 'Formal dress alterations',
            amount: 'PKR 18,500',
            status: 'Unpaid',
          ),
          InvoiceRecord(
            invoiceNo: '#INV-2024-091',
            date: 'Jan 26, 2024',
            customer: 'Hamza Malik',
            description: 'Wedding sherwani advance',
            amount: 'PKR 45,000',
            status: 'Partial',
          ),
        ],
      ),
      reports: ReportContent(
        title: 'Business Reports & Analytics',
        subtitle:
            'Track revenue, order performance, customer growth, and workshop health.',
        searchHint: 'Search orders, customers, or reports...',
        stats: [
          DashboardStat(
            icon: Icons.trending_up,
            label: 'Monthly Revenue',
            value: 'PKR 1.2M',
            trend: '+18.5%',
          ),
          DashboardStat(
            icon: Icons.shopping_bag_outlined,
            label: 'Completed Orders',
            value: '342',
            trend: '+27',
          ),
          DashboardStat(
            icon: Icons.person_add_alt_outlined,
            label: 'Customer Growth',
            value: '14.2%',
            trend: 'Healthy',
          ),
        ],
        insights: [
          'Premium sherwani orders are the strongest revenue category this month.',
          'Repeat customers generated 42% of completed order value.',
          'Evening pickup slots are creating the highest completion pressure.',
        ],
        salesBars: [
          ReportBar(label: 'Sherwani', value: 'PKR 520k', percent: 0.86),
          ReportBar(label: 'Suits', value: 'PKR 410k', percent: 0.68),
          ReportBar(label: 'Alterations', value: 'PKR 180k', percent: 0.42),
          ReportBar(label: 'Waistcoats', value: 'PKR 96k', percent: 0.28),
        ],
      ),
      settings: SettingsContent(
        title: 'Settings',
        subtitle:
            'Manage studio profile, language, notifications, and system preferences.',
        searchHint: 'Search settings...',
        sections: [
          SettingsSection(
            title: 'Business Profile',
            description: 'Studio identity and contact details.',
            icon: Icons.storefront_outlined,
            items: [
              SettingsItem(label: 'Studio Name', value: 'Ahmed Khan Tailors'),
              SettingsItem(label: 'Primary Phone', value: '+92 300 1122334'),
              SettingsItem(label: 'City', value: 'Lahore'),
            ],
          ),
          SettingsSection(
            title: 'Preferences',
            description: 'Workspace behavior and localization.',
            icon: Icons.tune_outlined,
            items: [
              SettingsItem(label: 'Language', value: 'English'),
              SettingsItem(label: 'Currency', value: 'PKR'),
              SettingsItem(
                label: 'Order Reminders',
                value: 'Enabled',
                enabled: true,
              ),
            ],
          ),
          SettingsSection(
            title: 'Security',
            description: 'Account and session controls.',
            icon: Icons.shield_outlined,
            items: [
              SettingsItem(
                label: 'Email Login',
                value: 'Enabled',
                enabled: true,
              ),
              SettingsItem(
                label: 'Two-step Verification',
                value: 'Off',
                enabled: false,
              ),
            ],
          ),
        ],
      ),
      featureItems: [
        FeatureItem(icon: Icons.straighten, label: 'Measurements'),
        FeatureItem(icon: Icons.shopping_bag_outlined, label: 'Orders'),
        FeatureItem(icon: Icons.receipt_long_outlined, label: 'Invoices'),
      ],
    );
  }
}
