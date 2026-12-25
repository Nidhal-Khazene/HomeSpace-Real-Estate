import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/models/list_tile_model.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';

class HomeNotificationViewBody extends StatelessWidget {
  const HomeNotificationViewBody({super.key});

  static final List<ListTileModel> listTileList = [
    ListTileModel(
      leading: Assets.assetsImagesImage1ListTile,
      title: "New home for Sale",
      subtitle:
          "Discover your dream home! A stunning new property that matches your preferences just hit the market.",
    ),
    ListTileModel(
      leading: Assets.assetsImagesImage2ListTile,
      title: "Price Reduced",
      subtitle:
          "Attention homebuyers! We're excited to offer an exclusive discount sale on select properties.",
    ),
    ListTileModel(
      leading: Assets.assetsImagesDefaultImageListTile,
      title: "New Message",
      subtitle: "You've got a new message waiting for you!",
    ),
    ListTileModel(
      leading: Assets.assetsImagesDefaultImageListTile,
      title: "Your enquiry was sent",
      subtitle: "You've got a new message waiting for you!",
    ),
    ListTileModel(
      leading: Assets.assetsImagesDefaultImageListTile,
      title: "Your tour schedule has been confirmed",
      subtitle: "You've got a new message waiting for you!",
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
              widthFromBackButton: 82,
            ),
            SizedBox(height: 32.h),
            Column(
              spacing: 12.h,
              children: List.generate(
                listTileList.length,
                (index) => ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                    side: const BorderSide(color: AppColors.kBorderColor),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 16.h,
                    horizontal: 12.w,
                  ),
                  leading: Image.asset(listTileList[index].leading!),
                  title: Text(
                    listTileList[index].title!,
                    style: AppTextStyles.regular12,
                  ),
                  subtitle: Text(
                    listTileList[index].subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.regular12.copyWith(
                      color: AppColors.kFontSecondaryColor,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
