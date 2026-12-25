import 'package:flutter/material.dart';
import 'package:home_space/features/home/domain/entities/sale_listings_entity.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_details_custom_bottom_bar.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_details_view_body.dart';

class ListingCardDetailsView extends StatelessWidget {
  const ListingCardDetailsView({super.key, required this.saleListingsEntity});

  static const String routeName = "ListingCardDetailsView";
  final SaleListingsEntity saleListingsEntity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const ListingCardDetailsCustomBottomBar(),
      body: SafeArea(
        child: ListingCardDetailsViewBody(
          saleListingsEntity: saleListingsEntity,
        ),
      ),
    );
  }
}
