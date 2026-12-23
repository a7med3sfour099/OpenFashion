import 'package:flutter_test/flutter_test.dart';

double calculateTotal(double price, int qty) => price * qty;

void main() {
  group('Checkout total calculation', () {
    test('calculates total for qty 1', () {
      expect(calculateTotal(100, 1), 100);
    });

    test('calculates total for qty 3', () {
      expect(calculateTotal(50, 3), 150);
    });

    test('handles decimal prices', () {
      expect(calculateTotal(19.99, 2), closeTo(39.98, 0.001));
    });

    test('returns 0 when qty is 0', () {
      expect(calculateTotal(100, 0), 0);
    });
  });
}
