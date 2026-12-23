import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/features/CheckOut/data/address_model.dart';

void main() {
  group('AddressModel', () {
    test('stores all fields correctly', () {
      final address = AddressModel(
        firstName: 'John',
        lastName: 'Doe',
        address: '123 Main St',
        city: 'New York',
        state: 'NY',
        zipCode: '10001',
        phoneNumber: '0123456789',
      );

      expect(address.firstName, 'John');
      expect(address.lastName, 'Doe');
      expect(address.address, '123 Main St');
      expect(address.city, 'New York');
      expect(address.state, 'NY');
      expect(address.zipCode, '10001');
      expect(address.phoneNumber, '0123456789');
    });

    test('supports empty strings for all fields', () {
      final address = AddressModel(
        firstName: '',
        lastName: '',
        address: '',
        city: '',
        state: '',
        zipCode: '',
        phoneNumber: '',
      );

      expect(address.firstName, isEmpty);
      expect(address.lastName, isEmpty);
      expect(address.address, isEmpty);
      expect(address.city, isEmpty);
      expect(address.state, isEmpty);
      expect(address.zipCode, isEmpty);
      expect(address.phoneNumber, isEmpty);
    });

    test('two instances with same data are not identical', () {
      final a = AddressModel(
        firstName: 'John',
        lastName: 'Doe',
        address: '123 Main St',
        city: 'New York',
        state: 'NY',
        zipCode: '10001',
        phoneNumber: '0123456789',
      );
      final b = AddressModel(
        firstName: 'John',
        lastName: 'Doe',
        address: '123 Main St',
        city: 'New York',
        state: 'NY',
        zipCode: '10001',
        phoneNumber: '0123456789',
      );

      expect(identical(a, b), isFalse);
    });
  });
}
