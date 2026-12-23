import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:gap/gap.dart';
import 'package:openfashion/core/constants/app_colors.dart';
import 'package:openfashion/features/Card/data/card_model.dart';
import 'package:openfashion/features/CheckOut/widgets/checkout_header.dart';
import 'package:openfashion/widgets/custom_appbar_widget.dart';
import 'package:openfashion/widgets/custom_button.dart';

class CardScreen extends StatefulWidget {
  const CardScreen({super.key, this.editData});

  final Map<String, dynamic>? editData;
  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  final _key = GlobalKey<FormState>();

  final List<CreditCardModel> _cards = CardData.initialCards();

  final List<Color> _cardColors = CardData.cardColors;

  int _currentIndex = 0;
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1.09);

    if (widget.editData != null) {
      final oldCard = widget.editData!['card'] as CreditCardModel?;
      final oldType = widget.editData!['cardType'] as CardType?;
      if (oldCard != null) {
        final idx = oldType != null ? CardData.cardTypes.indexOf(oldType) : -1;
        final targetIndex = idx != -1 ? idx : 0;
        _cards[targetIndex] = oldCard;
        _currentIndex = targetIndex;

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_pageController.hasClients) {
            _pageController.jumpToPage(_currentIndex);
          }
        });
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeCard = _cards[_currentIndex];
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: CustomAppbar(isBlack: false),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8.0,
              horizontal: 15.0,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Gap(25),
                  CheckoutHeader(title: 'payment method'),
                  Gap(10),

                  /// Visa
                  SizedBox(
                    height: 270,
                    width: double.infinity,
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _cards.length,
                      onPageChanged: (index) {
                        setState(() => _currentIndex = index);
                      },
                      itemBuilder: (context, index) {
                        final card = _cards[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: CreditCardWidget(
                            cardNumber: card.cardNumber,
                            expiryDate: card.expiryDate,
                            cardHolderName: card.cardHolderName,
                            cvvCode: card.cvvCode,
                            showBackView: card.isCvvFocused,
                            obscureCardCvv: false,
                            cardBgColor: _cardColors[index],
                            cardType: CardData.cardTypes[index],
                            height: 210,
                            width: double.infinity,
                            isHolderNameVisible: true,
                            onCreditCardWidgetChange: (value) {},
                          ),
                        );
                      },
                    ),
                  ),

                  const Gap(12),

                  /// bullets
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _cards.length,
                      (index) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: CustomPaint(
                          size: Size(
                            _currentIndex == index ? 10 : 8,
                            _currentIndex == index ? 10 : 8,
                          ),
                          painter: DiamondPainter(
                            color: _currentIndex == index
                                ? AppColors.primary
                                : Colors.grey.shade400,
                            filled: _currentIndex == index,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const Gap(10),

                  /// form
                  CreditCardForm(
                    key: ValueKey(_currentIndex),
                    formKey: _key,
                    obscureCvv: false,
                    obscureNumber: false,
                    cardHolderName: activeCard.cardHolderName,
                    cardNumber: activeCard.cardNumber,
                    expiryDate: activeCard.expiryDate,
                    cvvCode: activeCard.cvvCode,
                    cvvValidator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'CVV is required';
                      }
                      if (value.length != 3) {
                        return 'CVV must be exactly 3 digits';
                      }
                      return null;
                    },
                    onCreditCardModelChange: (data) {
                      setState(() {
                        _cards[_currentIndex] = data;
                      });
                    },
                  ),
                  Gap(85),

                  /// Button
                  CustomButton(
                    isSvg: false,
                    title: 'Add Card',
                    onTap: () {
                      if (_key.currentState!.validate()) {
                        Navigator.of(context).pop({
                          'card': activeCard,
                          'cardType': CardData.cardTypes[_currentIndex],
                        });
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DiamondPainter extends CustomPainter {
  final Color color;
  final bool filled;

  DiamondPainter({required this.color, required this.filled});

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..lineTo(size.width, size.height / 2)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(0, size.height / 2)
      ..close();

    if (filled) {
      canvas.drawPath(path, Paint()..color = color);
    } else {
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    }
  }

  @override
  bool shouldRepaint(covariant DiamondPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.filled != filled;
}
