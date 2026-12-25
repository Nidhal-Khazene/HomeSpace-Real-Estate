import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_text_styles.dart';

class PaymentChartItem extends StatelessWidget {
  const PaymentChartItem({
    super.key,
    required this.color,
    required this.title,
    required this.price,
  });

  final Color color;
  final String title;
  final double price;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 12.r,
          height: 12.r,
          decoration: ShapeDecoration(color: color, shape: const OvalBorder()),
        ),
        SizedBox(width: 12.w),
        Text(title, style: AppTextStyles.regular12),
        const Expanded(child: SizedBox()),
        Text('\$$price', style: AppTextStyles.regular12),
      ],
    );
  }
}
