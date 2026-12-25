import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/features/home/presentation/views/home_notification_view.dart';
import 'package:home_space/shared/widgets/custom_oval_container.dart';

import 'home_header_location_bar.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          backgroundImage: AssetImage(Assets.assetsImagesPersonalAccount),
        ),
        SizedBox(width: 12.w),
        const HomeHeaderLocationBar(),
        SizedBox(width: 12.w),
        CustomOvalContainer(
          onTap: () {
            Navigator.pushNamed(context, HomeNotificationView.routeName);
          },
          width: 40,
          height: 40,
          widget: SvgPicture.asset(
            Assets.assetsImagesIconsNotificationIcon,
            width: 20.r,
            height: 20.r,
          ),
          backgroundColor: AppColors.kTransparentColor,
          borderColor: AppColors.kBorderColor,
        ),
      ],
    );
  }
}
