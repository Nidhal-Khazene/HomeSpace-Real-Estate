import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

class CustomSocialMediaButton extends StatelessWidget {
  const CustomSocialMediaButton({
    super.key,
    required this.socialIcon,
    required this.textContent,
  });

  final String socialIcon;
  final String textContent;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 49.h,
      decoration: ShapeDecoration(
        color: AppColors.kWhiteColor,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1.w, color: AppColors.kBorderColor),
          borderRadius: BorderRadius.circular(100.r),
        ),
      ),
      child: Row(
        children: [
          SizedBox(width: 17.42.w),
          Image.asset(socialIcon, width: 24.r, height: 24.r),
          SizedBox(width: 54.08.w),
          Expanded(
            child: Text(
              textContent,
              style: AppTextStyles.medium16,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
