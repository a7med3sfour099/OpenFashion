import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/widgets/custom_cart.dart';

void main() {
  group('CustomCart', () {
    Future<void> pumpCart(
      WidgetTester tester, {
      int qty = 1,
      double price = 100,
      Function(int)? onChange,
    }) async {
      tester.view.physicalSize = const Size(1200, 2400);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomCart(
              name: 'Test Product',
              image: 'assets/logo/logo.png',
              price: price,
              description: 'Test description',
              qty: qty,
              onChange: onChange ?? (_) {},
            ),
          ),
        ),
      );
    }

    testWidgets('shows initial quantity from widget.qty', (tester) async {
      await pumpCart(tester, qty: 2);
      expect(find.text('2'), findsOneWidget);
    });

    testWidgets('increments quantity and calls onChange', (tester) async {
      int? changedQty;
      await pumpCart(tester, qty: 1, onChange: (q) => changedQty = q);

      await tester.tap(find.byType(GestureDetector).last);
      await tester.pump();

      expect(find.text('2'), findsOneWidget);
      expect(changedQty, 2);
    });

    testWidgets('does not go below 1', (tester) async {
      int? changedQty;
      await pumpCart(tester, qty: 1, onChange: (q) => changedQty = q);

      await tester.tap(find.byType(GestureDetector).first);
      await tester.pump();

      expect(find.text('1'), findsOneWidget);
      expect(changedQty, isNull);
    });

    testWidgets('displays formatted price', (tester) async {
      await pumpCart(tester, price: 99.5);
      expect(find.text('\$99.50'), findsOneWidget);
    });
  });
}
