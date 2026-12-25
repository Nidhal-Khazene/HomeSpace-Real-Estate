import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';

class BottomSheetLineHeader extends StatelessWidget {
  const BottomSheetLineHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24.w,
      height: 4.h,
      decoration: ShapeDecoration(
        color: AppColors.kLightPrimaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(35.r),
        ),
      ),
    );
  }
}
