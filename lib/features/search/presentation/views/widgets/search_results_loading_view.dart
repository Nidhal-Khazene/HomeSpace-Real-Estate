import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card.dart';
import 'package:home_space/features/search/presentation/views/widgets/search_results_header.dart';
import 'package:home_space/shared/functions/get_dummy_listing_images.dart';
import 'package:home_space/shared/functions/get_dummy_sale_listings.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SearchResultsLoadingView extends StatelessWidget {
  const SearchResultsLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    final dummyListings = getDummySaleListings();
    final listingImages = getDummyListingImages();

    return Skeletonizer(
      child: Column(
        children: [
          const SearchResultsHeader(totalCount: 1800),
          SizedBox(height: 16.h),
          Expanded(
            child: ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: dummyListings.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: ListingCard(
                    image: listingImages[index % listingImages.length],
                    saleListingsEntity: dummyListings[index],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
