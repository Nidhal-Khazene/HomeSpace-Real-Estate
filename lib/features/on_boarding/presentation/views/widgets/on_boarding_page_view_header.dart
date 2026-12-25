import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/widgets/custom_go_back_button.dart';

import 'custom_scroll_container.dart';

class OnBoardingPageViewHeader extends StatelessWidget {
  const OnBoardingPageViewHeader({
    super.key,
    required this.currentPage,
    required this.backPressed,
  });

  final int currentPage;
  final VoidCallback backPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            currentPage == 0
                ? const SizedBox()
                : CustomGoBackButton(onTap: backPressed),
            Text("${currentPage + 1}/5", style: AppTextStyles.regular12),
            currentPage == 0 ? const SizedBox() : SizedBox(width: 40.w),
          ],
        ),
        SizedBox(height: 24.h),
        Row(
          spacing: 5.w,
          children: List.generate(5, (index) {
            final bool isActive = index <= currentPage;
            return CustomScrollContainer(
              key: ValueKey(index),
              isActive: isActive,
            );
          }),
        ),
      ],
    );
  }
}
