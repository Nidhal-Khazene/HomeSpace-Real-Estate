import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/services/shared_preferences_singleton.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_bottom_navigation_bar.dart';
import 'package:home_space/shared/widgets/custom_button.dart';

class TurnOnNotificationViewBody extends StatelessWidget {
  const TurnOnNotificationViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: kHorizontalPadding.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 150.h),
            SizedBox(
              width: 278.w,
              child: Text(
                "Turn on notifications ? ",
                style: AppTextStyles.medium32,
              ),
            ),
            SizedBox(height: 15.h),
            Text(
              "Don’t miss important update and account activity",
              style: AppTextStyles.regular12.copyWith(
                color: AppColors.kFontSecondaryColor,
              ),
            ),
            SizedBox(height: 112.h),
            CustomButton(
              onTap: () => _completeNotificationStep(
                context,
                enableNotifications: true,
              ),
              textContent: "Yes Notify",
            ),
            SizedBox(height: 16.h),
            CustomButton(
              onTap: () => _completeNotificationStep(
                context,
                enableNotifications: false,
              ),
              borderColor: AppColors.kPrimaryColor,
              textContentColor: AppColors.kPrimaryColor,
              textContent: "Skip",
              backgroundColor: AppColors.kTransparentColor,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _completeNotificationStep(
    BuildContext context, {
    required bool enableNotifications,
  }) async {
    await SharedPreferencesSingleton.setBool(PrefsKeys.kIsUserSignedIn, true);
    await SharedPreferencesSingleton.setBool(
      PrefsKeys.kIsNotificationChoiceMade,
      true,
    );
    await SharedPreferencesSingleton.setBool(
      PrefsKeys.kIsNotificationsEnabled,
      enableNotifications,
    );
    if (!context.mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      CustomBottomNavigationBar.routeName,
      (route) => false,
    );
  }
}
