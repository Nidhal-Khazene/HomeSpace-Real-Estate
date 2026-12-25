import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:iconly/iconly.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
    required this.textContent,
    required this.state,
  });

  final String textContent;
  final bool state;

  @override
  Widget build(BuildContext context) {
    return TextField(
      enabled: state,
      style: AppTextStyles.bodySmall,
      decoration: InputDecoration(
        prefixIcon: Icon(
          IconlyBroken.search,
          color: AppColors.kBlackColor,
          size: 20.r,
        ),
        filled: true,
        fillColor: AppColors.kNotReadyButtonColor,
        hintText: textContent,
        hintStyle: AppTextStyles.regular12.copyWith(
          color: AppColors.kFontSecondaryColor,
        ),
        enabledBorder: buildOutlineInputBorder(),
        focusedBorder: buildOutlineInputBorder(),
        border: buildOutlineInputBorder(),
        disabledBorder: buildOutlineInputBorder(),
      ),
    );
  }

  OutlineInputBorder buildOutlineInputBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(100.r),
      borderSide: const BorderSide(color: AppColors.kTransparentColor),
    );
  }
}
