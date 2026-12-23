import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/widgets/svg_icon.dart';

void main() {
  group('SvgIcon', () {
    testWidgets('renders SvgPicture with correct size', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SvgIcon('assets/svgs/arrow.svg', Colors.black, 25),
          ),
        ),
      );

      final svgPicture = tester.widget<SvgPicture>(find.byType(SvgPicture));

      expect(svgPicture.width, 25);
      expect(svgPicture.height, 25);
    });

    testWidgets('applies color filter', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SvgIcon('assets/svgs/arrow.svg', Colors.red, 20),
          ),
        ),
      );

      final svgPicture = tester.widget<SvgPicture>(find.byType(SvgPicture));

      expect(
        svgPicture.colorFilter,
        const ColorFilter.mode(Colors.red, BlendMode.srcIn),
      );
    });

    testWidgets('wraps SvgPicture in Center', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SvgIcon('assets/svgs/arrow.svg', Colors.black, 25),
          ),
        ),
      );

      expect(
        find.ancestor(
          of: find.byType(SvgPicture),
          matching: find.byType(Center),
        ),
        findsOneWidget,
      );
    });
  });
}
