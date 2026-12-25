import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

class NormalMessage extends StatelessWidget {
  const NormalMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 32.h),
      child: Container(
        width: 240.w,
        decoration: ShapeDecoration(
          color: AppColors.kMediumPrimaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
        padding: EdgeInsets.all(8.r),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10.w,
          children: [
            SizedBox(
              width: 224.w,
              child: Text(
                "I will send you more listings for you to check out..how about that ?",
                style: AppTextStyles.regular12.copyWith(
                  color: AppColors.kWhiteColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
