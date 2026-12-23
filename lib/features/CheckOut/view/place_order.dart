import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:openfashion/core/constants/app_colors.dart';
import 'package:openfashion/features/Card/view/card.dart';
import 'package:openfashion/features/CheckOut/data/address_model.dart';
import 'package:openfashion/features/CheckOut/view/add_address.dart';
import 'package:openfashion/features/CheckOut/widgets/address_info.dart';
import 'package:openfashion/features/CheckOut/widgets/checkout_header.dart';
import 'package:openfashion/features/CheckOut/widgets/custom_dialog.dart';
import 'package:openfashion/features/CheckOut/widgets/shipping_method.dart';
import 'package:openfashion/widgets/custom_appbar_widget.dart';
import 'package:openfashion/widgets/custom_button.dart';
import 'package:openfashion/widgets/custom_cart.dart';
import 'package:openfashion/widgets/custom_text.dart';
import 'package:openfashion/widgets/svg_icon.dart';

class PlaceOrder extends StatefulWidget {
  const PlaceOrder({
    super.key,
    required this.name,
    required this.image,
    required this.price,
    required this.qty,
    required this.total,
    required this.description,
  });

  final String name;
  final String image;
  final double price;
  final int qty;
  final double total;
  final String description;

  @override
  State<PlaceOrder> createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {
  AddressModel? _savedAddress;
  Map<String, dynamic>? _savedCard;
  late int selectedQty;

  @override
  void initState() {
    selectedQty = widget.qty;
    super.initState();
  }

  /// address
  void _openAddress(BuildContext context) async {
    final addressData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddAddress()),
    );
    if (addressData != null) {
      setState(() {
        _savedAddress = addressData;
      });
    }
  }

  void _editAddress() async {
    final newAddress = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddAddress(editData: _savedAddress),
      ),
    );
    setState(() {
      _savedAddress = newAddress;
    });
  }

  /// card
  void _openCard() async {
    final cardData = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(builder: (context) => CardScreen(editData: _savedCard)),
    );
    if (cardData != null) {
      setState(() {
        _savedCard = cardData;
      });
    }
  }

  String _typeToName(CardType type) {
    switch (type) {
      case CardType.visa:
        return 'Visa';
      case CardType.mastercard:
        return 'Master Card';
      default:
        return 'Card';
    }
  }

  String _typeToSvg(CardType type) {
    switch (type) {
      case CardType.visa:
        return 'assets/svgs/visa.svg';
      case CardType.mastercard:
        return 'assets/svgs/Mastercard.svg';
      default:
        return 'assets/svgs/Mastercard.svg';
    }
  }

  @override
  Widget build(BuildContext context) {
    final card = _savedCard?['card'] as CreditCardModel?;
    final type = _savedCard?['cardType'] as CardType?;

    String last4 = '';
    if (card != null) {
      final digits = card.cardNumber.replaceAll(' ', '');
      last4 = digits.length >= 4 ? digits.substring(digits.length - 4) : digits;
    }
    return Scaffold(
      appBar: CustomAppbar(isBlack: false),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(25),
              CheckoutHeader(title: 'Checkout'),
              Gap(15),

              _savedCard != null && _savedAddress != null
                  ? SizedBox.shrink()
                  : CustomText(
                      text: 'Shipping Address'.toUpperCase(),
                      color: AppColors.secondary.withValues(alpha: 0.6),
                      size: 16,
                      weight: FontWeight.w400,
                    ),
              Gap(10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  children: [
                    _savedAddress != null
                        ? AddressInfo(
                            savedAddress: _savedAddress,
                            onTap: _editAddress,
                          )
                        : SizedBox.shrink(),
                    Gap(10),
                    _savedAddress == null
                        ? GestureDetector(
                            onTap: () => _openAddress(context),
                            child: customContainer(
                              'Add Shipping Address',
                              Icons.add,
                              false,
                            ),
                          )
                        : SizedBox.shrink(),
                  ],
                ),
              ),
              Gap(25),

              /// Shipping Method
              _savedCard != null && _savedAddress != null
                  ? SizedBox.shrink()
                  : ShippingMethod(),

              /// Payment Method
              _savedCard != null && _savedAddress != null
                  ? SizedBox.shrink()
                  : CustomText(
                      text: 'Payment Method'.toUpperCase(),
                      color: AppColors.secondary.withValues(alpha: 0.6),
                      size: 16,
                      weight: FontWeight.w400,
                    ),
              Gap(10),

              _savedCard != null
                  ? Column(
                      children: [
                        Divider(color: Colors.grey.shade300),
                        Gap(10),
                        GestureDetector(
                          onTap: _openCard,
                          child: Row(
                            children: [
                              SvgPicture.asset(_typeToSvg(type!), width: 50),
                              Gap(10),
                              CustomText(
                                text: '${_typeToName(type)} ending',
                                color: AppColors.primary,
                                size: 16,
                                weight: FontWeight.w400,
                              ),
                              Gap(10),
                              CustomText(
                                text: '... $last4',
                                color: AppColors.primary,
                                size: 16,
                                weight: FontWeight.w400,
                              ),
                              Spacer(),
                              SvgIcon(
                                'assets/svgs/arrow.svg',
                                AppColors.primary,
                                25,
                              ),
                            ],
                          ),
                        ),
                        Gap(10),
                        Divider(color: Colors.grey.shade300),
                      ],
                    )
                  : GestureDetector(
                      onTap: _openCard,
                      child: customContainer(
                        'Select Payment Method',
                        Icons.keyboard_arrow_down,
                        false,
                      ),
                    ),
              Gap(25),

              /// Cart
              _savedCard != null && _savedAddress != null
                  ? CustomCart(
                      name: widget.name,
                      image: widget.image,
                      price: widget.price,
                      description: widget.description,
                      qty: widget.qty,
                      onChange: (qty) {
                        setState(() {
                          selectedQty = qty;
                        });
                      },
                    )
                  : SizedBox.shrink(),

              Spacer(),

              /// Total
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    text: 'est. Total'.toUpperCase(),
                    color: AppColors.primary,
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                  CustomText(
                    text:
                        '\$${(widget.price * selectedQty).toStringAsFixed(2)}',
                    color: AppColors.tertiary,
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
              Gap(25),

              /// Place Order
              _savedCard != null && _savedAddress != null
                  ? CustomButton(
                      onTap: () {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) {
                            return Dialog(child: CustomDialog());
                          },
                        );
                      },
                      title: 'Checkout',
                      isSvg: true,
                    )
                  : CustomButton(
                      onTap: () {},
                      title: 'Place Order',
                      isSvg: true,
                    ),
              Gap(10),
            ],
          ),
        ),
      ),
    );
  }
}

Widget customContainer(String text, icon, isFree) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 13),
    decoration: BoxDecoration(
      color: AppColors.secondary.withValues(alpha: 0.05),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          text: text,
          color: AppColors.secondary,
          size: 16,
          weight: FontWeight.w600,
        ),
        Spacer(),
        isFree
            ? CustomText(
                text: 'Free',
                color: AppColors.secondary,
                size: 16,
                weight: FontWeight.w600,
              )
            : SizedBox.shrink(),
        Gap(10),
        Icon(icon, color: AppColors.secondary),
      ],
    ),
  );
}
