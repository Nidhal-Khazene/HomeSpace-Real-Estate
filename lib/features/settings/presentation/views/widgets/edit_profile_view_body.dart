import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_profile_photo_container.dart';
import 'package:home_space/shared/widgets/custom_text_field.dart';

class EditProfileViewBody extends StatelessWidget {
  const EditProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: Column(
        children: [
          const CustomAppBar(title: "Edit Profile"),
          SizedBox(height: 56.h),
          const CustomProfilePhotoContainer(
            profilePhoto: Assets.assetsImagesPersonalAccount,
          ),
          SizedBox(height: 46.h),
          const CustomTextField(textContent: "First Name"),
          SizedBox(height: 12.h),
          const CustomTextField(textContent: "Last Name"),
          SizedBox(height: 12.h),
          const CustomTextField(textContent: "Email Address"),
          Flexible(child: SizedBox(height: 205.h)),
          const CustomButton(textContent: "Save"),
        ],
      ),
    );
  }
}
