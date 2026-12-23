import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:openfashion/core/constants/app_colors.dart';
import 'package:openfashion/widgets/custom_text.dart';
import 'package:openfashion/widgets/svg_icon.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.isSvg,
    required this.title,
    required this.onTap,
  });

  final bool isSvg;
  final String title;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    bool isSvgs = isSvg;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            isSvgs
                ? SvgIcon('assets/svgs/shopping bag.svg', Colors.white, 25)
                : SizedBox.shrink(),
            Gap(15),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: CustomText(
                text: title.toUpperCase(),
                color: Colors.white,
                size: 22,
                weight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
