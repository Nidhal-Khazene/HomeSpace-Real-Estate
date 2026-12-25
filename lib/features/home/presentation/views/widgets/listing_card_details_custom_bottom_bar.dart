import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/features/home/presentation/views/send_enquiry_view.dart';
import 'package:home_space/features/home/presentation/views/widgets/more_actions_bottom_sheet.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_styles.dart';
import '../../../../../shared/constants.dart';
import '../../../../../shared/widgets/custom_button.dart';
import '../../../../../shared/widgets/custom_circle_container.dart';
import '../../../../../shared/widgets/custom_three_dots.dart';

class ListingCardDetailsCustomBottomBar extends StatelessWidget {
  const ListingCardDetailsCustomBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      height: 80.h,
      decoration: BoxDecoration(
        color: AppColors.kWhiteColor,
        boxShadow: [
          BoxShadow(
            color: AppColors.kShadowColor,
            blurRadius: 12.r,
            offset: Offset(5.w, 0),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: kHorizontalPadding.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomButton(
                onTap: () {
                  Navigator.pushNamed(context, SendEnquiryView.routeName);
                },
                verticalPadding: 0,
                height: 38,
                width: 117,
                textContent: "Send enquiry",
                textStyle: AppTextStyles.regular12.copyWith(
                  color: AppColors.kWhiteColor,
                ),
                backgroundColor: AppColors.kMediumPrimaryColor,
              ),
              GestureDetector(
                onTap: () async {
                  await showModalBottomSheet(
                    backgroundColor: AppColors.kWhiteColor,
                    isScrollControlled: true,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32.r),
                    ),
                    context: context,
                    builder: (context) => const MoreActionsBottomSheet(),
                  );
                },
                child: const CustomCircleContainer(
                  backgroundColor: AppColors.kTransparentColor,
                  borderColor: AppColors.kBorderColor,
                  widget: CustomThreeDots(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
