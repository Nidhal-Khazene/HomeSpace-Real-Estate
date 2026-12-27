import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_map_listing_card.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/functions/get_dummy_listing_images.dart';

class SearchMapListingCarousel extends StatelessWidget {
  const SearchMapListingCarousel({
    super.key,
    required this.listings,
    required this.selectedIndex,
    required this.pageController,
    required this.onPageChanged,
  });

  final List<SaleListingsEntity> listings;
  final int selectedIndex;
  final PageController pageController;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    final listingImages = getDummyListingImages();

    return SizedBox(
      height: 116.h,
      child: PageView.builder(
        controller: pageController,
        padEnds: false,
        itemCount: listings.length,
        onPageChanged: onPageChanged,
        itemBuilder: (context, index) {
          final listing = listings[index];
          final image = listingImages[index % listingImages.length];

          return Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? kHorizontalPadding.w : 0,
              right: 12.w,
            ),
            child: SearchMapListingCard(
              image: image,
              saleListingsEntity: listing,
              isSelected: index == selectedIndex,
            ),
          );
        },
      ),
    );
  }
}
