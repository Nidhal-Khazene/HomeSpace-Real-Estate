import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/widgets/custom_price_field.dart';

class WhatIsYourPriceRange extends StatelessWidget {
  const WhatIsYourPriceRange({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("What's your price range ?", style: AppTextStyles.medium24),
          SizedBox(height: 40.h),
          Text("Price", style: AppTextStyles.medium16),
          SizedBox(height: 16.h),
          Row(
            children: [
              const Expanded(child: CustomPriceField(textContent: "Min")),
              SizedBox(width: 16.w),
              const Expanded(child: CustomPriceField(textContent: "Max")),
            ],
          ),
        ],
      ),
    );
  }
}
