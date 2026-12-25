import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/constants.dart';

void showStatusSnackBar(
  BuildContext context, {
  required String assetPath,
  required String message,
  Duration? duration,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      elevation: 0,
      backgroundColor: AppColors.kWhiteColor,
      content: Row(
        children: [
          SvgPicture.asset(assetPath, width: 24.r, height: 24.r),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              message,
              style: AppTextStyles.regular12.copyWith(
                color: AppColors.kFontPrimaryColor,
              ),
            ),
          ),
        ],
      ),
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.symmetric(
        vertical: 7.h,
        horizontal: kHorizontalPadding.w,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      duration: duration ?? const Duration(seconds: kSnackBarDuration),
    ),
  );
}
