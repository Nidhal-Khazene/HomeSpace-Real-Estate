import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:home_space/core/utils/app_colors.dart';
import 'package:home_space/core/utils/app_text_styles.dart';
import 'package:home_space/features/favourites/presentation/manager/favourites_details_cubit/favourites_details_cubit.dart';
import 'package:home_space/features/favourites/presentation/manager/favourites_details_cubit/favourites_details_state.dart';
import 'package:home_space/features/favourites/presentation/views/widgets/favourites_listing_card.dart';
import 'package:home_space/shared/constants.dart';
import 'package:home_space/shared/functions/show_success_snack_bar.dart';
import 'package:home_space/shared/widgets/custom_app_bar.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class FavouritesListTileItemDetailsViewBody extends StatelessWidget {
  const FavouritesListTileItemDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: kPrimaryScreenPadding,
      child: SingleChildScrollView(
        child: Column(
          children: [
            CustomAppBar(
              title: "Apartment in Uk",
              textStyle: AppTextStyles.medium16,
              widthFromBackButton: 68,
            ),
            SizedBox(height: 24.h),
            BlocBuilder<FavouritesDetailsCubit, FavouritesDetailsState>(
              buildWhen: (previous, current) =>
                  current is FavouritesDetailsListingsUpdated,
              builder: (context, state) {
                final listingCardList =
                    state is FavouritesDetailsListingsUpdated
                    ? state.listings
                    : context.read<FavouritesDetailsCubit>().listings;
                return Column(
                  spacing: 12.h,
                  children: List.generate(
                    listingCardList.length,
                    (index) => Dismissible(
                      background: Container(
                        decoration: ShapeDecoration(
                          color: AppColors.kRedColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(
                              Iconsax.trash_copy,
                              color: AppColors.kWhiteColor,
                              size: 20.r,
                            ),
                            SizedBox(width: 12.w),
                          ],
                        ),
                      ),
                      direction: DismissDirection.endToStart,
                      onDismissed: (_) {
                        context.read<FavouritesDetailsCubit>().removeListingAt(
                          index,
                        );
                        showSuccessSnackBar(
                          context,
                          message: "Listing was deleted",
                        );
                      },
                      key: ValueKey(listingCardList[index].title),
                      child: FavouritesListingCard(
                        title: listingCardList[index].title!,
                        image: listingCardList[index].image!,
                        price: listingCardList[index].price!,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
