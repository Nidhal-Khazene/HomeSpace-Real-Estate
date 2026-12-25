import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

class WantLatestListingSentDirectlyToYou extends StatelessWidget {
  const WantLatestListingSentDirectlyToYou({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Want latest listing sent directly to you",
          style: AppTextStyles.medium24,
        ),
        SizedBox(height: 12.h),
        Text(
          "We will send you home that match what you are looking for ?",
          style: AppTextStyles.regular12.copyWith(
            color: AppColors.kFontSecondaryColor,
          ),
        ),
      ],
    );
  }
}
