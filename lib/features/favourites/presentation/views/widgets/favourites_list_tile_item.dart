import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/widgets/custom_three_dots.dart';

class FavouritesListTileItem extends StatelessWidget {
  const FavouritesListTileItem({
    super.key,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  final String title, subtitle;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
          side: const BorderSide(color: AppColors.kBorderColor),
        ),
        leading: Container(
          width: 40.r,
          height: 40.r,
          padding: EdgeInsets.all(10.r),
          decoration: ShapeDecoration(
            color: AppColors.kLightPrimaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.r),
            ),
          ),
          child: SvgPicture.asset(
            Assets.assetsImagesIconsHeartWhiteOutlineIcon,
            colorFilter: const ColorFilter.mode(
              AppColors.kPrimaryColor,
              BlendMode.srcIn,
            ),
          ),
        ),
        title: Text(title, style: AppTextStyles.regular16),
        subtitle: Text(
          subtitle,
          style: AppTextStyles.regular12.copyWith(
            color: AppColors.kFontSecondaryColor,
          ),
        ),
        trailing: Transform.rotate(
          angle: math.pi / 2,
          child: const CustomThreeDots(),
        ),
      ),
    );
  }
}
