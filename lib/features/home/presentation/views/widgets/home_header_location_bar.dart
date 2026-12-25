import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/assets.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_styles.dart';

class HomeHeaderLocationBar extends StatelessWidget {
  const HomeHeaderLocationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 44.h,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100.r),
            side: const BorderSide(color: AppColors.kBorderColor),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                Assets.assetsImagesIconsLocationIcon,
                width: 20.r,
                height: 20.r,
              ),
              Expanded(child: SizedBox(width: 8.w)),
              Expanded(
                flex: 4,
                child: SizedBox(
                  width: 81.w,
                  child: Text(
                    "Washington Dc",
                    style: AppTextStyles.regular12,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ),
              Expanded(child: SizedBox(width: 8.w)),
              Padding(
                padding: EdgeInsets.all(10.r),
                child: Transform.rotate(
                  angle: -math.pi / 2,
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    size: 16.r,
                    color: AppColors.kFontPrimaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
