import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/functions/get_category_titles.dart';
import 'package:home_space/shared/widgets/custom_property_type_container.dart';

class FilterPropertyTypeSection extends StatelessWidget {
  const FilterPropertyTypeSection({
    super.key,
    required this.selectedPropertyType,
    required this.onPropertyTypeSelected,
  });

  final String selectedPropertyType;
  final ValueChanged<String> onPropertyTypeSelected;

  @override
  Widget build(BuildContext context) {
    final propertyTypes = getCategoryTitles();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Property type',
          style: AppTextStyles.medium16.copyWith(
            color: AppColors.kFontPrimaryColor,
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          width: double.infinity,
          child: Wrap(
            alignment: WrapAlignment.start,
            runAlignment: WrapAlignment.start,
            spacing: 12.w,
            runSpacing: 12.h,
            children: propertyTypes.map((propertyType) {
              final isSelected = selectedPropertyType == propertyType;

              return GestureDetector(
                onTap: () => onPropertyTypeSelected(propertyType),
                child: CustomPropertyTypeContainer(
                  textContent: propertyType,
                  textContentColor: isSelected
                      ? AppColors.kWhiteColor
                      : AppColors.kFontSecondaryColor,
                  backgroundColor: isSelected
                      ? AppColors.kMediumPrimaryColor
                      : AppColors.kTransparentColor,
                  borderColor: isSelected
                      ? AppColors.kMediumPrimaryColor
                      : AppColors.kBorderColor,
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
