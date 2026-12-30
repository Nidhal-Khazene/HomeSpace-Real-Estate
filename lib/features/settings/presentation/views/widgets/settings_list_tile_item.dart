import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/functions/build_list_tile_border.dart';

class SettingsListTileItem extends StatelessWidget {
  const SettingsListTileItem({
    super.key,
    required this.title,
    required this.icon,
    this.onTap,
    this.iconBackgroundColor,
    this.iconColor,
    this.titleColor,
    this.trailingColor,
    this.trailing,
  });

  final String title;
  final IconData icon;
  final VoidCallback? onTap;
  final Color? iconBackgroundColor;
  final Color? iconColor;
  final Color? titleColor;
  final Color? trailingColor;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: GestureDetector(
        onTap: onTap,
        child: ListTile(
          shape: buildListTileRoundedRectangleBorder(),
          leading: CircleAvatar(
            backgroundColor: iconBackgroundColor ?? AppColors.kLightPrimaryColor,
            child: Icon(
              icon,
              color: iconColor ?? AppColors.kMediumPrimaryColor,
              size: 20.r,
            ),
          ),
          title: Text(
            title,
            style: titleColor != null
                ? AppTextStyles.regular14.copyWith(color: titleColor)
                : AppTextStyles.regular14,
          ),
          trailing:
              trailing ??
              Icon(
                Icons.arrow_forward_ios,
                size: 10.r,
                color: trailingColor,
              ),
        ),
      ),
    );
  }
}
