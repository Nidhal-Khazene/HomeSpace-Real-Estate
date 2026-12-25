import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_bottom_navigation_bar.dart';
import 'package:home_space/shared/widgets/custom_button.dart';

class SendEnquirySuccessViewBody extends StatelessWidget {
  const SendEnquirySuccessViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 278.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: (59 - 24).w),
              child: Column(
                children: [
                  SvgPicture.asset(Assets.assetsImagesIconsSuccessButton),
                  SizedBox(height: 24.h),
                  Text(
                    "Your enquiry has been sent ",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.medium24,
                  ),
                ],
              ),
            ),
            SizedBox(height: 200.h),
            CustomButton(
              onTap: () {
                Navigator.pushReplacementNamed(
                  context,
                  CustomBottomNavigationBar.routeName,
                );
              },
              textContent: "Return To Home",
            ),
          ],
        ),
      ),
    );
  }
}
