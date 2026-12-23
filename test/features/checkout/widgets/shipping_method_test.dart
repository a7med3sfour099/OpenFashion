import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/features/CheckOut/widgets/shipping_method.dart';

void main() {
  group('ShippingMethod', () {
    testWidgets('renders Shipping Method title', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: ShippingMethod())),
      );

      expect(find.text('SHIPPING METHOD'), findsOneWidget);
    });

    testWidgets('renders Pickup at store option', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: ShippingMethod())),
      );

      expect(find.text('Pickup at store'), findsOneWidget);
    });
  });
}
