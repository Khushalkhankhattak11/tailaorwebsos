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

    expect(find.text('خوش آمدید'), findsOneWidget);
    expect(find.text('اکاؤنٹ بنائیں'), findsNothing);
    expect(find.text('پورا نام'), findsNothing);

    await tester.tap(find.text('Signup'));
    await tester.pumpAndSettle();

    expect(find.text('اکاؤنٹ بنائیں'), findsWidgets);
    expect(find.text('پورا نام'), findsOneWidget);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('خوش آمدید'), findsOneWidget);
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
    await tester.tap(find.text('لاگ اِن'));
    await tester.pumpAndSettle();

    expect(find.text('خوش آمدید، احمد'), findsOneWidget);
    expect(find.text('فعال آرڈرز'), findsOneWidget);
    expect(find.text('Google'), findsNothing);
  });

  testWidgets('logout returns to login screen', (WidgetTester tester) async {
    await tester.pumpWidget(testApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText).at(0), 'owner@test.com');
    await tester.enterText(find.byType(EditableText).at(1), 'secret123');
    await tester.tap(find.text('لاگ اِن'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('لاگ آؤٹ'));
    await tester.pumpAndSettle();

    expect(find.text('خوش آمدید'), findsOneWidget);
  });

  testWidgets('drawer navigates to dynamic app sections', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(testApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText).at(0), 'owner@test.com');
    await tester.enterText(find.byType(EditableText).at(1), 'secret123');
    await tester.tap(find.text('لاگ اِن'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('گاہک'));
    await tester.pumpAndSettle();
    expect(find.text('گاہک مینجمنٹ'), findsOneWidget);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('نیا آرڈر'));
    await tester.pumpAndSettle();
    expect(find.text('گاہک بنائیں'), findsOneWidget);
    expect(find.text('کپڑے پر جائیں'), findsOneWidget);
    expect(find.text('فون نمبر'), findsOneWidget);
    expect(find.text('سیریل نمبر'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'نام'), 'Khan');
    await tester.enterText(
      find.widgetWithText(TextField, 'فون نمبر'),
      '03001234567',
    );
    await tester.ensureVisible(find.text('محفوظ کریں'));
    await tester.tap(find.text('محفوظ کریں'));
    await tester.pumpAndSettle();
    expect(find.text('کپڑا اور رنگ'), findsOneWidget);
    expect(find.text('کالا'), findsOneWidget);
    expect(find.text('سنہری'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextField, 'کپڑے کی قیمت'),
      '3500',
    );
    await tester.pumpAndSettle();
    expect(find.text('Rs. 3,500'), findsWidgets);
    await tester.ensureVisible(find.text('میرون'));
    await tester.tap(find.text('میرون'));
    await tester.pumpAndSettle();
    expect(find.text('2 منتخب'), findsOneWidget);
    await tester.ensureVisible(find.text('اگلا'));
    await tester.tap(find.text('اگلا'));
    await tester.pumpAndSettle();
    expect(find.text('پیمائشیں شامل کریں'), findsOneWidget);
    expect(find.text('پیمائش ٹیمپلیٹ'), findsOneWidget);
    expect(find.text('بالغ مرد'), findsOneWidget);
    expect(find.text('Kameez / قمیض'), findsOneWidget);
    expect(find.text('Shalwar / شلوار'), findsOneWidget);
    expect(find.text('اسٹائل ترجیحات'), findsOneWidget);
    expect(find.text('اضافی نوٹس'), findsOneWidget);
    expect(find.text('Front\nPocket'), findsOneWidget);
    expect(find.textContaining('شلوار ڈھیلی'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).first, '12');
    await tester.pumpAndSettle();
    expect(find.text('تفصیل پر جائیں'), findsOneWidget);
    await tester.ensureVisible(find.text('تفصیل پر جائیں'));
    await tester.tap(find.text('تفصیل پر جائیں'));
    await tester.pumpAndSettle();
    expect(find.text('Payment'), findsWidgets);
    expect(find.text('Special Instructions'), findsOneWidget);
    expect(find.text('Order Timeline'), findsOneWidget);
    expect(find.text('Urgent Order'), findsOneWidget);
    expect(find.text('Complete Order & Generate Invoice'), findsOneWidget);
    await tester.ensureVisible(find.text('Complete Order & Generate Invoice'));
    await tester.tap(find.text('Complete Order & Generate Invoice'));
    await tester.pumpAndSettle();
    expect(find.text('گاہک بنائیں'), findsOneWidget);
    expect(find.text('Rs. 3,500'), findsNothing);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('آرڈرز'));
    await tester.pumpAndSettle();
    expect(find.text('آرڈر مینجمنٹ'), findsOneWidget);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('رسیدیں'));
    await tester.pumpAndSettle();
    expect(find.text('رسید مینجمنٹ'), findsOneWidget);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('رپورٹس'));
    await tester.pumpAndSettle();
    expect(find.text('کاروباری رپورٹس'), findsOneWidget);

    await tester.tap(find.byTooltip('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('سیٹنگز'));
    await tester.pumpAndSettle();
    expect(find.text('بزنس پروفائل'), findsWidgets);
  });
}
