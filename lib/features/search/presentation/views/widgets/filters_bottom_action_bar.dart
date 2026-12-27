import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_button.dart';

class FiltersBottomActionBar extends StatelessWidget {
  const FiltersBottomActionBar({
    super.key,
    required this.onClearFilters,
    required this.onApply,
  });

  final VoidCallback onClearFilters;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: kHorizontalPadding.w,
        vertical: 16.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.kWhiteColor,
        border: Border(
          top: BorderSide(color: AppColors.kBorderColor, width: 1.w),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: CustomButton(
              onTap: onClearFilters,
              textContent: 'Clear Filters',
              backgroundColor: AppColors.kWhiteColor,
              borderColor: AppColors.kMediumPrimaryColor,
              textStyle: AppTextStyles.medium14.copyWith(
                color: AppColors.kMediumPrimaryColor,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: CustomButton(
              onTap: onApply,
              textContent: 'Apply',
              backgroundColor: AppColors.kMediumPrimaryColor,
              borderColor: AppColors.kMediumPrimaryColor,
              textStyle: AppTextStyles.medium14.copyWith(
                color: AppColors.kWhiteColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
