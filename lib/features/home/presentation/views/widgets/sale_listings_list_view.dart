import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/shared/functions/get_dummy_listing_images.dart';
import 'package:home_space/shared/functions/get_dummy_sale_listings.dart';
import 'listing_card.dart';

class SaleListingsListView extends StatefulWidget {
  const SaleListingsListView({super.key, this.saleListings});

  final List<SaleListingsEntity>? saleListings;

  @override
  State<SaleListingsListView> createState() => _SaleListingsListViewState();
}

class _SaleListingsListViewState extends State<SaleListingsListView> {
  late final List<String> _listingImages;

  @override
  void initState() {
    super.initState();
    _listingImages = getDummyListingImages();
  }

  @override
  Widget build(BuildContext context) {
    final listings = widget.saleListings ?? getDummySaleListings();

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: listings.length,
      itemBuilder: (context, index) {
        final listing = listings[index];
        final image = _listingImages[index % _listingImages.length];
        return Padding(
          padding: EdgeInsets.only(bottom: 8.h),
          child: ListingCard(image: image, saleListingsEntity: listing),
        );
      },
    );
  }
}
