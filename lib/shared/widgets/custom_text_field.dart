import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.textContent,
    this.textContentColor,
    this.onChanged,
    this.maxLines,
    this.textInputType,
    this.borderRadiusValue,
    this.hintStyle,
    this.contentPadding,
  });

  final String textContent;
  final Color? textContentColor;
  final void Function(String?)? onChanged;
  final int? maxLines;
  final TextInputType? textInputType;
  final double? borderRadiusValue;
  final TextStyle? hintStyle;
  final EdgeInsetsGeometry? contentPadding;

  @override
  Widget build(BuildContext context) {
    return TextField(
      maxLines: maxLines,
      onChanged: onChanged,
      style: AppTextStyles.bodyLarge,
      keyboardType: textInputType ?? TextInputType.emailAddress,
      decoration: InputDecoration(
        contentPadding: contentPadding,
        hintText: textContent,
        hintStyle:
            hintStyle ??
            AppTextStyles.regular16.copyWith(
              color: textContentColor ?? AppColors.kFontSecondaryColor,
            ),
        enabledBorder: buildOutlineInputBorder(),
        focusedBorder: buildOutlineInputBorder(),
        disabledBorder: buildOutlineInputBorder(),
      ),
    );
  }

  OutlineInputBorder buildOutlineInputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular((borderRadiusValue ?? 4).r),
      borderSide: BorderSide(width: 1.w, color: AppColors.kBorderColor),
    );
  }
}
