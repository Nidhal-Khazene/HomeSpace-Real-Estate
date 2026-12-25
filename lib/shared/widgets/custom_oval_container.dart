import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';

import '../../core/utils/app_text_styles.dart';

class CustomOvalContainer extends StatelessWidget {
  const CustomOvalContainer({
    super.key,
    this.backgroundColor,
    this.textContent,
    this.textContentColor,
    this.borderColor,
    this.onTap,
    this.widget,
    this.width,
    this.height,
  });

  final Color? backgroundColor;
  final String? textContent;
  final Color? textContentColor;
  final Color? borderColor;
  final void Function()? onTap;
  final Widget? widget;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: (width ?? 100).r,
        height: (height ?? 100).r,
        decoration: ShapeDecoration(
          color: backgroundColor ?? AppColors.kMediumPrimaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
            side: BorderSide(
              color: borderColor ?? AppColors.kMediumPrimaryColor,
            ),
          ),
        ),
        child: Center(
          child:
              widget ??
              Text(
                textContent ?? "",
                textAlign: TextAlign.center,
                style: AppTextStyles.medium16.copyWith(
                  color: textContentColor ?? AppColors.kWhiteColor,
                ),
              ),
        ),
      ),
    );
  }
}
