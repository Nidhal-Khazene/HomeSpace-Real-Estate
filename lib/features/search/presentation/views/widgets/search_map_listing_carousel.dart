import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_map_listing_card.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/functions/get_dummy_listing_images.dart';

class SearchMapListingCarousel extends StatefulWidget {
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
  State<SearchMapListingCarousel> createState() =>
      _SearchMapListingCarouselState();
}

class _SearchMapListingCarouselState extends State<SearchMapListingCarousel> {
  late final List<String> _listingImages;

  @override
  void initState() {
    super.initState();
    _listingImages = getDummyListingImages();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 116.h,
      child: PageView.builder(
        controller: widget.pageController,
        padEnds: false,
        itemCount: widget.listings.length,
        onPageChanged: widget.onPageChanged,
        itemBuilder: (context, index) {
          final listing = widget.listings[index];
          final image = _listingImages[index % _listingImages.length];

          return Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? kHorizontalPadding.w : 0,
              right: 12.w,
            ),
            child: SearchMapListingCard(
              image: image,
              saleListingsEntity: listing,
              isSelected: index == widget.selectedIndex,
            ),
          );
        },
      ),
    );
  }
}
