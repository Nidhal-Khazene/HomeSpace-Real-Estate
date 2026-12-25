import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_properties_row.dart';
import 'package:home_space/shared/constants.dart';

class FavouritesListingCard extends StatelessWidget {
  const FavouritesListingCard({
    super.key,
    required this.title,
    required this.image,
    required this.price,
  });

  final String title, image;
  final int price;

  @override
  Widget build(BuildContext context) {
    final double width = 1.sw - (kHorizontalPadding * 2).w;
    return Container(
      width: width,
      constraints: BoxConstraints(minHeight: 0.12.sh),
      padding: EdgeInsets.all(8.r),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: AppColors.kWhiteColor,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1.w, color: AppColors.kBorderColor),
          borderRadius: BorderRadius.circular(8.r),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6.r),
            child: Image.asset(
              image,
              width: 96.r,
              height: 96.r,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "\$$price/Week",
                    style: AppTextStyles.medium12.copyWith(
                      color: AppColors.kMediumPrimaryColor,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    title,
                    style: AppTextStyles.regular12,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  SizedBox(height: 8.h),
                  const ListingCardPropertiesRow(sizeProperty: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
