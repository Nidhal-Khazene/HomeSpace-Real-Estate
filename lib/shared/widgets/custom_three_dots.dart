import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';

class CustomThreeDots extends StatelessWidget {
  const CustomThreeDots({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 2.w,
      children: List.generate(
        3,
        (_) => Container(
          width: 4.r,
          height: 4.r,
          decoration: const ShapeDecoration(
            color: AppColors.kFontPrimaryColor,
            shape: OvalBorder(),
          ),
        ),
      ),
    );
  }
}
