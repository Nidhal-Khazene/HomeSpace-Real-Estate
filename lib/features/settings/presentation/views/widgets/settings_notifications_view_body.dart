import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/models/list_tile_model.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/toggle_container_switch.dart';

class SettingsNotificationsViewBody extends StatelessWidget {
  const SettingsNotificationsViewBody({super.key});

  static final List<ListTileModel> saleList = [
    ListTileModel(
      title: "Get Recommendation on Sale Suggested Searches ",
      subtitle:
          "Receive Information about new listing based on your search history.",
    ),
    ListTileModel(
      title: "For Saved Sale listing Updates",
      subtitle:
          "We will notify you when your saved listing has a status Change",
    ),
  ];
  static final List<ListTileModel> rentList = [
    ListTileModel(
      title: "Get Recommendation on Rent Suggested Searches ",
      subtitle:
          "Receive Information about new listing based on your search history.",
    ),
    ListTileModel(
      title: "For Saved Rent listing Updates",
      subtitle:
          "We will notify you when your saved listing has a status Change",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppBar(
              title: "Notifications",
              textStyle: AppTextStyles.bold16,
            ),
            SizedBox(height: 24.h),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    textContent: "Push",
                    textStyle: AppTextStyles.regular12.copyWith(
                      color: AppColors.kWhiteColor,
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: CustomButton(
                    textContent: "Email",
                    textStyle: AppTextStyles.regular12.copyWith(
                      color: AppColors.kMediumPrimaryColor,
                    ),
                    backgroundColor: AppColors.kTransparentColor,
                    borderColor: AppColors.kMediumPrimaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 32.h),
            Text(
              'Sale Alert',
              style: AppTextStyles.medium16.copyWith(
                color: AppColors.kFontSecondaryColor,
              ),
            ),
            SizedBox(height: 16.h),
            Column(
              spacing: 16.h,
              children: List.generate(
                saleList.length,
                (index) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    saleList[index].title!,
                    style: AppTextStyles.medium12,
                  ),
                  subtitle: Text(
                    saleList[index].subtitle!,
                    style: AppTextStyles.regular12.copyWith(
                      color: AppColors.kFontSecondaryColor,
                    ),
                  ),
                  trailing: const ToggleContainerSwitch(),
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              'Rent Alert',
              style: AppTextStyles.medium16.copyWith(
                color: AppColors.kFontSecondaryColor,
              ),
            ),
            SizedBox(height: 16.h),
            Column(
              spacing: 16.h,
              children: List.generate(
                rentList.length,
                (index) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    rentList[index].title!,
                    style: AppTextStyles.medium12,
                  ),
                  subtitle: Text(
                    rentList[index].subtitle!,
                    style: AppTextStyles.regular12.copyWith(
                      color: AppColors.kFontSecondaryColor,
                    ),
                  ),
                  trailing: const ToggleContainerSwitch(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
