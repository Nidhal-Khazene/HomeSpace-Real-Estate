import 'package:flutter/material.dart';
import 'package:home_space/features/favourites/presentation/views/widgets/no_listing_on_your_wishlist_yet_view_body.dart';

class NoListingOnYourWishlistYet extends StatelessWidget {
  const NoListingOnYourWishlistYet({super.key});

  static const routeName = "NoListingOnYourWishlistYet";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(child: NoListingOnYourWishlistYetViewBody()),
    );
  }
}
