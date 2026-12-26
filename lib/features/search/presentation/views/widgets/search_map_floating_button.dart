import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class SearchMapFloatingButton extends StatelessWidget {
  const SearchMapFloatingButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Show search results on map',
      child: Material(
        color: AppColors.kMediumPrimaryColor,
        shape: const CircleBorder(),
        elevation: 4,
        shadowColor: AppColors.kShadowColor,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 56.r,
            height: 56.r,
            child: Center(
              child: Icon(
                Iconsax.map_1_copy,
                color: AppColors.kWhiteColor,
                size: 24.r,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
