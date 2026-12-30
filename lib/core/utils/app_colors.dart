import 'package:flutter/cupertino.dart';

abstract class AppColors {
  static const Color kPrimaryColor = Color(0xff405AE4);
  static const Color kLightPrimaryColor = Color(0xFFE8ECFF);
  static const Color kMediumPrimaryColor = Color(0xFF4360F6);
  static const Color kNotReadyButtonColor = Color(0xFFF2F4FC);
  static const Color kFontPrimaryColor = Color(0xFF1F1F1F);
  static const Color kFontSecondaryColor = Color(0xFF8C8B8B);
  static const Color kBorderColor = Color(0xFFE9E8E8);
  static const Color kWhiteColor = Color(0xFFFFFFFF);
  static const Color kBlackColor = Color(0xFF000000);
  static const Color kTransparentColor = Color(0x00000000);
  static const Color kRedColor = Color(0xFFEE3455);
  static const Color kLightRedColor = Color(0xFFFDECEF);
  static const Color kShadowColor = Color(0x19000000);
  static const Color kWhiteOverlayColor = Color(0x33FFFFFF);
}

abstract class PieChartColorsData {
  static const Color systemPurple = Color(0xFF9747FF);
  static const Color systemBlackRed = AppColors.kMediumPrimaryColor;
  static const Color systemGreen = Color(0xFF66DD96);
  static const Color systemYellow = Color(0xFFD3DD66);
}
