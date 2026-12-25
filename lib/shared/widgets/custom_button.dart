import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.backgroundColor,
    required this.textContent,
    this.textContentColor,
    this.borderColor,
    this.onTap,
    this.width,
    this.height,
    this.verticalPadding,
    this.textStyle,
  });

  final Color? backgroundColor;
  final String textContent;
  final Color? textContentColor;
  final Color? borderColor;
  final void Function()? onTap;
  final double? width, height;
  final double? verticalPadding;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: (verticalPadding ?? 16).h),
        height: height?.h,
        width: width?.w ?? double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor ?? AppColors.kPrimaryColor),
          borderRadius: BorderRadius.circular(100.r),
          color: backgroundColor ?? AppColors.kMediumPrimaryColor,
        ),
        child: Center(
          child: Text(
            textContent,
            textAlign: TextAlign.center,
            style:
                textStyle ??
                AppTextStyles.regular16.copyWith(
                  color: textContentColor ?? AppColors.kWhiteColor,
                ),
          ),
        ),
      ),
    );
  }
}
