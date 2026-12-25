import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/widgets/custom_button.dart';
import 'package:home_space/shared/widgets/custom_text_field.dart';

class CreateNewListDialog extends StatelessWidget {
  const CreateNewListDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          width: 1.sw - (kHorizontalPadding * 2).w,
          padding: EdgeInsets.all(20.r),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Create New List", style: AppTextStyles.bold16),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset(
                      Assets.assetsImagesIconsX,
                      width: 20.r,
                      height: 20.r,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32.h),
              const CustomTextField(textContent: "Placeholder"),
              SizedBox(height: 32.h),
              const CustomButton(
                textContent: "Create",
                backgroundColor: AppColors.kMediumPrimaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
