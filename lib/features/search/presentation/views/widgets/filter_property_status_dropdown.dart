import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/search/domain/entities/search_filters_entity.dart';

class FilterPropertyStatusDropdown extends StatelessWidget {
  const FilterPropertyStatusDropdown({
    super.key,
    required this.selectedStatus,
    required this.onChanged,
  });

  final String? selectedStatus;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.kWhiteColor,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.kBorderColor, width: 1.w),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedStatus,
          isExpanded: true,
          dropdownColor: AppColors.kWhiteColor,
          borderRadius: BorderRadius.circular(8.r),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColors.kFontPrimaryColor,
            size: 24.r,
          ),
          hint: Text(
            'Property Status',
            style: AppTextStyles.regular14.copyWith(
              color: AppColors.kFontPrimaryColor,
            ),
          ),
          style: AppTextStyles.regular14.copyWith(
            color: AppColors.kFontPrimaryColor,
          ),
          items: SearchFiltersEntity.propertyStatuses
              .map(
                (status) => DropdownMenuItem<String>(
                  value: status,
                  child: Text(
                    status,
                    style: AppTextStyles.regular14.copyWith(
                      color: AppColors.kFontPrimaryColor,
                    ),
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
