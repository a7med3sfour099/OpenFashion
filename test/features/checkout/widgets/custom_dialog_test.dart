import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/features/CheckOut/widgets/custom_dialog.dart';

void main() {
  group('CustomDialog', () {
    Future<void> pumpDialog(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1500, 3000);
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: CustomDialog())),
      );
    }

    testWidgets('renders Payment Success title', (tester) async {
      await pumpDialog(tester);

      expect(find.text('PAYMENT SUCCESS'), findsOneWidget);
    });

    testWidgets('renders payment success message', (tester) async {
      await pumpDialog(tester);

      expect(find.text('YOUR PAYMENT WAS SUCCESS'), findsOneWidget);
    });

    testWidgets('renders Payment ID', (tester) async {
      await pumpDialog(tester);

      expect(find.text('PAYMENT ID: 1234567890'), findsOneWidget);
    });

    testWidgets('renders Submit and Cancel buttons', (tester) async {
      await pumpDialog(tester);

      expect(find.text('SUBMIT'), findsOneWidget);
      expect(find.text('CANCEL'), findsOneWidget);
    });
  });
}
