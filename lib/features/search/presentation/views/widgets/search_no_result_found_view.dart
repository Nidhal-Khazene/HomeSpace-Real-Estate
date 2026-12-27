import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_oval_container.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class SearchNoResultFoundView extends StatelessWidget {
  const SearchNoResultFoundView({
    super.key,
    this.onExploreListingTap,
  });

  final VoidCallback? onExploreListingTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomOvalContainer(
              width: 104,
              height: 104,
              backgroundColor: AppColors.kLightPrimaryColor,
              borderColor: AppColors.kTransparentColor,
              widget: Icon(
                Iconsax.search_status_copy,
                color: AppColors.kMediumPrimaryColor,
                size: 56.r,
              ),
            ),
            SizedBox(height: 32.h),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 280.w),
              child: Text(
                'No result found for your search',
                textAlign: TextAlign.center,
                style: AppTextStyles.medium24.copyWith(
                  color: AppColors.kFontPrimaryColor,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            CustomButton(
              onTap: onExploreListingTap ?? () => Navigator.maybePop(context),
              borderColor: AppColors.kTransparentColor,
              backgroundColor: AppColors.kMediumPrimaryColor,
              width: 163,
              textContent: 'Explore Listing',
              textStyle: AppTextStyles.regular12.copyWith(
                color: AppColors.kWhiteColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
