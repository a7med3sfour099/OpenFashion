import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_test/flutter_test.dart';

String typeToName(CardType type) {
  switch (type) {
    case CardType.visa:
      return 'Visa';
    case CardType.mastercard:
      return 'Master Card';
    default:
      return 'Card';
  }
}

String typeToSvg(CardType type) {
  switch (type) {
    case CardType.visa:
      return 'assets/svgs/visa.svg';
    case CardType.mastercard:
      return 'assets/svgs/Mastercard.svg';
    default:
      return 'assets/svgs/Mastercard.svg';
  }
}

String last4Of(String cardNumber) {
  final digits = cardNumber.replaceAll(' ', '');
  return digits.length >= 4 ? digits.substring(digits.length - 4) : digits;
}

void main() {
  group('typeToName', () {
    test('returns Visa for CardType.visa', () {
      expect(typeToName(CardType.visa), 'Visa');
    });

    test('returns Master Card for CardType.mastercard', () {
      expect(typeToName(CardType.mastercard), 'Master Card');
    });

    test('returns Card for other types', () {
      expect(typeToName(CardType.otherBrand), 'Card');
    });
  });

  group('typeToSvg', () {
    test('returns visa.svg for CardType.visa', () {
      expect(typeToSvg(CardType.visa), 'assets/svgs/visa.svg');
    });

    test('returns Mastercard.svg for CardType.mastercard', () {
      expect(typeToSvg(CardType.mastercard), 'assets/svgs/Mastercard.svg');
    });

    test('falls back to Mastercard.svg for other types', () {
      expect(typeToSvg(CardType.otherBrand), 'assets/svgs/Mastercard.svg');
    });
  });

  group('last4Of', () {
    test('extracts last 4 digits from formatted number', () {
      expect(last4Of('2365 3654 2365 3698'), '3698');
    });

    test('extracts last 4 digits from unformatted number', () {
      expect(last4Of('1234567890123456'), '3456');
    });

    test('returns whole string when fewer than 4 digits', () {
      expect(last4Of('123'), '123');
    });

    test('returns empty string for empty input', () {
      expect(last4Of(''), '');
    });
  });
}
