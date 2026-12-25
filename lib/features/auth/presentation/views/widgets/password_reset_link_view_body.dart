import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/auth/presentation/views/login_view.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_button.dart';

class PasswordResetLinkViewBody extends StatelessWidget {
  const PasswordResetLinkViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: kHorizontalPadding.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(Assets.assetsImagesIconsSuccessButton),
          SizedBox(height: 24.h),
          Center(
            child: SizedBox(
              width: 289.w,
              child: Text(
                "We sent a Password Reset link to your email",
                textAlign: TextAlign.center,
                style: AppTextStyles.medium24,
              ),
            ),
          ),
          SizedBox(height: 91.h),
          CustomButton(
            onTap: () {
              Navigator.pushReplacementNamed(context, LoginView.routeName);
            },
            textContent: "Return To Login",
          ),
        ],
      ),
    );
  }
}
