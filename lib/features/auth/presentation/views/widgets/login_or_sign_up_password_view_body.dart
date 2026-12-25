import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/auth/presentation/views/finish_sign_up_view.dart';
import 'package:home_space/features/auth/presentation/views/login_view.dart';
import 'package:home_space/features/auth/presentation/views/reset_password_view.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_go_back_button.dart';
import 'package:home_space/shared/widgets/custom_text_field.dart';

class LoginOrSignUpPasswordViewBody extends StatelessWidget {
  const LoginOrSignUpPasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomGoBackButton(
            onTap: () {
              Navigator.popAndPushNamed(context, LoginView.routeName);
            },
          ),
          SizedBox(height: 14.h),
          Text("Password", style: AppTextStyles.medium32),
          SizedBox(height: 32.h),
          const CustomTextField(textContent: "Password"),
          SizedBox(height: 12.h),
          CustomButton(
            onTap: () {
              Navigator.pushNamed(context, FinishSignUpView.routeName);
            },
            textContent: "Continue",
          ),
          SizedBox(height: 12.h),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, ResetPasswordView.routeName);
            },
            child: Text(
              "Forgot Password ? Reset",
              style: AppTextStyles.regular16,
            ),
          ),
        ],
      ),
    );
  }
}
