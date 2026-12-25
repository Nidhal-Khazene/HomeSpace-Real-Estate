import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_styles.dart';
import '../../../../../shared/widgets/custom_go_back_button.dart';

class ListingCardDetailsImageHeader extends StatefulWidget {
  const ListingCardDetailsImageHeader({
    super.key,
    required this.carouselController,
    required this.itemExtent,
    required this.listLength,
  });

  final CarouselController carouselController;
  final double itemExtent;
  final int listLength;

  @override
  State<ListingCardDetailsImageHeader> createState() =>
      _ListingCardDetailsImageHeaderState();
}

class _ListingCardDetailsImageHeaderState
    extends State<ListingCardDetailsImageHeader> {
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
      children: [
        CustomGoBackButton(
          widget: Icon(Icons.close, color: AppColors.kWhiteColor, size: 20.r),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        Expanded(
          child: Center(
            child: Text(
              "${currentIndex + 1}/${widget.listLength}",
              style: AppTextStyles.medium16.copyWith(
                color: AppColors.kWhiteColor,
              ),
            ),
          ),
        ),
        SizedBox(width: 40.r),
      ],
    );
  }
}
