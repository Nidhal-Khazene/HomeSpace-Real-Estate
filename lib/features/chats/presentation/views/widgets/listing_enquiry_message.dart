import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

class ListingEnquiryMessage extends StatelessWidget {
  const ListingEnquiryMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240.w,
      padding: EdgeInsets.all(8.r),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: AppColors.kNotReadyButtonColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      ),
      child: Column(
        children: [
          SizedBox(
            width: 224.w,
            child: Text(
              'listing enquiry',
              style: AppTextStyles.medium12.copyWith(
                color: AppColors.kMediumPrimaryColor,
              ),
            ),
          ),
          SizedBox(height: 10.h),
          Container(
            padding: EdgeInsets.symmetric(vertical: 8.h),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.kBorderColor)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  child: Image.asset(Assets.assetsImagesImage2ListTile),
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 174.w,
                      child: Text(
                        '4519 Washington Ave. Manchester, Kentucky 39494',
                        style: AppTextStyles.regular12.copyWith(
                          color: AppColors.kFontPrimaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
          SizedBox(
            width: 224.w,
            child: Text(
              'Hi, Robert am interested in getting more info for this listing, i think it works fine for me, I also need more listing suggestions Thank you.',
              style: AppTextStyles.regular12.copyWith(
                color: AppColors.kFontPrimaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
