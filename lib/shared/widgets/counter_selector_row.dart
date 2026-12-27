import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/shared/widgets/custom_circle_container.dart';

class CounterSelectorRow extends StatelessWidget {
  const CounterSelectorRow({
    super.key,
    required this.label,
    required this.count,
    required this.onDecrement,
    required this.onIncrement,
  });

  final String label;
  final int count;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.medium16.copyWith(
            color: AppColors.kFontPrimaryColor,
          ),
        ),
        Row(
          children: [
            Semantics(
              button: true,
              label: 'Decrease $label',
              child: GestureDetector(
                onTap: onDecrement,
                child: CustomCircleContainer(
                  widget: SvgPicture.asset(
                    Assets.assetsImagesIconsMinus,
                    width: 16.r,
                    height: 16.r,
                  ),
                  backgroundColor: AppColors.kMediumPrimaryColor,
                  borderColor: AppColors.kMediumPrimaryColor,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            CustomCircleContainer(
              textContent: '$count',
              textContentColor: AppColors.kFontPrimaryColor,
              backgroundColor: AppColors.kTransparentColor,
              borderColor: AppColors.kBorderColor,
            ),
            SizedBox(width: 12.w),
            Semantics(
              button: true,
              label: 'Increase $label',
              child: GestureDetector(
                onTap: onIncrement,
                child: CustomCircleContainer(
                  widget: SvgPicture.asset(
                    Assets.assetsImagesIconsAdd,
                    width: 16.r,
                    height: 16.r,
                  ),
                  backgroundColor: AppColors.kMediumPrimaryColor,
                  borderColor: AppColors.kMediumPrimaryColor,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
