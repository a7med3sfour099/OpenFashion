import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/features/CheckOut/view/checkout.dart';
import 'package:openfashion/features/CheckOut/view/place_order.dart';
import 'package:openfashion/widgets/custom_button.dart';
import 'package:openfashion/widgets/custom_cart.dart';

void main() {
  group('Checkout Screen', () {
    Future<void> pumpCheckout(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1500, 3000);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MaterialApp(
          home: Checkout(
            name: 'Test Product',
            image: 'assets/logo/logo.png',
            price: 100.0,
            description: 'Test Description',
          ),
        ),
      );
    }

    testWidgets('renders checkout title and product', (tester) async {
      await pumpCheckout(tester);

      expect(find.text('CHECKOUT'), findsWidgets);
      expect(find.text('TEST PRODUCT'), findsOneWidget);
    });

    testWidgets('increments quantity and updates total', (tester) async {
      await pumpCheckout(tester);

      expect(find.text('\$100.00'), findsNWidgets(2));

      final plusButton = find
          .descendant(
            of: find.byType(CustomCart),
            matching: find.byType(GestureDetector),
          )
          .last;

      await tester.tap(plusButton);
      await tester.pump();

      expect(find.text('\$200.00'), findsOneWidget);
    });

    testWidgets('navigates to PlaceOrder when Checkout button is pressed', (
      tester,
    ) async {
      await pumpCheckout(tester);

      await tester.tap(find.byType(CustomButton).last);
      await tester.pumpAndSettle();

      expect(find.byType(PlaceOrder), findsOneWidget);
    });
  });
}
