import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/features/Card/view/card.dart';
import 'package:openfashion/features/CheckOut/view/place_order.dart';
import 'package:openfashion/features/CheckOut/view/add_address.dart';

void main() {
  group('PlaceOrder Screen', () {
    Future<void> pumpPlaceOrder(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1500, 3000);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MaterialApp(
          home: PlaceOrder(
            name: 'Test Product',
            image: 'assets/logo/logo.png',
            price: 100.0,
            qty: 2,
            total: 200.0,
            description: 'Test Description',
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('renders checkout header and initial totals', (tester) async {
      await pumpPlaceOrder(tester);

      expect(find.text('CHECKOUT'), findsOneWidget);
      expect(find.text('\$200.00'), findsOneWidget);
    });

    testWidgets('renders shipping address and payment method placeholders', (
      tester,
    ) async {
      await pumpPlaceOrder(tester);

      expect(find.text('Add Shipping Address'), findsOneWidget);
      expect(find.text('Select Payment Method'), findsOneWidget);
    });

    testWidgets('opens AddAddress screen when Add Shipping Address tapped', (
      tester,
    ) async {
      await pumpPlaceOrder(tester);

      await tester.tap(find.text('Add Shipping Address'));
      await tester.pumpAndSettle();

      expect(find.byType(AddAddress), findsOneWidget);
    });
    testWidgets('opens CardScreen when Select Payment Method tapped', (
      tester,
    ) async {
      await pumpPlaceOrder(tester);

      await tester.tap(find.text('Select Payment Method'));
      await tester.pumpAndSettle();

      expect(find.byType(CardScreen), findsOneWidget);
    });
  });
}
