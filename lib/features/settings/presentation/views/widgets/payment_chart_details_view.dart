import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/settings/presentation/views/widgets/payment_chart_item.dart';
import 'package:home_space/shared/models/payment_item_model.dart';

class PaymentChartDetailsView extends StatelessWidget {
  const PaymentChartDetailsView({super.key});

  static final List<PaymentItemModel> list = [
    PaymentItemModel(
      color: PieChartColorsData.systemPurple,
      title: "Principal & interest",
      price: 500,
    ),
    PaymentItemModel(
      color: PieChartColorsData.systemBlackRed,
      title: "Property tax",
      price: 280,
    ),
    PaymentItemModel(
      color: PieChartColorsData.systemGreen,
      title: "Homeowner’s Insurance",
      price: 66,
    ),
    PaymentItemModel(
      color: PieChartColorsData.systemYellow,
      title: "PMI",
      price: 55,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          spacing: 24.h,
          children: List.generate(
            list.length,
            (index) => PaymentChartItem(
              color: list[index].color,
              title: list[index].title,
              price: list[index].price,
            ),
          ),
        ),
        SizedBox(height: 33.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Total monthly payment", style: AppTextStyles.regular12),
            Text("\$896", style: AppTextStyles.bold16),
          ],
        ),
      ],
    );
  }
}
