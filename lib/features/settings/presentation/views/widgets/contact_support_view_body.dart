import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/functions/build_list_tile_border.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ContactSupportViewBody extends StatelessWidget {
  const ContactSupportViewBody({super.key});

  static const List<({String title, IconData icon})> _items = [
    (title: "Call Us", icon: Iconsax.call_copy),
    (title: "Email Us", icon: Iconsax.message_minus_copy),
    (title: "Live Chat", icon: Iconsax.message_notif_copy),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: Column(
        children: [
          CustomAppBar(
            title: "Contact Support",
            textStyle: AppTextStyles.bold16,
          ),
          SizedBox(height: 40.h),
          Column(
            spacing: 12.h,
            children: _items
                .map(
                  (item) => ListTile(
                    shape: buildListTileRoundedRectangleBorder(),
                    title: Text(item.title, style: AppTextStyles.regular16),
                    trailing: CircleAvatar(
                      backgroundColor: AppColors.kMediumPrimaryColor,
                      child: Icon(
                        item.icon,
                        color: AppColors.kWhiteColor,
                        size: 20.r,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
