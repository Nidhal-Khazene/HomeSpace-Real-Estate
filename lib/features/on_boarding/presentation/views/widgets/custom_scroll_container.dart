import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/shared/constants.dart';

class CustomScrollContainer extends StatelessWidget {
  const CustomScrollContainer({super.key, this.isActive = false});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: kMillisecondsDuration),
        curve: Curves.easeInOut,
        child: Container(
          width: double.infinity,
          height: 4.h,
          decoration: ShapeDecoration(
            color: !isActive
                ? AppColors.kLightPrimaryColor
                : AppColors.kMediumPrimaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.r),
            ),
          ),
        ),
      ),
    );
  }
}
