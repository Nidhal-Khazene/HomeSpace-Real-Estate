import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_styles.dart';

class ForSaleContainer extends StatelessWidget {
  const ForSaleContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: ShapeDecoration(
        color: AppColors.kWhiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.r),
        ),
      ),
      padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
      child: Text(
        "For Sale",
        style: AppTextStyles.medium10.copyWith(color: AppColors.kPrimaryColor),
      ),
    );
  }
}
