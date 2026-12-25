import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/home/presentation/views/listing_card_details_view.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_carousel_view_dots_indicator.dart';
import 'package:home_space/features/home/presentation/views/widgets/whited_heart_oval_container.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/functions/get_dummy_listing_card_details_images.dart';

import 'for_sale_container.dart';
import 'listing_card_carousel_view.dart';
import 'listing_card_properties_row.dart';

class ListingCard extends StatefulWidget {
  const ListingCard({
    super.key,
    required this.image,
    required this.saleListingsEntity,
  });

  final String image;
  final SaleListingsEntity saleListingsEntity;

  @override
  State<ListingCard> createState() => _ListingCardState();
}

class _ListingCardState extends State<ListingCard> {
  late CarouselController _carouselController;

  @override
  void initState() {
    super.initState();
    _carouselController = CarouselController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _carouselController.animateTo(
        150,
        duration: const Duration(milliseconds: 500),
        curve: Curves.ease,
      );
    });
  }

  @override
  void dispose() {
    _carouselController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double itemExtent = 1.sw - (kHorizontalPadding * 2).w;
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          ListingCardDetailsView.routeName,
          arguments: widget.saleListingsEntity,
        );
      },
      child: Container(
        width: double.infinity,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            side: BorderSide(width: 1.w, color: AppColors.kBorderColor),
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 220.h,
              child: Stack(
                children: [
                  ListingCardCarouselView(
                    carouselController: _carouselController,
                    image: widget.image,
                    saleListingsEntity: widget.saleListingsEntity,
                  ),
                  Positioned(
                    top: 12.h,
                    left: 12.w,
                    child: const ForSaleContainer(),
                  ),
                  Positioned(
                    top: 12.h,
                    right: 12.w,
                    child: const WhitedHeartOvalContainer(),
                  ),
                  Positioned(
                    bottom: 16.h,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: ListingCardCarouselViewDotsIndicator(
                        carouselController: _carouselController,
                        itemExtent: itemExtent,
                        listLength: getDummyListingCardDetailsImages().length,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '\$${widget.saleListingsEntity.price}',
                    style: AppTextStyles.medium12.copyWith(
                      color: AppColors.kMediumPrimaryColor,
                    ),
                  ),
                  SizedBox(height: 14.h),
                  Text(
                    widget.saleListingsEntity.formattedAddress,
                    style: AppTextStyles.regular12,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 12.h),
                  ListingCardPropertiesRow(
                    saleListingsEntity: widget.saleListingsEntity,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
