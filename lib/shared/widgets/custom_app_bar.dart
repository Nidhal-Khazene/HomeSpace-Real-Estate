import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/widgets/custom_go_back_button.dart';

import 'custom_circle_container.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.textStyle,
    this.widthFromBackButton,
    this.profileImageWidget,
  });

  final String title;
  final TextStyle? textStyle;
  final double? widthFromBackButton;
  final Widget? profileImageWidget;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomGoBackButton(
          onTap: () {
            Navigator.pop(context);
          },
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (profileImageWidget != null) ...[
                CustomCircleContainer(
                  backgroundColor: AppColors.kTransparentColor,
                  borderColor: AppColors.kTransparentColor,
                  widget: profileImageWidget,
                ),
                SizedBox(width: 10.w),
              ],
              Flexible(
                child: Text(
                  title,
                  style: textStyle ?? AppTextStyles.medium16,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        SizedBox(width: 40.r),
      ],
    );
  }
}
