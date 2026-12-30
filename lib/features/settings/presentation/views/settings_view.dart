import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_space/core/services/service_locator.dart';
import 'package:home_space/features/settings/domain/use_cases/sign_out_use_case.dart';
import 'package:home_space/features/settings/presentation/manager/sign_out_cubit/sign_out_cubit.dart';
import 'package:home_space/features/settings/presentation/views/widgets/settings_view_body.dart';
import 'package:home_space/shared/constants.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  static const routeName = "SettingsView";

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignOutCubit(
        signOutUseCase: getIt.get<SignOutUseCase>(),
      ),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: kPrimaryScreenPadding,
            child: const SettingsViewBody(),
          ),
        ),
      ),
    );
  }
}
