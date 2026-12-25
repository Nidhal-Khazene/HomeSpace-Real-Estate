import 'package:flutter/material.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/functions/build_list_tile_border.dart';
import 'package:home_space/shared/models/list_tile_model.dart';
import 'package:home_space/core/utils/colors.dart';
import 'package:home_space/core/utils/styles.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class ContactSupportView extends StatelessWidget {
  const ContactSupportView({super.key});

  static const routeName = "ContactSupportView";
  static final List<ListTileModel> list = [
    ListTileModel(
      title: "Call Us",
      trailingWidget: Icon(
        Iconsax.call_copy,
        color: AppColors.kWhiteColor,
        size: 20,
      ),
    ),
    ListTileModel(
      title: "Email Us",
      trailingWidget: Icon(
        Iconsax.message_minus_copy,
        color: AppColors.kWhiteColor,
        size: 20,
      ),
    ),
    ListTileModel(
      title: "Live Chat",
      trailingWidget: Icon(
        Iconsax.message_notif_copy,
        color: AppColors.kWhiteColor,
        size: 20,
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: kPrimaryScreenPadding,
          child: Column(
            children: [
              CustomAppBar(
                title: "Contact Support",
                textStyle: AppTextStyles.bold16,
              ),
              const SizedBox(height: 40),
              Column(
                spacing: 12,
                children: List.generate(
                  list.length,
                  (index) => ListTile(
                    shape: buildListTileRoundedRectangleBorder(),
                    title: Text(
                      list[index].title!,
                      style: AppTextStyles.regular16,
                    ),
                    trailing: CircleAvatar(
                      backgroundColor: AppColors.kMediumPrimaryColor,
                      child: list[index].trailingWidget,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
