import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/on_boarding/presentation/views/on_boarding_page_view.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/core/services/shared_preferences_singleton.dart';
import 'package:home_space/shared/widgets/custom_button.dart';

class OnBoardingInitialPage extends StatelessWidget {
  const OnBoardingInitialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(top: 8.h, left: 8.w, right: 8.w, bottom: 16.h),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.r),
                image: const DecorationImage(
                  image: AssetImage(Assets.assetsImagesOnBoardingImage),
                  fit: BoxFit.fill,
                ),
              ),
              height: 0.5.sh,
            ),
            SizedBox(height: 59.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: kHorizontalPadding.w),
              child: Text(
                'Discover your dream home',
                textAlign: TextAlign.center,
                style: AppTextStyles.medium32,
              ),
            ),
            SizedBox(height: 18.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: kHorizontalPadding.w),
              child: Text(
                'Discover how to navigate our app \'s features and make the most of your real estate journey.',
                textAlign: TextAlign.center,
                style: AppTextStyles.regular14.copyWith(
                  color: AppColors.kFontSecondaryColor,
                ),
              ),
            ),
            SizedBox(height: 48.h),
            CustomButton(
              onTap: () {
                SharedPreferencesSingleton.setBool(
                  PrefsKeys.kIsOnBoardingViewSeen,
                  true,
                );
                Navigator.pushReplacementNamed(
                  context,
                  OnBoardingPageView.routeName,
                );
              },
              textContent: 'Get Started',
              backgroundColor: AppColors.kMediumPrimaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
