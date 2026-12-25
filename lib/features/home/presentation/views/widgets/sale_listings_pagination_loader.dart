import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';

class SaleListingsPaginationLoader extends StatelessWidget {
  const SaleListingsPaginationLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Center(
        child: SizedBox(
          width: 24.r,
          height: 24.r,
          child: const CircularProgressIndicator(
            strokeWidth: 2.5,
            color: AppColors.kMediumPrimaryColor,
          ),
        ),
      ),
    );
  }
}
