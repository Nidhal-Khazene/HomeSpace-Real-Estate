import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:home_space/core/utils/assets.dart';

import '../../core/utils/app_colors.dart';

class CustomGoBackButton extends StatelessWidget {
  const CustomGoBackButton({
    super.key,
    required this.onTap,
    this.widget,
    this.borderColor,
  });

  final void Function() onTap;
  final Widget? widget;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: ShapeDecoration(
          shape: OvalBorder(
            side: BorderSide(color: borderColor ?? AppColors.kBorderColor),
          ),
        ),
        height: 40.r,
        width: 40.r,
        child: Center(
          child:
              widget ??
              SvgPicture.asset(
                Assets.assetsImagesIconsArrowBack,
                width: 20.r,
                height: 20.r,
                colorFilter: const ColorFilter.mode(
                  AppColors.kFontPrimaryColor,
                  BlendMode.srcIn,
                ),
              ),
        ),
      ),
    );
  }
}
