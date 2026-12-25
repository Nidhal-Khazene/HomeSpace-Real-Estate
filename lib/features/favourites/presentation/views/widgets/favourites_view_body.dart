import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/favourites/presentation/views/favourites_list_tile_item_details_view.dart';
import 'package:home_space/features/favourites/presentation/views/no_listing_on_your_wishlist_yet_view.dart';
import 'package:home_space/features/favourites/presentation/views/widgets/create_new_list_dialog.dart';
import 'package:home_space/features/favourites/presentation/views/widgets/favourites_list_tile_item.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/models/list_tile_model.dart';

class FavouritesViewBody extends StatelessWidget {
  const FavouritesViewBody({super.key});

  static final List<ListTileModel> list = [
    ListTileModel(title: "Apartment in Uk", subtitle: "10 Locations"),
    ListTileModel(title: "Rental in Florida", subtitle: "5 Locations"),
    ListTileModel(title: "New listings", subtitle: "24 Locations"),
    ListTileModel(title: "Apartment in Chicago", subtitle: "10 Locations"),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Your List", style: AppTextStyles.medium16),
              GestureDetector(
                onTap: () {
                  showGeneralDialog(
                    context: context,
                    barrierDismissible: true,
                    barrierLabel: '',
                    transitionDuration: const Duration(
                      milliseconds: kMillisecondsDuration,
                    ),
                    pageBuilder: (_, _, _) => const CreateNewListDialog(),
                    transitionBuilder: (_, anim, _, child) {
                      return Transform.scale(
                        scale: anim.value,
                        child: Opacity(opacity: anim.value, child: child),
                      );
                    },
                  );
                },
                child: Text(
                  "New List",
                  style: AppTextStyles.medium16.copyWith(
                    color: AppColors.kMediumPrimaryColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          Column(
            spacing: 12.h,
            children: List.generate(
              list.length,
              (index) => FavouritesListTileItem(
                onTap: () {
                  if (index == 0) {
                    Navigator.pushNamed(
                      context,
                      FavouritesListTileItemDetails.routeName,
                    );
                  } else {
                    Navigator.pushNamed(
                      context,
                      NoListingOnYourWishlistYet.routeName,
                    );
                  }
                },
                title: list[index].title!,
                subtitle: list[index].subtitle!,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
