import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/auth/presentation/views/password_reset_link_view.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_go_back_button.dart';
import 'package:home_space/shared/widgets/custom_text_field.dart';

class ResetPasswordViewBody extends StatefulWidget {
  const ResetPasswordViewBody({super.key});

  @override
  State<ResetPasswordViewBody> createState() => _ResetPasswordViewBodyState();
}

class _ResetPasswordViewBodyState extends State<ResetPasswordViewBody> {
  bool readyToContinue = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomGoBackButton(
            onTap: () {
              Navigator.pushReplacementNamed(
                context,
                PasswordResetLinkView.routeName,
              );
            },
          ),
          SizedBox(height: 35.h),
          Text("Reset Password", style: AppTextStyles.medium32),
          SizedBox(height: 33.h),
          CustomTextField(
            onChanged: (data) {
              setState(() {
                readyToContinue = (data ?? '').isNotEmpty;
              });
            },
            textContent: "Enter Email Address",
          ),
          SizedBox(height: 12.h),
          CustomButton(
            onTap: readyToContinue
                ? () {
                    Navigator.pushReplacementNamed(
                      context,
                      PasswordResetLinkView.routeName,
                    );
                  }
                : null,
            textContent: "Continue",
            borderColor: readyToContinue
                ? AppColors.kPrimaryColor
                : AppColors.kTransparentColor,
            backgroundColor: readyToContinue
                ? AppColors.kPrimaryColor
                : AppColors.kNotReadyButtonColor,
          ),
        ],
      ),
    );
  }
}
