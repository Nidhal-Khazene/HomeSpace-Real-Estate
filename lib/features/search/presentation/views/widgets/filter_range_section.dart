import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/widgets/custom_price_field.dart';

class FilterRangeSection extends StatelessWidget {
  const FilterRangeSection({
    super.key,
    required this.title,
    required this.minController,
    required this.maxController,
    required this.onMinChanged,
    required this.onMaxChanged,
  });

  final String title;
  final TextEditingController minController;
  final TextEditingController maxController;
  final ValueChanged<String> onMinChanged;
  final ValueChanged<String> onMaxChanged;

  @override
  Widget build(BuildContext context) {
    final digitsOnlyFormatter = <TextInputFormatter>[
      FilteringTextInputFormatter.digitsOnly,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.medium16.copyWith(
            color: AppColors.kFontPrimaryColor,
          ),
        ),
        SizedBox(height: 16.h),
        Row(
          children: [
            Expanded(
              child: CustomPriceField(
                textContent: 'Min',
                controller: minController,
                onChanged: onMinChanged,
                inputFormatters: digitsOnlyFormatter,
                textInputAction: TextInputAction.next,
                borderRadiusValue: 8,
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: CustomPriceField(
                textContent: 'Max',
                controller: maxController,
                onChanged: onMaxChanged,
                inputFormatters: digitsOnlyFormatter,
                textInputAction: TextInputAction.done,
                borderRadiusValue: 8,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
