import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class SearchMapFloatingButton extends StatelessWidget {
  const SearchMapFloatingButton({
    super.key,
    this.onTap,
    this.icon = Iconsax.map_copy,
    this.semanticsLabel = 'Show search results on map',
  });

  final VoidCallback? onTap;
  final IconData icon;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticsLabel,
      child: Material(
        color: AppColors.kMediumPrimaryColor,
        shape: const CircleBorder(),
        elevation: 4,
        shadowColor: AppColors.kShadowColor,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 64.r,
            height: 64.r,
            child: Center(
              child: Icon(
                icon,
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
