import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_space/features/on_boarding/presentation/manager/on_boarding_cubit/on_boarding_cubit.dart';
import 'package:home_space/features/on_boarding/presentation/views/widgets/on_boarding_page_view_body.dart';

class OnBoardingPageView extends StatelessWidget {
  const OnBoardingPageView({super.key});

  static const String routeName = "OnBoardingPageView";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocProvider(
          create: (_) => OnBoardingCubit(),
          child: const OnBoardingPageViewBody(),
        ),
      ),
    );
  }
}
