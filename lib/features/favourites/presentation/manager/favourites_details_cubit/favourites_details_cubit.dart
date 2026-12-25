import 'package:bloc/bloc.dart';
import 'package:home_space/core/utils/assets.dart';
import 'package:home_space/features/favourites/presentation/manager/favourites_details_cubit/favourites_details_state.dart';
import 'package:home_space/shared/models/listing_card_model.dart';

class FavouritesDetailsCubit extends Cubit<FavouritesDetailsState> {
  FavouritesDetailsCubit()
    : super(
        FavouritesDetailsState(
          listings: [
            ListingCardModel(
              title: "2715 Ash Dr. San Jose, South Dakota 83475",
              image: Assets.assetsImagesListTileImagesImage1,
              price: 650,
            ),
            ListingCardModel(
              title: "2118 Thornridge Cir. Syracuse, Connecticut 35624",
              image: Assets.assetsImagesListTileImagesImage2,
              price: 450,
            ),
            ListingCardModel(
              title: "2972 Westheimer Rd. Santa Ana, Illinois 85486 ",
              image: Assets.assetsImagesListTileImagesImage3,
              price: 850,
            ),
            ListingCardModel(
              title: "3891 Ranchview Dr. Richardson, California 62639",
              image: Assets.assetsImagesListTileImagesImage4,
              price: 700,
            ),
            ListingCardModel(
              title: "8502 Preston Rd. Inglewood, Maine 98380",
              image: Assets.assetsImagesListTileImagesImage5,
              price: 420,
            ),
            ListingCardModel(
              title: "6391 Elgin St. Celina, Delaware 10299",
              image: Assets.assetsImagesListTileImagesImage6,
              price: 470,
            ),
          ],
        ),
      );

  void removeListingAt(int index) {
    final updatedListings = List<ListingCardModel>.from(state.listings)
      ..removeAt(index);
    emit(FavouritesDetailsState(listings: updatedListings));
  }
}
