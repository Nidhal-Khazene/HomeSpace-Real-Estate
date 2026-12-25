import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

class CustomPropertyTypeContainer extends StatelessWidget {
  const CustomPropertyTypeContainer({
    super.key,
    required this.textContent,
    required this.backgroundColor,
    required this.textContentColor,
    this.borderColor,
  });

  final String textContent;
  final Color textContentColor;
  final Color backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.r),
          side: BorderSide(color: borderColor ?? AppColors.kBorderColor),
        ),
        color: backgroundColor,
      ),
      child: Text(
        textContent,
        style: AppTextStyles.regular12.copyWith(color: textContentColor),
      ),
    );
  }
}
