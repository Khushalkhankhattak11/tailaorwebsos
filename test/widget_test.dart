import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tailorweb/features/auth/data/auth_repository.dart';
import 'package:tailorweb/main.dart';

void main() {
  Widget testApp() {
    return TailorFlowApp(authRepository: LocalAuthRepository());
  }

  testWidgets('auth screen switches between login and signup', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(testApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Create your account'), findsNothing);
    expect(find.text('Full name'), findsNothing);

    await tester.tap(find.text('Signup'));
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Full name'), findsOneWidget);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('auth screen submits with email and password only', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(testApp());
    await tester.pumpAndSettle();

    expect(find.text('or continue with'), findsNothing);
    expect(find.text('Google'), findsNothing);

    await tester.enterText(find.byType(EditableText).at(0), 'owner@test.com');
    await tester.enterText(find.byType(EditableText).at(1), 'secret123');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back, Ahmed'), findsOneWidget);
    expect(find.text('Active Orders'), findsOneWidget);
    expect(find.text('Google'), findsNothing);
  });

  testWidgets('logout returns to login screen', (WidgetTester tester) async {
    await tester.pumpWidget(testApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText).at(0), 'owner@test.com');
    await tester.enterText(find.byType(EditableText).at(1), 'secret123');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('drawer navigates to dynamic app sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(testApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText).at(0), 'owner@test.com');
    await tester.enterText(find.byType(EditableText).at(1), 'secret123');
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Customers'));
    await tester.pumpAndSettle();
    expect(find.text('Customer Management'), findsOneWidget);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('New Order'));
    await tester.pumpAndSettle();
    expect(find.text('Select or Create Customer'), findsOneWidget);
    expect(find.text('Continue to Fabric'), findsOneWidget);
    await tester.tap(find.text('New Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Phone Number'), findsOneWidget);
    expect(find.text('Serial Number'), findsOneWidget);
    await tester.ensureVisible(find.text('Continue to Fabric'));
    await tester.tap(find.text('Continue to Fabric'));
    await tester.pumpAndSettle();
    expect(find.text('Fabric & Colors'), findsOneWidget);
    expect(find.text('Black'), findsOneWidget);
    expect(find.text('Gold'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextField, 'Fabric Price'),
      '3500',
    );
    await tester.pumpAndSettle();
    expect(find.text('Rs. 3,500'), findsWidgets);
    await tester.ensureVisible(find.text('Maroon'));
    await tester.tap(find.text('Maroon'));
    await tester.pumpAndSettle();
    expect(find.text('2 selected'), findsOneWidget);
    await tester.ensureVisible(find.text('Next'));
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Add Measurements'), findsOneWidget);
    expect(find.text('Measurement Template'), findsOneWidget);
    expect(find.text('Adult Male'), findsOneWidget);
    expect(find.text('Kameez / قمیض'), findsOneWidget);
    expect(find.text('Shalwar / شلوار'), findsOneWidget);
    expect(find.text('STYLING PREFERENCES'), findsOneWidget);
    expect(find.text('ADDITIONAL NOTES'), findsOneWidget);
    expect(find.text('Front\nPocket'), findsOneWidget);
    expect(find.textContaining('Loose fit'), findsOneWidget);
    expect(find.text('Continue to Details'), findsOneWidget);
    await tester.ensureVisible(find.text('Continue to Details'));
    await tester.tap(find.text('Continue to Details'));
    await tester.pumpAndSettle();
    expect(find.text('Measurement Price'), findsWidgets);
    expect(find.text('Special Instructions'), findsOneWidget);
    expect(find.text('Order Timeline'), findsOneWidget);
    expect(find.text('Urgent Order'), findsOneWidget);
    expect(find.text('Complete Order & Generate Invoice'), findsOneWidget);
    await tester.ensureVisible(find.text('Complete Order & Generate Invoice'));
    await tester.tap(find.text('Complete Order & Generate Invoice'));
    await tester.pumpAndSettle();
    expect(find.text('Select or Create Customer'), findsOneWidget);
    expect(find.text('Rs. 3,500'), findsNothing);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Orders'));
    await tester.pumpAndSettle();
    expect(find.text('Order Management'), findsOneWidget);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Invoices'));
    await tester.pumpAndSettle();
    expect(find.text('Invoices Management'), findsOneWidget);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reports'));
    await tester.pumpAndSettle();
    expect(find.text('Business Reports & Analytics'), findsOneWidget);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Business Profile'), findsOneWidget);
  });
}
