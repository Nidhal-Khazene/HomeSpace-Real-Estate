import 'package:flutter/material.dart';
import 'package:home_space/features/settings/presentation/views/widgets/monthly_payment_breakdown_view_body.dart';

class MonthlyPaymentBreakdownView extends StatelessWidget {
  const MonthlyPaymentBreakdownView({super.key});

  static const routeName = "MonthlyPaymentBreakdownView";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(child: MonthlyPaymentBreakdownViewBody()),
    );
  }
}
