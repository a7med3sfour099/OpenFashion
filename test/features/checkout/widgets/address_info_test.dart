import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/features/CheckOut/data/address_model.dart';
import 'package:openfashion/features/CheckOut/widgets/address_info.dart';

void main() {
  group('AddressInfo', () {
    final address = AddressModel(
      firstName: 'John',
      lastName: 'Doe',
      address: '123 Main St',
      city: 'New York',
      state: 'NY',
      zipCode: '10001',
      phoneNumber: '0123456789',
    );

    Future<void> pumpAddress(WidgetTester tester, {VoidCallback? onTap}) async {
      tester.view.physicalSize = const Size(1200, 2400);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Material(
            child: AddressInfo(savedAddress: address, onTap: onTap),
          ),
        ),
      );
    }

    testWidgets('renders full name', (tester) async {
      await pumpAddress(tester);
      expect(find.text('John Doe'), findsOneWidget);
    });

    testWidgets('renders address details', (tester) async {
      await pumpAddress(tester);
      expect(find.text('123 Main St\nNew York, NY 10001'), findsOneWidget);
    });

    testWidgets('renders phone number', (tester) async {
      await pumpAddress(tester);
      expect(find.text('[0123456789]'), findsOneWidget);
    });

    testWidgets('calls onTap when tapped', (tester) async {
      bool tapped = false;
      await pumpAddress(tester, onTap: () => tapped = true);

      final gestureFinder = find.descendant(
        of: find.byType(AddressInfo),
        matching: find.byType(GestureDetector),
      );

      await tester.tapAt(tester.getCenter(gestureFinder.first));
      await tester.pump();

      expect(tapped, isTrue);
    });
  });
}
