import 'package:flutter/material.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_details_image_view_body.dart';

class ListingCardDetailsImageView extends StatelessWidget {
  const ListingCardDetailsImageView({super.key, required this.images});

  final List<String> images;

  static const routeName = "ListingCardDetailsImageView";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kFontPrimaryColor,
      body: SafeArea(child: ListingCardDetailsImageViewBody(images: images)),
    );
  }
}
