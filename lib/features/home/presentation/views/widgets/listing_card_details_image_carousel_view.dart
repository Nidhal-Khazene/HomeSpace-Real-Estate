import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/shared/constants.dart';

class ListingCardDetailsImageCarouselView extends StatelessWidget {
  const ListingCardDetailsImageCarouselView({
    super.key,
    required this.images,
    required this.carouselController,
  });

  final List<String> images;
  final CarouselController carouselController;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 0.38.sh / 1.sw,
      child: SizedBox(
        width: 1.sw - (kHorizontalPadding * 2).w,
        child: Stack(
          children: [
            CarouselView(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24.r),
              ),
              itemSnapping: true,
              controller: carouselController,
              itemExtent: 1.sw,
              children: List.generate(
                images.length,
                (index) =>
                    Image(image: AssetImage(images[index]), fit: BoxFit.cover),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
