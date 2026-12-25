import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';

class InActiveCircle extends StatelessWidget {
  const InActiveCircle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20.r,
      height: 20.r,
      decoration: const ShapeDecoration(
        color: AppColors.kFontSecondaryColor,
        shape: OvalBorder(),
      ),
    );
  }
}
