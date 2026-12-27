import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

class CustomPriceField extends StatelessWidget {
  const CustomPriceField({
    super.key,
    required this.textContent,
    this.controller,
    this.onChanged,
    this.inputFormatters,
    this.textInputAction,
    this.borderRadiusValue,
  });

  final String textContent;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final double? borderRadiusValue;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      inputFormatters: inputFormatters,
      textInputAction: textInputAction,
      style: AppTextStyles.bodyLarge,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: textContent,
        hintStyle: AppTextStyles.regular16.copyWith(
          color: AppColors.kFontSecondaryColor,
        ),
        enabledBorder: buildOutlineInputBorder(),
        disabledBorder: buildOutlineInputBorder(),
        border: buildOutlineInputBorder(),
        focusedBorder: buildOutlineInputBorder(),
      ),
    );
  }

  OutlineInputBorder buildOutlineInputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular((borderRadiusValue ?? 4).r),
      borderSide: BorderSide(color: AppColors.kBorderColor, width: 1.w),
    );
  }
}
