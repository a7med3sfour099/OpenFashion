import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:openfashion/core/constants/app_colors.dart';
import 'package:openfashion/widgets/custom_button.dart';
import 'package:openfashion/widgets/custom_text.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: Icon(CupertinoIcons.clear),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
            Gap(20),
            CustomText(
              text: 'Payment Success'.toUpperCase(),
              color: AppColors.primary,
              size: 19,
            ),
            Gap(25),
            SvgPicture.asset('assets/pop/done.svg', width: 80),
            Gap(25),
            CustomText(
              text: 'Your payment was success'.toUpperCase(),
              color: AppColors.primary,
              size: 15,
            ),
            Gap(15),
            CustomText(
              text: 'Payment ID: 1234567890'.toUpperCase(),
              color: AppColors.primary,
              size: 14,
            ),
            Gap(20),
            Image.asset(
              'assets/svgs/line.png',
              color: AppColors.primary,
              width: 185,
            ),
            Gap(20),
            CustomText(
              text: 'Rate your purchase'.toUpperCase(),
              color: AppColors.primary,
              size: 19,
            ),
            Gap(25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/pop/emogi1.svg', width: 40),
                Gap(10),
                SvgPicture.asset('assets/pop/emogi2.svg', width: 40),
                Gap(10),
                SvgPicture.asset('assets/pop/emogi3.svg', width: 40),
              ],
            ),
            Spacer(),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    isSvg: false,
                    title: 'Submit',
                    onTap: () {
                      final messenger = ScaffoldMessenger.of(context);

                      Navigator.popUntil(context, (route) => route.isFirst);

                      messenger
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: Row(
                              children: const [
                                Icon(
                                  Icons.check_circle_outline,
                                  color: Colors.white,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'Payment completed successfully',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            backgroundColor: const Color(0xFF2E7D32),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            margin: const EdgeInsets.all(16),
                            duration: const Duration(seconds: 3),
                          ),
                        );
                    },
                  ),
                ),
                Gap(15),
                Expanded(
                  child: CustomButton(
                    isSvg: false,
                    title: 'Cancel',
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
