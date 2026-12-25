import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import '../../core/utils/app_colors.dart';

RoundedRectangleBorder buildListTileRoundedRectangleBorder() {
  return RoundedRectangleBorder(
    side: const BorderSide(color: AppColors.kBorderColor),
    borderRadius: BorderRadius.circular(8.r),
  );
}
