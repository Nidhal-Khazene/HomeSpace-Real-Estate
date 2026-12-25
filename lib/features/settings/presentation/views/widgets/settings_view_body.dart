import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/settings/presentation/views/contact_support_view.dart';
import 'package:home_space/features/settings/presentation/views/edit_profile_view.dart';
import 'package:home_space/features/settings/presentation/views/help_center_view.dart';
import 'package:home_space/features/settings/presentation/views/mortgage_calculator_form_view.dart';
import 'package:home_space/features/settings/presentation/views/settings_notifications_view.dart';
import 'package:home_space/shared/functions/build_list_tile_border.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class SettingsViewBody extends StatelessWidget {
  const SettingsViewBody({super.key});

  static const List<({String title, IconData icon, String routeName})> _items =
      [
        (
          title: "Edit Profile",
          icon: Iconsax.user_square_copy,
          routeName: EditProfile.routeName,
        ),
        (
          title: "Mortgage Calculator",
          icon: Iconsax.calculator_copy,
          routeName: MortgageCalculatorForm.routeName,
        ),
        (
          title: "Notifications",
          icon: Iconsax.notification_copy,
          routeName: SettingsNotificationsView.routeName,
        ),
        (
          title: "Help Center",
          icon: Iconsax.message_question_copy,
          routeName: HelpCenter.routeName,
        ),
        (
          title: "Contact Support",
          icon: Iconsax.support_copy,
          routeName: ContactSupportView.routeName,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16.h),
        Text("Settings", style: AppTextStyles.medium16),
        SizedBox(height: 24.h),
        Column(
          children: _items
              .map(
                (item) => Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, item.routeName);
                    },
                    child: ListTile(
                      shape: buildListTileRoundedRectangleBorder(),
                      leading: CircleAvatar(
                        backgroundColor: AppColors.kLightPrimaryColor,
                        child: Icon(
                          item.icon,
                          color: AppColors.kMediumPrimaryColor,
                          size: 20.r,
                        ),
                      ),
                      title: Text(item.title, style: AppTextStyles.regular14),
                      trailing: Icon(Icons.arrow_forward_ios, size: 10.r),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
