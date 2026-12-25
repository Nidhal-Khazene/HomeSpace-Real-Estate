import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../core/utils/assets.dart';
import '../../../../../core/utils/app_colors.dart';

class WhitedHeartOvalContainer extends StatelessWidget {
  const WhitedHeartOvalContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.r,
      width: 40.r,
      decoration: ShapeDecoration(
        color: AppColors.kWhiteOverlayColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(100.r),
        ),
      ),
      child: Center(
        child: SvgPicture.asset(
          Assets.assetsImagesIconsHeartWhiteOutlineIcon,
          width: 20.r,
          height: 20.r,
        ),
      ),
    );
  }
}
