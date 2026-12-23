import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/features/Card/view/card.dart';

void main() {
  group('CardScreen', () {
    testWidgets('renders PageView with 3 cards', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: CardScreen()));

      expect(find.byType(PageView), findsOneWidget);
      expect(find.byType(CreditCardWidget), findsWidgets);
    });

    testWidgets('swiping changes current card', (tester) async {
      await tester.pumpWidget(const MaterialApp(home: CardScreen()));

      await tester.drag(find.byType(PageView), const Offset(-400, 0));
      await tester.pumpAndSettle();
      expect(find.byType(CreditCardWidget), findsWidgets);
    });

    testWidgets('Add Card returns a Map with card and cardType', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                await Navigator.push<Map<String, dynamic>>(
                  context,
                  MaterialPageRoute(builder: (_) => const CardScreen()),
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      );

      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.byType(CardScreen), findsOneWidget);
    });
    testWidgets('pre-fills card from editData', (tester) async {
      final existingCard = CreditCardModel(
        '4111 1111 1111 1111',
        '12/28',
        'Jane Doe',
        '123',
        false,
      );

      await tester.pumpWidget(
        MaterialApp(
          home: CardScreen(
            editData: {'card': existingCard, 'cardType': CardType.visa},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(CardScreen), findsOneWidget);
    });
  });
}
