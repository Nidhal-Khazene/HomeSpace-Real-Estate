import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class SearchResultsHeader extends StatelessWidget {
  const SearchResultsHeader({
    super.key,
    required this.totalCount,
    this.onFiltersTap,
  });

  final int totalCount;
  final VoidCallback? onFiltersTap;

  @override
  Widget build(BuildContext context) {
    final homesLabel = totalCount == 1 ? 'home' : 'homes';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            '$totalCount $homesLabel found',
            style: AppTextStyles.medium14.copyWith(
              color: AppColors.kFontPrimaryColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        SizedBox(width: 12.w),
        InkWell(
          onTap: onFiltersTap,
          borderRadius: BorderRadius.circular(8.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Filters',
                  style: AppTextStyles.regular14.copyWith(
                    color: AppColors.kFontPrimaryColor,
                  ),
                ),
                SizedBox(width: 6.w),
                Icon(
                  Iconsax.filter_add_copy,
                  color: AppColors.kMediumPrimaryColor,
                  size: 20.r,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
