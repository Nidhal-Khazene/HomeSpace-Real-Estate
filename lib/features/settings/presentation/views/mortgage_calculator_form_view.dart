import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_space/features/settings/presentation/manager/mortgage_calculator_cubit/mortgage_calculator_cubit.dart';
import 'package:home_space/features/settings/presentation/views/widgets/mortgage_calculator_form_view_body.dart';

class MortgageCalculatorForm extends StatelessWidget {
  const MortgageCalculatorForm({super.key});

  static const routeName = "MortgageCalculatorForm";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (_) => MortgageCalculatorCubit(),
          child: const MortgageCalculatorFormViewBody(),
        ),
      ),
    );
  }
}
