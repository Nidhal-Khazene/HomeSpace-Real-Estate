import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';

abstract class AppTextStyles {
  static TextStyle get medium32 =>
      TextStyle(fontSize: 32.sp, fontWeight: FontWeight.w500);

  static TextStyle get regular32 =>
      TextStyle(fontSize: 32.sp, fontWeight: FontWeight.w400);

  static TextStyle get medium24 =>
      TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w500);

  static TextStyle get regular24 =>
      TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w400);

  static TextStyle get medium16 =>
      TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500);

  static TextStyle get regular16 =>
      TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w400);

  static TextStyle get medium12 =>
      TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500);

  static TextStyle get medium10 =>
      TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w500);

  static TextStyle get regular12 =>
      TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400);

  static TextStyle get medium14 =>
      TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500);

  static TextStyle get regular14 =>
      TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w400);

  static TextStyle get bold16 =>
      TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700);

  static TextStyle get bold14 =>
      TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w700);

  static TextStyle get transparent =>
      const TextStyle(color: AppColors.kTransparentColor);

  static TextStyle get bodyLarge =>
      regular16.copyWith(color: AppColors.kFontPrimaryColor);

  static TextStyle get bodyMedium =>
      regular14.copyWith(color: AppColors.kFontPrimaryColor);

  static TextStyle get bodySmall =>
      regular12.copyWith(color: AppColors.kFontPrimaryColor);
}
