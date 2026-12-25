import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

import 'on_boarding_search_bottom_sheet.dart';

class WhereAreYouLookingView extends StatelessWidget {
  const WhereAreYouLookingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Where are you looking?", style: AppTextStyles.medium24),
        SizedBox(height: 12.h),
        Text(
          "You can enter cities, neighbourhoods, zip codes and more",
          style: AppTextStyles.regular12.copyWith(
            color: AppColors.kFontSecondaryColor,
          ),
        ),
        SizedBox(height: 46.h),
        const SearchBottomSheet(),
        SizedBox(height: 37.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              Assets.assetsImagesIconsLocationAddedIcon,
              width: 20.r,
              height: 20.r,
            ),
            SizedBox(width: 8.w),
            Text(
              "Use Current Location",
              style: AppTextStyles.regular12.copyWith(
                color: AppColors.kPrimaryColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
