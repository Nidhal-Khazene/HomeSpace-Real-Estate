import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_space/features/auth/presentation/manager/finish_sign_up_cubit/finish_sign_up_cubit.dart';
import 'package:home_space/features/auth/presentation/views/widgets/finish_sign_up_view_body.dart';

class FinishSignUpView extends StatelessWidget {
  const FinishSignUpView({super.key});

  static const routeName = "finishSignUp";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (_) => FinishSignUpCubit(),
          child: const FinishSignUpViewBody(),
        ),
      ),
    );
  }
}
