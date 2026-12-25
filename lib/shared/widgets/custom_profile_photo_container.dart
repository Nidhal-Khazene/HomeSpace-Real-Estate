import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class CustomProfilePhotoContainer extends StatelessWidget {
  const CustomProfilePhotoContainer({super.key, required this.profilePhoto});

  final String profilePhoto;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 61.w,
      height: 67.h,
      child: Stack(
        children: [
          SizedBox(
            width: 61.r,
            height: 61.r,
            child: CircleAvatar(child: Image.asset(profilePhoto)),
          ),
          Positioned(
            bottom: 1.h,
            right: 2.w,
            child: Container(
              width: 24.r,
              height: 24.r,
              clipBehavior: Clip.antiAlias,
              decoration: ShapeDecoration(
                color: AppColors.kMediumPrimaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100.r),
                ),
              ),
              child: Icon(
                Iconsax.camera_copy,
                size: 12.r,
                color: AppColors.kWhiteColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
