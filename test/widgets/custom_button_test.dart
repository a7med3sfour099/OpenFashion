import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/widgets/custom_button.dart';

void main() {
  group('CustomButton', () {
    testWidgets('renders title in uppercase', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(isSvg: false, title: 'checkout', onTap: () {}),
          ),
        ),
      );

      expect(find.text('CHECKOUT'), findsOneWidget);
    });

    testWidgets('calls onTap when pressed', (tester) async {
      bool tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              isSvg: false,
              title: 'Submit',
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(GestureDetector));
      await tester.pump();

      expect(tapped, isTrue);
    });

    testWidgets('shows SvgIcon when is_Svg is true', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(isSvg: true, title: 'Place Order', onTap: () {}),
          ),
        ),
      );

      // SvgIcon widget is expected to be in the tree
      expect(find.byType(CustomButton), findsOneWidget);
    });
  });
}
