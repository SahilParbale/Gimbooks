import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gimbooks_clone/main.dart';

void main() {
  testWidgets('Home dashboard renders authentic sections and floating CTA', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GimBooksApp());

    expect(find.text('My Company'), findsOneWidget);
    expect(find.text('Unregistered'), findsOneWidget);
    expect(find.text('Invoices'), findsOneWidget);
    expect(find.text('Quotations'), findsOneWidget);
    expect(find.text('Purchases'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
    expect(find.text('More Options'), findsOneWidget);
    expect(find.text('Create Invoice'), findsWidgets);
  });

  testWidgets('Bottom navigation switches between all 4 tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GimBooksApp());

    await tester.tap(find.text('GimBooks Pay'));
    await tester.pumpAndSettle();
    expect(find.text('Recharge and Bills'), findsOneWidget);
    expect(find.text('Tax Payments'), findsOneWidget);

    await tester.tap(find.text('Setting'));
    await tester.pumpAndSettle();
    expect(find.text('Document Settings'), findsOneWidget);
    expect(find.text('App Version : 1.0.648'), findsOneWidget);

    await tester.tap(find.text('Contact Us'));
    await tester.pumpAndSettle();
    expect(find.text('Talk To Our Expert'), findsOneWidget);
  });

  testWidgets('Creating an invoice saves it and updates Invoices list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GimBooksApp());

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    expect(find.text('INV1'), findsOneWidget);

    await tester.ensureVisible(find.text('Add Item'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add Item'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextField, 'Item Name'),
      'Consulting Service',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Rate (₹)'),
      '1000',
    );
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Consulting Service'), findsOneWidget);
    expect(find.text('₹ 1180.00'), findsNWidgets(2));

    await tester.tap(find.text('Save Invoice'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Invoices'));
    await tester.pumpAndSettle();

    expect(find.text('Cash Sale'), findsOneWidget);
    expect(find.text('₹ 1180.00'), findsOneWidget);
  });

  testWidgets('Drawer opens and navigates to Buyer List and Edit Business', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GimBooksApp());

    await tester.tap(find.byTooltip('Open Menu'));
    await tester.pumpAndSettle();

    expect(find.text('MASTERS'), findsOneWidget);
    await tester.tap(find.text('Buyer List'));
    await tester.pumpAndSettle();

    expect(find.text('Party Lists'), findsOneWidget);
    expect(find.text('DEMO GST Register Party'), findsOneWidget);
  });
}
