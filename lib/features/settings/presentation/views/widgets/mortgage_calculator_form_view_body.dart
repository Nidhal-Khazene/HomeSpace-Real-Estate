import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/features/settings/presentation/manager/mortgage_calculator_cubit/mortgage_calculator_cubit.dart';
import 'package:home_space/features/settings/presentation/manager/mortgage_calculator_cubit/mortgage_calculator_state.dart';
import 'package:home_space/features/settings/presentation/views/monthly_payment_breakdown_view.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_text_field.dart';

class MortgageCalculatorFormViewBody extends StatelessWidget {
  const MortgageCalculatorFormViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MortgageCalculatorCubit>();

    return Padding(
      padding: kPrimaryScreenPadding,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const CustomAppBar(title: "Mortgage Calculator"),
            SizedBox(height: 16.h),
            CustomTextField(
              textInputType: TextInputType.number,
              textContent: "Home Price",
              onChanged: cubit.updateHomePrice,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              textInputType: TextInputType.number,
              textContent: "Down payment",
              onChanged: cubit.updateDownPayment,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              textInputType: TextInputType.number,
              textContent: "Loan term",
              onChanged: cubit.updateLoanTerm,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              textInputType: TextInputType.number,
              textContent: "Interest Rate",
              onChanged: cubit.updateInterestRate,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              textInputType: TextInputType.number,
              textContent: "Zip code",
              onChanged: cubit.updateZipCode,
            ),
            SizedBox(height: 222.h),
            BlocBuilder<MortgageCalculatorCubit, MortgageCalculatorState>(
              buildWhen: (previous, current) =>
                  previous.isReadyToContinue != current.isReadyToContinue,
              builder: (context, state) {
                final readyToContinue = state.isReadyToContinue;
                return CustomButton(
                  borderColor: readyToContinue
                      ? AppColors.kPrimaryColor
                      : AppColors.kTransparentColor,
                  textContent: "Continue",
                  backgroundColor: readyToContinue
                      ? AppColors.kPrimaryColor
                      : AppColors.kNotReadyButtonColor,
                  onTap: readyToContinue
                      ? () {
                          Navigator.pushNamed(
                            context,
                            MonthlyPaymentBreakdownView.routeName,
                          );
                        }
                      : null,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
