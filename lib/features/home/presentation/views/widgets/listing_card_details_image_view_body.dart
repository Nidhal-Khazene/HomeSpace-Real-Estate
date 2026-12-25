import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_details_image_carousel_view.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_details_image_dots_indicator.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_details_image_header.dart';
import 'package:home_space/shared/constants.dart';

class ListingCardDetailsImageViewBody extends StatefulWidget {
  const ListingCardDetailsImageViewBody({super.key, required this.images});

  final List<String> images;

  @override
  State<ListingCardDetailsImageViewBody> createState() =>
      _ListingCardDetailsImageViewBodyState();
}

class _ListingCardDetailsImageViewBodyState
    extends State<ListingCardDetailsImageViewBody> {
  late final CarouselController _carouselController;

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
    return Padding(
      padding: kPrimaryScreenPadding,
      child: Column(
        children: [
          ListingCardDetailsImageHeader(
            carouselController: _carouselController,
            itemExtent: itemExtent,
            listLength: widget.images.length,
          ),
          const Spacer(),
          ListingCardDetailsImageCarouselView(
            carouselController: _carouselController,
            images: widget.images,
          ),
          const Spacer(),
          ListingCardDetailsImageDotsIndicator(
            carouselController: _carouselController,
            itemExtent: itemExtent,
            listLength: widget.images.length,
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }
}
