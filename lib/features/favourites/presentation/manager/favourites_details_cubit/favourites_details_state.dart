import 'package:equatable/equatable.dart';
import 'package:home_space/shared/models/listing_card_model.dart';

final class FavouritesDetailsState extends Equatable {
  const FavouritesDetailsState({required this.listings});

  final List<ListingCardModel> listings;

  @override
  List<Object> get props => [listings];
}
