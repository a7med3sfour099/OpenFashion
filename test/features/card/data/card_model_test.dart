import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/features/Card/data/card_model.dart';

void main() {
  group('CardData', () {
    test('initialCards returns 3 empty cards', () {
      final cards = CardData.initialCards();

      expect(cards.length, 3);
      for (final card in cards) {
        expect(card.cardNumber, isEmpty);
        expect(card.expiryDate, isEmpty);
        expect(card.cardHolderName, isEmpty);
        expect(card.cvvCode, isEmpty);
        expect(card.isCvvFocused, isFalse);
      }
    });

    test('initialCards returns a new list each call', () {
      final first = CardData.initialCards();
      final second = CardData.initialCards();

      expect(identical(first, second), isFalse);
      expect(identical(first[0], second[0]), isFalse);
    });

    test('cardColors has 3 colors', () {
      expect(CardData.cardColors.length, 3);
    });

    test('cardTypes has 3 distinct types', () {
      expect(CardData.cardTypes.length, 3);
      expect(CardData.cardTypes.toSet().length, 3);
      expect(CardData.cardTypes[0], CardType.mastercard);
      expect(CardData.cardTypes[1], CardType.visa);
      expect(CardData.cardTypes[2], CardType.otherBrand);
    });
  });
}
