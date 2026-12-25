import 'package:flutter/material.dart';
import 'package:home_space/core/utils/styles.dart';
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
          const SizedBox(height: 40),
          Text("Price", style: AppTextStyles.medium16),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(child: CustomPriceField(textContent: "Min")),
              SizedBox(width: 16),
              Expanded(child: CustomPriceField(textContent: "Max")),
            ],
          ),
        ],
      ),
    );
  }
}
