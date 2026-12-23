import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/widgets/custom_text.dart';

void main() {
  group('CustomText', () {
    testWidgets('renders the given text', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: CustomText(text: 'Hello')),
        ),
      );

      expect(find.text('Hello'), findsOneWidget);
    });

    testWidgets('applies default style values', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: CustomText(text: 'Default')),
        ),
      );

      final textWidget = tester.widget<Text>(find.text('Default'));
      final style = textWidget.style!;

      expect(style.color, Colors.white);
      expect(style.fontSize, 16);
      expect(style.fontWeight, FontWeight.normal);
      expect(style.fontFamily, 'TenorSans');
      expect(style.letterSpacing, 1);
      expect(style.height, 1);
      expect(textWidget.maxLines, 1);
      expect(textWidget.overflow, TextOverflow.ellipsis);
    });

    testWidgets('applies custom style values', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomText(
              text: 'Custom',
              color: Colors.red,
              size: 20,
              weight: FontWeight.bold,
              letter: 2,
              height: 1.5,
              maxLines: 3,
              overflow: TextOverflow.fade,
            ),
          ),
        ),
      );

      final textWidget = tester.widget<Text>(find.text('Custom'));
      final style = textWidget.style!;

      expect(style.color, Colors.red);
      expect(style.fontSize, 20);
      expect(style.fontWeight, FontWeight.bold);
      expect(style.letterSpacing, 2);
      expect(style.height, 1.5);
      expect(textWidget.maxLines, 3);
      expect(textWidget.overflow, TextOverflow.fade);
    });
  });
}
