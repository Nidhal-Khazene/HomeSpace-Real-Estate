import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_oval_container.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class NoListingOnYourWishlistYetViewBody extends StatelessWidget {
  const NoListingOnYourWishlistYetViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomOvalContainer(
              borderColor: AppColors.kTransparentColor,
              backgroundColor: AppColors.kLightPrimaryColor,
              width: 104,
              height: 104,
              widget: Icon(
                Iconsax.heart_search_copy,
                color: AppColors.kMediumPrimaryColor,
                size: 64.r,
              ),
            ),
            SizedBox(height: 32.h),
            SizedBox(
              width: 1.sw - (59 - kHorizontalPadding * 2).w,
              child: Text(
                'No listing on your wishlist yet',
                textAlign: TextAlign.center,
                style: AppTextStyles.medium24,
              ),
            ),
            SizedBox(height: 20.h),
            CustomButton(
              onTap: () {
                Navigator.pop(context);
              },
              borderColor: AppColors.kTransparentColor,
              backgroundColor: AppColors.kMediumPrimaryColor,
              width: 163,
              textContent: "Explore listing",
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
