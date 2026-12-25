import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_text_styles.dart';

class ListingCardDetailsCustomBottomSheetListTile extends StatelessWidget {
  const ListingCardDetailsCustomBottomSheetListTile({
    super.key,
    required this.title,
    this.onTap,
  });

  final String title;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 11.h, horizontal: 12.w),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppColors.kBorderColor, width: 1.w),
      ),
      leading: Icon(
        Iconsax.calendar_1_copy,
        color: AppColors.kMediumPrimaryColor,
        size: 20.r,
      ),
      title: Text(title, style: AppTextStyles.regular16),
      trailing: GestureDetector(
        onTap: onTap,
        child: Icon(
          Icons.arrow_forward_ios,
          color: AppColors.kFontPrimaryColor,
          size: 24.r,
        ),
      ),
    );
  }
}
