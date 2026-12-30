import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/features/auth/presentation/views/login_view.dart';
import 'package:home_space/features/settings/presentation/manager/sign_out_cubit/sign_out_cubit.dart';
import 'package:home_space/features/settings/presentation/manager/sign_out_cubit/sign_out_state.dart';
import 'package:home_space/features/settings/presentation/views/widgets/settings_list_tile_item.dart';
import 'package:home_space/shared/functions/show_failure_snack_bar.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class SignOutListTile extends StatelessWidget {
  const SignOutListTile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignOutCubit, SignOutState>(
      listener: (context, state) {
        if (state is SignOutSuccess) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            LoginView.routeName,
            (route) => false,
          );
        } else if (state is SignOutFailure) {
          showFailureSnackBar(context, message: state.errMessage);
        }
      },
      builder: (context, state) {
        final isLoading = state is SignOutLoading;
        return SettingsListTileItem(
          title: 'Sign Out',
          icon: Iconsax.logout_copy,
          iconBackgroundColor: AppColors.kLightRedColor,
          iconColor: AppColors.kRedColor,
          titleColor: AppColors.kRedColor,
          trailingColor: AppColors.kRedColor,
          trailing: isLoading
              ? SizedBox(
                  width: 16.r,
                  height: 16.r,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.kRedColor,
                  ),
                )
              : null,
          onTap: isLoading
              ? null
              : () => context.read<SignOutCubit>().signOut(),
        );
      },
    );
  }
}
