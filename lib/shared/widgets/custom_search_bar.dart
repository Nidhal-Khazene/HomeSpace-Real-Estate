import 'package:flutter/material.dart';
import 'package:home_space/core/utils/colors.dart';
import 'package:home_space/core/utils/styles.dart';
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
      decoration: InputDecoration(
        prefixIcon: Icon(IconlyBroken.search, color: AppColors.kBlackColor),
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
      borderRadius: BorderRadius.circular(100),
      borderSide: BorderSide(color: AppColors.kTransparentColor),
    );
  }
}
