import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_details_app_bar.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_details_carousel_view.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_details_personal_list_tile.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_properties_row.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/functions/get_dummy_listing_card_details_images.dart';

class ListingCardDetailsViewBody extends StatelessWidget {
  const ListingCardDetailsViewBody({
    super.key,
    required this.saleListingsEntity,
  });

  final SaleListingsEntity saleListingsEntity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ListingCardDetailsAppBar(),
            SizedBox(height: 32.h),
            ListingCardDetailsCarouselView(
              images: getDummyListingCardDetailsImages(),
            ),
            SizedBox(height: 24.h),
            Text(
              "\$${saleListingsEntity.price}",
              style: AppTextStyles.medium12.copyWith(
                color: AppColors.kMediumPrimaryColor,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              saleListingsEntity.formattedAddress,
              style: AppTextStyles.medium16,
            ),
            SizedBox(height: 16.h),
            ListingCardPropertiesRow(saleListingsEntity: saleListingsEntity),
            SizedBox(height: 24.h),
            ListingCardDetailsPersonalListTile(
              saleListingsEntity: saleListingsEntity,
            ),
            SizedBox(height: 24.h),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text:
                        'That\'s it! You\'re now ready to dive into the world of real estate with our app. Enjoy exploring properties, finding your dream home, and making informed decisions.',
                    style: AppTextStyles.regular12.copyWith(
                      color: AppColors.kFontSecondaryColor,
                    ),
                  ),
                  TextSpan(
                    text: 'Read More',
                    style: AppTextStyles.regular12.copyWith(
                      color: AppColors.kMediumPrimaryColor,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 62.h),
          ],
        ),
      ),
    );
  }
}
