import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/home/presentation/views/listing_card_details_image_view.dart';
import 'package:home_space/features/home/presentation/views/widgets/listing_card_carousel_view_dots_indicator.dart';
import 'package:home_space/shared/constants.dart';

class ListingCardDetailsCarouselView extends StatefulWidget {
  const ListingCardDetailsCarouselView({super.key, required this.images});

  final List<String> images;

  @override
  State<ListingCardDetailsCarouselView> createState() =>
      _ListingCardDetailsCarouselViewState();
}

class _ListingCardDetailsCarouselViewState
    extends State<ListingCardDetailsCarouselView> {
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
    return AspectRatio(
      aspectRatio: 0.38.sh / 1.sw,
      child: SizedBox(
        width: itemExtent,
        child: Stack(
          children: [
            CarouselView(
              onTap: (_) {
                Navigator.pushNamed(
                  context,
                  ListingCardDetailsImageView.routeName,
                  arguments: widget.images,
                );
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24.r),
              ),
              itemSnapping: true,
              controller: _carouselController,
              itemExtent: 1.sw,
              children: List.generate(
                widget.images.length,
                (index) => Image(
                  image: AssetImage(widget.images[index]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 24.h,
              child: Center(
                child: ListingCardCarouselViewDotsIndicator(
                  itemExtent: itemExtent,
                  carouselController: _carouselController,
                  listLength: widget.images.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
