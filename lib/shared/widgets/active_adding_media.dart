import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/shared/widgets/custom_oval_container.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ActiveAddingMedia extends StatelessWidget {
  const ActiveAddingMedia({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 136.h,
      child: Column(
        children: [
          CustomOvalContainer(
            height: 40,
            width: 40,
            widget: Icon(
              Iconsax.video_add_copy,
              color: AppColors.kMediumPrimaryColor,
              size: 20.r,
            ),
            borderColor: AppColors.kMediumPrimaryColor,
            backgroundColor: AppColors.kTransparentColor,
          ),
          SizedBox(height: 8.h),
          CustomOvalContainer(
            height: 40,
            width: 40,
            widget: Icon(
              Iconsax.image_copy,
              color: AppColors.kMediumPrimaryColor,
              size: 20.r,
            ),
            borderColor: AppColors.kMediumPrimaryColor,
            backgroundColor: AppColors.kTransparentColor,
          ),
          SizedBox(height: 8.h),
          CustomOvalContainer(
            height: 40,
            width: 40,
            widget: Icon(
              Iconsax.add_copy,
              color: AppColors.kWhiteColor,
              size: 20.r,
            ),
            borderColor: AppColors.kMediumPrimaryColor,
            backgroundColor: AppColors.kMediumPrimaryColor,
          ),
        ],
      ),
    );
  }
}
