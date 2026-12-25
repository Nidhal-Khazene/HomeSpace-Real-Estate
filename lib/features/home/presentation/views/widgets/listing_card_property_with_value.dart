import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

class ListingCardPropertyWithValue extends StatelessWidget {
  const ListingCardPropertyWithValue({
    super.key,
    required this.property,
    required this.value,
    this.sizeProperty,
  });

  final String property;
  final String value;
  final double? sizeProperty;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          property,
          height: sizeProperty?.r,
          width: sizeProperty?.r,
        ),
        SizedBox(width: 4.w),
        Text(value, style: AppTextStyles.regular12),
      ],
    );
  }
}
