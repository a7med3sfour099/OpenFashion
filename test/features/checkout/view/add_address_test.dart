import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/features/CheckOut/data/address_model.dart';
import 'package:openfashion/features/CheckOut/view/add_address.dart';

void main() {
  group('AddAddress Screen', () {
    Future<void> pumpAddAddress(
      WidgetTester tester, {
      AddressModel? editData,
    }) async {
      tester.view.physicalSize = const Size(1500, 3000);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(home: AddAddress(editData: editData)),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('renders all form fields', (tester) async {
      await pumpAddAddress(tester);

      expect(find.text('First name'), findsOneWidget);
      expect(find.text('Last name'), findsOneWidget);
      expect(find.text('Adress'), findsOneWidget);
      expect(find.text('City'), findsOneWidget);
      expect(find.text('State'), findsOneWidget);
      expect(find.text('ZIP code'), findsOneWidget);
      expect(find.text('Phone number'), findsOneWidget);
      expect(find.text('ADD NOW'), findsOneWidget);
    });

    testWidgets('shows validation errors when submitting empty form', (
      tester,
    ) async {
      await pumpAddAddress(tester);

      await tester.tap(find.text('ADD NOW'));
      await tester.pump();

      // 7 حقول كلها Required
      expect(find.text('Required'), findsNWidgets(7));
    });

    testWidgets('shows invalid number error for short phone', (tester) async {
      await pumpAddAddress(tester);

      await tester.enterText(find.byType(TextFormField).at(0), 'John');
      await tester.enterText(find.byType(TextFormField).at(1), 'Doe');
      await tester.enterText(find.byType(TextFormField).at(2), '123 Main St');
      await tester.enterText(find.byType(TextFormField).at(3), 'New York');
      await tester.enterText(find.byType(TextFormField).at(4), 'NY');
      await tester.enterText(find.byType(TextFormField).at(5), '10001');
      await tester.enterText(find.byType(TextFormField).at(6), '123');

      await tester.tap(find.text('ADD NOW'));
      await tester.pump();

      expect(find.text('Invalid number'), findsOneWidget);
    });

    testWidgets('saves valid address and pops with AddressModel', (
      tester,
    ) async {
      AddressModel? result;

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                result = await Navigator.push<AddressModel>(
                  context,
                  MaterialPageRoute(builder: (_) => const AddAddress()),
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField).at(0), 'John');
      await tester.enterText(find.byType(TextFormField).at(1), 'Doe');
      await tester.enterText(find.byType(TextFormField).at(2), '123 Main St');
      await tester.enterText(find.byType(TextFormField).at(3), 'New York');
      await tester.enterText(find.byType(TextFormField).at(4), 'NY');
      await tester.enterText(find.byType(TextFormField).at(5), '10001');
      await tester.enterText(find.byType(TextFormField).at(6), '0123456789');

      await tester.tap(find.text('ADD NOW'));
      await tester.pumpAndSettle();

      expect(result, isNotNull);
      expect(result!.firstName, 'John');
      expect(result!.lastName, 'Doe');
      expect(result!.city, 'New York');
      expect(result!.phoneNumber, '0123456789');
    });

    testWidgets('pre-fills fields when editData is provided', (tester) async {
      final existing = AddressModel(
        firstName: 'Jane',
        lastName: 'Smith',
        address: '456 Oak Ave',
        city: 'Boston',
        state: 'MA',
        zipCode: '02101',
        phoneNumber: '0987654321',
      );

      await pumpAddAddress(tester, editData: existing);

      expect(find.text('Jane'), findsOneWidget);
      expect(find.text('Smith'), findsOneWidget);
      expect(find.text('456 Oak Ave'), findsOneWidget);
      expect(find.text('Boston'), findsOneWidget);
      expect(find.text('MA'), findsOneWidget);
      expect(find.text('02101'), findsOneWidget);
      expect(find.text('0987654321'), findsOneWidget);
    });
  });
}
