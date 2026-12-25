import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/auth/presentation/views/login_or_sign_up_password_view.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_text_field.dart';

import 'custom_social_media_button.dart';

class LoginOrSignUpView extends StatelessWidget {
  const LoginOrSignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 70.h),
          Text('Login or Signup', style: AppTextStyles.medium32),
          SizedBox(height: 33.h),
          const CustomTextField(textContent: "Email Address"),
          SizedBox(height: 12.h),
          CustomButton(
            onTap: () {
              Navigator.pushNamed(context, LoginOrSignUpPassword.routeName);
            },
            textContent: "Continue",
            backgroundColor: AppColors.kPrimaryColor,
          ),
          SizedBox(height: 95.h),
          const CustomSocialMediaButton(
            socialIcon: Assets.assetsImagesIconsGoogle,
            textContent: "Continue with Google",
          ),
          SizedBox(height: 12.h),
          const CustomSocialMediaButton(
            socialIcon: Assets.assetsImagesIconsApple,
            textContent: "Continue with Apple",
          ),
          SizedBox(height: 12.h),
          const CustomSocialMediaButton(
            socialIcon: Assets.assetsImagesIconsFacebook,
            textContent: "Continue with Facebook",
          ),
          SizedBox(height: 12.h),
        ],
      ),
    );
  }
}
