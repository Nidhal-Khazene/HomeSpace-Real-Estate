import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/shared/constants.dart';

class ListingCardCarouselViewDotsIndicator extends StatefulWidget {
  const ListingCardCarouselViewDotsIndicator({
    super.key,
    required this.carouselController,
    required this.itemExtent,
    required this.listLength,
  });

  final CarouselController carouselController;
  final double itemExtent;
  final int listLength;

  @override
  State<ListingCardCarouselViewDotsIndicator> createState() =>
      _ListingCardCarouselViewDotsIndicatorState();
}

class _ListingCardCarouselViewDotsIndicatorState
    extends State<ListingCardCarouselViewDotsIndicator> {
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
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 8.w,
      children: List.generate(
        widget.listLength,
        (index) => AnimatedContainer(
          curve: Curves.easeIn,
          duration: const Duration(milliseconds: kMillisecondsDuration),
          child: Container(
            width: 4.r,
            height: 4.r,
            decoration: ShapeDecoration(
              color: currentIndex == index
                  ? AppColors.kTransparentColor
                  : AppColors.kWhiteColor,
              shape: OvalBorder(
                side: BorderSide(
                  width: 1.w,
                  strokeAlign: BorderSide.strokeAlignOutside,
                  color: AppColors.kWhiteColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
