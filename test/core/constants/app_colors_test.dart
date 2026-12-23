import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/core/constants/app_colors.dart';

void main() {
  group('AppColors', () {
    test('primary is a Color', () {
      expect(AppColors.primary, isA<Color>());
    });

    test('secondary is a Color', () {
      expect(AppColors.secondary, isA<Color>());
    });

    test('tertiary is a Color', () {
      expect(AppColors.tertiary, isA<Color>());
    });

    test('primary and secondary are different', () {
      expect(AppColors.primary, isNot(equals(AppColors.secondary)));
    });

    test('primary and tertiary are different', () {
      expect(AppColors.primary, isNot(equals(AppColors.tertiary)));
    });
    test('error is a Color', () {
      expect(AppColors.error, isA<Color>());
    });
  });
}
