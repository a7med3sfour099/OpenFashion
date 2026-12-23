import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:openfashion/core/constants/app_colors.dart';
import 'package:openfashion/widgets/custom_text.dart';
import 'package:openfashion/widgets/svg_icon.dart';

class CustomCart extends StatefulWidget {
  const CustomCart({
    super.key,
    required this.name,
    required this.image,
    required this.price,
    required this.description,
    required this.onChange,
    required this.qty,
  });

  final String name;
  final String image;
  final double price;
  final String description;
  final Function(int) onChange;
  final int qty;

  @override
  State<CustomCart> createState() => _CustomCartState();
}

class _CustomCartState extends State<CustomCart> {
  late int number;
  @override
  void initState() {
    number = 1;
    number = widget.qty;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Gap(10),
        Image.asset(widget.image, fit: BoxFit.cover, width: 120),
        Gap(15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(10),
              CustomText(
                text: widget.name.toUpperCase(),
                color: AppColors.primary,
                letter: 2,
                size: 16,
                weight: FontWeight.w400,
              ),
              Gap(7),
              CustomText(
                text: widget.description,
                color: AppColors.secondary,
                size: 14,
                weight: FontWeight.w400,
              ),
              Gap(30),
              Row(
                children: [
                  qty(() {
                    setState(() {
                      if (number > 1) {
                        number--;
                        widget.onChange(number);
                      }
                    });
                  }, 'assets/svgs/min.svg'),
                  Gap(12),
                  CustomText(
                    text: '$number',
                    color: AppColors.primary,
                    size: 22,
                  ),
                  Gap(12),
                  qty(() {
                    setState(() {
                      number++;
                      widget.onChange(number);
                    });
                  }, 'assets/svgs/plus.svg'),
                ],
              ),
              Gap(20),
              CustomText(
                text: '\$${(widget.price.toStringAsFixed(2))}',
                color: AppColors.tertiary,
                size: 18,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Widget qty(Function() onTap, svg) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.secondary.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: SvgIcon(svg, AppColors.secondary, 17),
    ),
  );
}
