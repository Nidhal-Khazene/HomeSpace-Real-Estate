import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';

class ListingCardDetailsImageDotsIndicator extends StatefulWidget {
  const ListingCardDetailsImageDotsIndicator({
    super.key,
    required this.carouselController,
    required this.itemExtent,
    required this.listLength,
  });

  final CarouselController carouselController;
  final double itemExtent;
  final int listLength;

  @override
  State<ListingCardDetailsImageDotsIndicator> createState() =>
      _ListingCardDetailsImageDotsIndicatorState();
}

class _ListingCardDetailsImageDotsIndicatorState
    extends State<ListingCardDetailsImageDotsIndicator> {
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    widget.carouselController.addListener(_onScrollChanged);
  }

  void _onScrollChanged() {
    if (!mounted || !widget.carouselController.hasClients) return;
    final double position = widget.carouselController.offset;
    final int newIndex = (position / widget.itemExtent).round();
    if (newIndex != currentIndex) {
      setState(() {
        currentIndex = newIndex;
      });
    }
  }

  @override
  void dispose() {
    widget.carouselController.removeListener(_onScrollChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double totalWidth = 100.w;
    final double factorWidth = totalWidth / widget.listLength;
    final double dynamicWidth = ((currentIndex + 1) * factorWidth).clamp(
      0,
      totalWidth,
    );

    return Container(
      width: totalWidth,
      height: 4.h,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.r),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: Container(
              width: totalWidth,
              height: 4.h,
              decoration: ShapeDecoration(
                color: AppColors.kLightPrimaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100.r),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            child: Container(
              width: dynamicWidth,
              height: 4.h,
              decoration: ShapeDecoration(
                color: AppColors.kMediumPrimaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
