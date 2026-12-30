import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/services/shared_preferences_singleton.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/auth/presentation/manager/finish_sign_up_cubit/finish_sign_up_cubit.dart';
import 'package:home_space/features/auth/presentation/manager/finish_sign_up_cubit/finish_sign_up_state.dart';
import 'package:home_space/features/auth/presentation/views/login_or_sign_up_password_view.dart';
import 'package:home_space/features/auth/presentation/views/turn_on_notification_view.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_go_back_button.dart';
import 'package:home_space/shared/widgets/custom_text_field.dart';

class FinishSignUpViewBody extends StatelessWidget {
  const FinishSignUpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FinishSignUpCubit>();

    return Padding(
      padding: kPrimaryScreenPadding,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomGoBackButton(
              onTap: () {
                Navigator.popAndPushNamed(
                  context,
                  LoginOrSignUpPassword.routeName,
                );
              },
            ),
            SizedBox(height: 35.h),
            Text("Finish Signup", style: AppTextStyles.medium32),
            SizedBox(height: 32.h),
            CustomTextField(
              textContent: "Firstname",
              onChanged: cubit.updateFirstName,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              textContent: "Lastname",
              onChanged: cubit.updateLastName,
            ),
            SizedBox(height: 12.h),
            const CustomTextField(
              textContent: "Katrinabennet21@gmail.com",
              textContentColor: AppColors.kFontPrimaryColor,
            ),
            SizedBox(height: 12.h),
            CustomTextField(
              textContent: "Password",
              onChanged: cubit.updatePassword,
            ),
            SizedBox(height: 12.h),
            Text("Must be 8 characters", style: AppTextStyles.regular12),
            SizedBox(height: 32.h),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "By selecting agree and Continue, you accept our ",
                    style: AppTextStyles.regular14,
                  ),
                  TextSpan(
                    text: "terms and condition",
                    style: AppTextStyles.regular14.copyWith(
                      color: AppColors.kMediumPrimaryColor,
                    ),
                  ),
                  TextSpan(text: ".", style: AppTextStyles.regular14),
                ],
              ),
            ),
            SizedBox(height: 32.h),
            BlocBuilder<FinishSignUpCubit, FinishSignUpState>(
              buildWhen: (previous, current) =>
                  previous.isReadyToContinue != current.isReadyToContinue,
              builder: (context, state) {
                final readyToContinue = state.isReadyToContinue;
                return CustomButton(
                  borderColor: readyToContinue
                      ? AppColors.kPrimaryColor
                      : AppColors.kTransparentColor,
                  textContent: "Agree and Continue",
                  backgroundColor: readyToContinue
                      ? AppColors.kPrimaryColor
                      : AppColors.kNotReadyButtonColor,
                  onTap: readyToContinue
                      ? () {
                          SharedPreferencesSingleton.setBool(
                            PrefsKeys.kIsUserSignedIn,
                            true,
                          );
                          Navigator.pushNamed(
                            context,
                            TurnOnNotification.routeName,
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
