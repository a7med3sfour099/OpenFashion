import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/features/CheckOut/widgets/promo.dart';

void main() {
  group('Promo', () {
    testWidgets('renders Apply Promo Code text', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Promo())));

      expect(find.text('Apply Promo Code'), findsOneWidget);
    });

    testWidgets('renders Delivery text', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Promo())));

      expect(find.text('Delivery'), findsOneWidget);
    });

    testWidgets('renders Free text', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Promo())));

      expect(find.text('Free'), findsOneWidget);
    });
  });
}
