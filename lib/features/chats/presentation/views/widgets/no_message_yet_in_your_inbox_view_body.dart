import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_oval_container.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class NoMessageYetInYourInboxViewBody extends StatelessWidget {
  const NoMessageYetInYourInboxViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomOvalContainer(
            width: 104,
            height: 104,
            backgroundColor: AppColors.kLightPrimaryColor,
            borderColor: AppColors.kTransparentColor,
            widget: Icon(
              Iconsax.message_search_copy,
              color: AppColors.kPrimaryColor,
              size: 64.r,
            ),
          ),
          SizedBox(height: 32.h),
          SizedBox(
            width: 250.w,
            child: Text(
              'No Message yet on your inbox',
              textAlign: TextAlign.center,
              style: AppTextStyles.medium24,
            ),
          ),
          SizedBox(height: 20.h),
          const CustomButton(width: 163, textContent: "Explore Listing"),
        ],
      ),
    );
  }
}
