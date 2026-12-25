import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/shared/widgets/custom_oval_container.dart';

class NoActiveAddingMedia extends StatelessWidget {
  const NoActiveAddingMedia({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomOvalContainer(
      height: 40,
      width: 40,
      widget: Icon(Icons.add, color: AppColors.kMediumPrimaryColor, size: 20.r),
      borderColor: AppColors.kBorderColor,
      backgroundColor: AppColors.kTransparentColor,
    );
  }
}
