import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:openfashion/core/constants/app_colors.dart';

class CardData {
  static List<CreditCardModel> initialCards() => [
    CreditCardModel('', '', '', '', false),
    CreditCardModel('', '', '', '', false),
    CreditCardModel('', '', '', '', false),
  ];

  static const List<Color> cardColors = [
    AppColors.primary,
    Color(0xFF1A1F71),
    Color(0xFFC84B31),
  ];

  static const List<CardType> cardTypes = [
    CardType.mastercard,
    CardType.visa,
    CardType.otherBrand,
  ];
}
