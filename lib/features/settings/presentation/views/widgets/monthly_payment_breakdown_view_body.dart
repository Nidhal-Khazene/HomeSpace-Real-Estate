import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/settings/presentation/views/widgets/payment_chart_details_view.dart';
import 'package:home_space/features/settings/presentation/views/widgets/payment_chart_view.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';

class MonthlyPaymentBreakdownViewBody extends StatelessWidget {
  const MonthlyPaymentBreakdownViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const CustomAppBar(title: ""),
            SizedBox(height: 53.h),
            Text("Monthy Payment Breakdown", style: AppTextStyles.bold16),
            SizedBox(height: 40.h),
            const PaymentChartView(),
            SizedBox(height: 35.h),
            Text("Total monthly payment", style: AppTextStyles.regular12),
            SizedBox(height: 67.h),
            const PaymentChartDetailsView(),
          ],
        ),
      ),
    );
  }
}
